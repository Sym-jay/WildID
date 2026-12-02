import 'dart:typed_data';

/// Bilinear resize of packed RGB pixels, bit-for-bit the same as Pillow's
/// `Image.resize(size, BILINEAR)`, which the server uses before the model.
///
/// Platform resizers blend differently, and the model notices; matching the
/// server exactly keeps offline and online answers consistent. Runs two
/// fixed-point passes (horizontal, then vertical) like Pillow's Resample.c.
Uint8List pillowResizeRgb(
  Uint8List rgb,
  int width,
  int height,
  int outWidth,
  int outHeight,
) {
  assert(rgb.length == width * height * 3);
  var pixels = rgb;
  if (outWidth != width) {
    pixels = _horizontal(pixels, width, height, outWidth);
  }
  if (outHeight != height) {
    pixels = _vertical(pixels, outWidth, height, outHeight);
  }
  return pixels;
}

const int _precisionBits = 22; // 32 - 8 - 2, as in Pillow
const int _half = 1 << (_precisionBits - 1);

class _Coefficients {
  _Coefficients(this.start, this.weights);

  final List<int> start;
  final List<Int32List> weights;
}

_Coefficients _coefficients(int inSize, int outSize) {
  final scale = inSize / outSize;
  final filterScale = scale < 1.0 ? 1.0 : scale;
  final support = filterScale; // bilinear filter has radius 1
  final inverse = 1.0 / filterScale;
  final start = List<int>.filled(outSize, 0);
  final weights = <Int32List>[];

  for (var i = 0; i < outSize; i++) {
    final center = (i + 0.5) * scale;
    var first = (center - support + 0.5).truncate();
    if (first < 0) first = 0;
    var last = (center + support + 0.5).truncate();
    if (last > inSize) last = inSize;

    final raw = List<double>.filled(last - first, 0);
    var total = 0.0;
    for (var x = 0; x < raw.length; x++) {
      final distance = ((x + first - center + 0.5) * inverse).abs();
      raw[x] = distance < 1.0 ? 1.0 - distance : 0.0;
      total += raw[x];
    }
    start[i] = first;
    weights.add(Int32List.fromList([
      for (final w in raw)
        (0.5 + (total == 0 ? w : w / total) * (1 << _precisionBits)).truncate(),
    ]));
  }
  return _Coefficients(start, weights);
}

int _clip(int value) {
  final v = value >> _precisionBits;
  return v < 0 ? 0 : (v > 255 ? 255 : v);
}

Uint8List _horizontal(Uint8List src, int width, int height, int outWidth) {
  final c = _coefficients(width, outWidth);
  final out = Uint8List(outWidth * height * 3);
  var o = 0;
  for (var y = 0; y < height; y++) {
    final row = y * width * 3;
    for (var x = 0; x < outWidth; x++) {
      final w = c.weights[x];
      var p = row + c.start[x] * 3;
      var r = _half, g = _half, b = _half;
      for (var k = 0; k < w.length; k++, p += 3) {
        r += src[p] * w[k];
        g += src[p + 1] * w[k];
        b += src[p + 2] * w[k];
      }
      out[o++] = _clip(r);
      out[o++] = _clip(g);
      out[o++] = _clip(b);
    }
  }
  return out;
}

Uint8List _vertical(Uint8List src, int width, int height, int outHeight) {
  final c = _coefficients(height, outHeight);
  final stride = width * 3;
  final out = Uint8List(stride * outHeight);
  var o = 0;
  for (var y = 0; y < outHeight; y++) {
    final w = c.weights[y];
    final top = c.start[y] * stride;
    for (var x = 0; x < stride; x++) {
      var sum = _half;
      var p = top + x;
      for (var k = 0; k < w.length; k++, p += stride) {
        sum += src[p] * w[k];
      }
      out[o++] = _clip(sum);
    }
  }
  return out;
}
