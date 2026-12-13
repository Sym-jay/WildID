import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fish_id_india/core/config/error_handler.dart';
import 'package:fish_id_india/core/services/identification_service.dart';
import 'package:fish_id_india/core/services/offline_identifier.dart';
import 'package:fish_id_india/core/services/pillow_resize.dart';
import 'package:flutter_test/flutter_test.dart';

OfflineModel _model({int size = 2}) => OfflineModel(
  file: 'm.onnx',
  inputSize: size,
  mean: const [0.485, 0.456, 0.406],
  std: const [0.229, 0.224, 0.225],
  labels: const ['a'],
);

void main() {
  group('pillowResizeRgb', () {
    // Outputs produced by Pillow itself: random pixels with a hard edge,
    // shrinking, enlarging, one axis only, and no change.
    final cases = jsonDecode(
      File('test/fixtures_pillow_resize.json').readAsStringSync(),
    ) as List;
    for (final c in cases.cast<Map<String, dynamic>>()) {
      final (w, h, outW, outH) = (
        c['w'] as int,
        c['h'] as int,
        c['W'] as int,
        c['H'] as int,
      );
      test('${w}x$h -> ${outW}x$outH equals Pillow exactly', () {
        final input = base64Decode(c['input'] as String);
        expect(
          pillowResizeRgb(input, w, h, outW, outH),
          base64Decode(c['output'] as String),
        );
      });
    }
  });

  test('prepareTensor drops alpha, orders by channel and normalises', () {
    final rgba = Uint8List.fromList([
      255, 0, 0, 9, 0, 255, 0, 200, //
      0, 0, 255, 0, 255, 255, 255, 255,
    ]);
    final t = prepareTensor((
      image: (rgba: rgba, width: 2, height: 2),
      model: _model(),
    ));
    double n(int v, int c) =>
        (v / 255 - _model().mean[c]) / _model().std[c];
    final expected = [
      n(255, 0), n(0, 0), n(0, 0), n(255, 0), // red plane
      n(0, 1), n(255, 1), n(0, 1), n(255, 1), // green plane
      n(0, 2), n(0, 2), n(255, 2), n(255, 2), // blue plane
    ];
    for (var i = 0; i < expected.length; i++) {
      expect(t[i], closeTo(expected[i], 1e-6), reason: 'index $i');
    }
  });

  group('OfflineModel', () {
    String manifest({Object? standIn = false}) => jsonEncode({
      'file': 'wildid-1.onnx',
      'stand_in': ?standIn,
      'input_size': 224,
      'mean': [0, 0, 0],
      'std': [1, 1, 1],
      'labels': ['x'],
    });

    test('a trained model is usable', () {
      final m = OfflineModel.parse(manifest(), allowStandIn: false);
      expect(m?.file, 'wildid-1.onnx');
    });

    test('a stand-in, or an unmarked model, never answers real users', () {
      expect(
        OfflineModel.parse(manifest(standIn: true), allowStandIn: false),
        isNull,
      );
      expect(
        OfflineModel.parse(manifest(standIn: null), allowStandIn: false),
        isNull,
      );
      expect(
        OfflineModel.parse(manifest(standIn: true), allowStandIn: true),
        isNotNull,
      );
    });
  });

  group('onlineOrOffline', () {
    const online = IdentificationOutcome(results: [], source: 'single');
    const offline = IdentificationOutcome(results: [], source: 'offline');

    Future<String> run(
      Object? onlineError, {
      bool hasOffline = true,
      Object? offlineError,
    }) async => (await IdentificationService.onlineOrOffline(
      online: () async => onlineError == null ? online : throw onlineError,
      offline: !hasOffline
          ? null
          : () async => offlineError == null ? offline : throw offlineError,
    )).source;

    test('prefers the server', () async {
      expect(await run(null), 'single');
    });

    test('uses the phone when the server cannot help', () async {
      expect(await run(NetworkException('no signal')), 'offline');
      expect(await run(ServerUnavailableError('503')), 'offline');
      expect(await run(NotConfiguredError('no key')), 'offline');
      // A Wi-Fi login page is not JSON.
      expect(await run(const FormatException('<html>')), 'offline');
    });

    test('when the server limits photos, the phone answers instead', () async {
      expect(await run(TooManyPhotosError('429')), 'offline');
      await expectLater(
        run(TooManyPhotosError('429'), hasOffline: false),
        throwsA(isA<TooManyPhotosError>()),
      );
    });

    test('problems the user must fix are reported', () async {
      await expectLater(
        run(ValidationException('bad photo')),
        throwsA(isA<ValidationException>()),
      );
      await expectLater(
        run(AuthException('key rejected')),
        throwsA(isA<AuthException>()),
      );
    });

    test('without a model the online error stands', () async {
      await expectLater(
        run(NetworkException('no signal'), hasOffline: false),
        throwsA(isA<NetworkException>()),
      );
    });

    test('if the phone fails too, the original error is reported', () async {
      await expectLater(
        run(NetworkException('no signal'), offlineError: StateError('engine')),
        throwsA(isA<NetworkException>()),
      );
    });
  });
}
