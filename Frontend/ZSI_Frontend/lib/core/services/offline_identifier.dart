import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';

import '../../shared/models/index.dart';
import 'pillow_resize.dart';

/// Identifies a photo on the phone, without a connection.
///
/// The model is optional: Backend/ZSI_Backend/export_onnx.py writes it and its
/// manifest into assets/ml/. Builds without them simply have no offline mode.
class OfflineIdentifier {
  OfflineIdentifier._();

  static const String _folder = 'assets/ml';

  /// Test builds only: accept a model exported with --stand-in, whose weights
  /// are random and whose answers are meaningless.
  static const bool _allowStandIn = bool.fromEnvironment(
    'ZSI_ALLOW_STAND_IN_MODEL',
  );

  static OfflineModel? _model;
  static bool _checked = false;
  static Future<OrtSession>? _session;

  /// The bundled model, or null when this build has none it may use.
  static Future<OfflineModel?> model() async {
    if (_checked || kIsWeb) return _model;
    try {
      // Absent in builds without a model, so a failure here is normal.
      final text = await rootBundle.loadString('$_folder/offline_model.json');
      _model = OfflineModel.parse(text, allowStandIn: _allowStandIn);
    } catch (_) {
      _model = null;
    }
    _checked = true;
    return _model;
  }

  static Future<bool> get isAvailable async => await model() != null;

  /// Every species with its probability, most likely first.
  static Future<List<IdentificationResult>> identify(Uint8List photo) async {
    final m = await model();
    if (m == null) throw StateError('No offline model in this build');
    final p = await probabilities(photo);
    final results = [
      for (var i = 0; i < p.length; i++)
        IdentificationResult(label: m.labels[i], confidence: p[i]),
    ]..sort((a, b) => b.confidence.compareTo(a.confidence));
    return results;
  }

  /// Raw model output, in label order.
  @visibleForTesting
  static Future<List<double>> probabilities(Uint8List photo) async {
    final m = (await model())!;
    final decoded = await _decode(photo);
    final tensor = await compute(prepareTensor, (image: decoded, model: m));
    final session = await (_session ??= _open(m));
    final input = await OrtValue.fromList(
      tensor,
      [1, 3, m.inputSize, m.inputSize],
    );
    Map<String, OrtValue>? outputs;
    try {
      outputs = await session.run({'image': input});
      final flat = await outputs['probabilities']!.asFlattenedList();
      final values = [for (final v in flat) (v as num).toDouble()];
      if (values.length != m.labels.length) {
        throw StateError('Model returned ${values.length} scores');
      }
      return values;
    } finally {
      await input.dispose();
      for (final o in outputs?.values ?? const <OrtValue>[]) {
        await o.dispose();
      }
    }
  }

  static Future<OrtSession> _open(OfflineModel m) async {
    try {
      return await OnnxRuntime().createSessionFromAsset('$_folder/${m.file}');
    } catch (_) {
      _session = null; // let the next attempt retry
      rethrow;
    }
  }

  static Future<RgbaImage> _decode(Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    try {
      final image = (await codec.getNextFrame()).image;
      try {
        final data = await image.toByteData(
          format: ui.ImageByteFormat.rawStraightRgba,
        );
        return (
          rgba: data!.buffer.asUint8List(),
          width: image.width,
          height: image.height,
        );
      } finally {
        image.dispose();
      }
    } finally {
      codec.dispose();
    }
  }
}

typedef RgbaImage = ({Uint8List rgba, int width, int height});

/// Same steps as the server: drop alpha, resize, scale to 0..1, normalise, and
/// lay out channel by channel. Top-level so it runs on a background isolate.
Float32List prepareTensor(({RgbaImage image, OfflineModel model}) args) {
  final (:image, :model) = args;
  final count = image.width * image.height;
  final rgb = Uint8List(count * 3);
  for (var i = 0, s = 0, d = 0; i < count; i++, s += 4) {
    rgb[d++] = image.rgba[s];
    rgb[d++] = image.rgba[s + 1];
    rgb[d++] = image.rgba[s + 2];
  }
  final n = model.inputSize;
  final small = pillowResizeRgb(rgb, image.width, image.height, n, n);
  final out = Float32List(n * n * 3);
  for (var c = 0; c < 3; c++) {
    for (var i = 0; i < n * n; i++) {
      out[c * n * n + i] =
          (small[i * 3 + c] / 255.0 - model.mean[c]) / model.std[c];
    }
  }
  return out;
}

/// Contents of assets/ml/offline_model.json.
class OfflineModel {
  const OfflineModel({
    required this.file,
    required this.inputSize,
    required this.mean,
    required this.std,
    required this.labels,
  });

  final String file;
  final int inputSize;
  final List<double> mean;
  final List<double> std;
  final List<String> labels;

  /// Null for a stand-in model unless [allowStandIn]: random weights must
  /// never answer a real user.
  static OfflineModel? parse(String text, {required bool allowStandIn}) {
    final json = jsonDecode(text) as Map<String, dynamic>;
    if (json['stand_in'] != false && !allowStandIn) return null;
    List<double> numbers(String key) => [
      for (final v in json[key] as List) (v as num).toDouble(),
    ];
    return OfflineModel(
      file: json['file'] as String,
      inputSize: json['input_size'] as int,
      mean: numbers('mean'),
      std: numbers('std'),
      labels: List<String>.from(json['labels'] as List),
    );
  }
}
