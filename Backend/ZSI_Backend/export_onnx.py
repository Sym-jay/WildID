"""
Export the WildID classifier for on-device (offline) identification.

    python export_onnx.py                       # models/zsi_wildlife_model.pth
    python export_onnx.py --weights other.pth
    python export_onnx.py --stand-in            # random weights, for testing only

Writes into the Flutter app's assets/ml/:
    wildid-<hash>.onnx    the network with softmax built in
    offline_model.json    manifest the app reads (file, hash, labels, input)

The file name carries a content hash because the app caches the extracted
model by name: a new model must have a new name or phones keep the old one.

Nothing is written unless ONNX Runtime reproduces PyTorch's probabilities.
Needs: pip install -r requirements-server.txt "onnx<2" "onnxruntime<2"
"""

import argparse
import hashlib
import json
import os
import sys
import tempfile

import numpy as np
import onnx
import onnxruntime as ort
import torch
import torch.nn as nn
from PIL import Image
from torchvision import transforms

from ensemble_predictor import ZSIWildlifeClassifier

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_OUT = os.path.normpath(
    os.path.join(HERE, '..', '..', 'Frontend', 'ZSI_Frontend', 'assets', 'ml'))

# Must match api.py.
SIZE = 224
MEAN = [0.485, 0.456, 0.406]
STD = [0.229, 0.224, 0.225]
# The exported file itself, with runtime optimisations off.
MAX_DIFF = 1e-4
# As phones run it: optimised kernels approximate a little more.
MAX_DIFF_OPTIMISED = 1e-3

preprocess = transforms.Compose([
    transforms.Resize((SIZE, SIZE)),
    transforms.ToTensor(),
    transforms.Normalize(mean=MEAN, std=STD),
])


class WithSoftmax(nn.Module):
    def __init__(self, model):
        super().__init__()
        self.model = model

    def forward(self, image):
        return torch.softmax(self.model(image), dim=1)


def load_labels():
    with open(os.path.join(HERE, 'zsi_class_mapping.json'), encoding='utf-8') as f:
        info = json.load(f)['idx_to_info']
    return [info[str(i)]['common_name'] for i in range(len(info))]


def sample_photos():
    folder = os.path.join(DEFAULT_OUT, '..', 'species_images')
    names = sorted(os.listdir(folder))[::4]
    return torch.stack([
        preprocess(Image.open(os.path.join(folder, n)).convert('RGB')) for n in names])


def stand_in(num_classes):
    """Random weights, scaled on real photos so the output depends on the photo."""
    torch.manual_seed(7)
    model = ZSIWildlifeClassifier(num_classes).eval()
    batch = sample_photos()
    with torch.no_grad():
        # Untrained batch-norm statistics squash every input to nearly the same
        # output; measure them on the photos first.
        norms = [m for m in model.modules() if isinstance(m, nn.BatchNorm2d)]
        for m in norms:
            m.momentum = None
            m.train()
        for _ in range(2):
            model(batch)
        for m in norms:
            m.eval()
        logits = model(batch)
        mean = logits.mean(0)
        scale = 1.0 / (logits - mean).std()
        head = model.backbone.classifier[1]
        head.weight *= scale
        head.bias.copy_((head.bias - mean) * scale)
        # head.weight was scaled after mean was measured, so re-centre exactly.
        head.bias -= model(batch).mean(0)
    return model


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[1])
    parser.add_argument('--weights', default=os.path.join(HERE, 'models', 'zsi_wildlife_model.pth'))
    parser.add_argument('--stand-in', action='store_true', help='random weights, testing only')
    parser.add_argument('--out', default=DEFAULT_OUT)
    parser.add_argument('--reference', metavar='PHOTO',
                        help='also write a test photo and its expected probabilities (removed by the next export)')
    args = parser.parse_args()

    labels = load_labels()
    if args.stand_in:
        model = stand_in(len(labels))
    else:
        if not os.path.exists(args.weights):
            sys.exit(f'Weights not found: {args.weights}\n'
                     'Copy zsi_wildlife_model.pth into models/ or pass --weights.')
        model = ZSIWildlifeClassifier(len(labels))
        model.load_state_dict(torch.load(args.weights, map_location='cpu', weights_only=True))
        model.eval()
    net = WithSoftmax(model).eval()

    with tempfile.TemporaryDirectory() as tmp:
        path = os.path.join(tmp, 'model.onnx')
        torch.onnx.export(net, (torch.randn(1, 3, SIZE, SIZE),), path,
                          input_names=['image'], output_names=['probabilities'],
                          opset_version=17, dynamo=False)
        onnx.checker.check_model(path)
        with open(path, 'rb') as f:
            data = f.read()

    plain = ort.SessionOptions()
    plain.graph_optimization_level = ort.GraphOptimizationLevel.ORT_DISABLE_ALL
    exact = ort.InferenceSession(data, plain, providers=['CPUExecutionProvider'])
    session = ort.InferenceSession(data, providers=['CPUExecutionProvider'])
    worst = worst_optimised = 0.0
    for x in sample_photos().unsqueeze(1):
        with torch.no_grad():
            expected = net(x).numpy()
        feed = {'image': x.numpy()}
        optimised = session.run(['probabilities'], feed)[0]
        worst = max(worst, float(np.abs(expected - exact.run(['probabilities'], feed)[0]).max()))
        worst_optimised = max(worst_optimised, float(np.abs(expected - optimised).max()))
        if expected.argmax() != optimised.argmax():
            sys.exit('The optimised model picks a different species than PyTorch; nothing written.')
    if worst > MAX_DIFF or worst_optimised > MAX_DIFF_OPTIMISED:
        sys.exit(f'ONNX differs from PyTorch by {worst:.1e} (limit {MAX_DIFF:.0e}), '
                 f'optimised {worst_optimised:.1e} (limit {MAX_DIFF_OPTIMISED:.0e}); nothing written.')

    digest = hashlib.sha256(data).hexdigest()
    name = f'wildid-{digest[:8]}.onnx'
    os.makedirs(args.out, exist_ok=True)
    for old in os.listdir(args.out):
        stale = old.startswith('wildid-') and old.endswith('.onnx') and old != name
        if stale or old.startswith('offline_reference.'):
            os.remove(os.path.join(args.out, old))
    with open(os.path.join(args.out, name), 'wb') as f:
        f.write(data)
    manifest = {
        'file': name,
        'sha256': digest,
        'stand_in': args.stand_in,
        'input_size': SIZE,
        'mean': MEAN,
        'std': STD,
        'labels': labels,
    }
    with open(os.path.join(args.out, 'offline_model.json'), 'w', encoding='utf-8', newline='\n') as f:
        json.dump(manifest, f, indent=1, ensure_ascii=False)
        f.write('\n')

    if args.reference:
        # Lossless, so every decoder sees the same pixels.
        photo = Image.open(args.reference).convert('RGB')
        photo.thumbnail((640, 640))
        photo.save(os.path.join(args.out, 'offline_reference.png'))
        x = preprocess(photo).unsqueeze(0).numpy()
        probs = session.run(['probabilities'], {'image': x})[0][0]
        with open(os.path.join(args.out, 'offline_reference.json'), 'w', encoding='utf-8', newline='\n') as f:
            json.dump([round(float(p), 6) for p in probs], f)
            f.write('\n')
        for i in np.argsort(probs)[::-1][:3]:
            print(f'  {labels[i]}: {probs[i]:.4f}')

    kind = 'STAND-IN (random weights, not for release)' if args.stand_in else 'trained model'
    print(f'{name}: {len(data) / 1e6:.1f} MB, {kind}, '
          f'difference from PyTorch {worst:.1e} (optimised {worst_optimised:.1e})')


if __name__ == '__main__':
    main()
