// On-device (offline) identification, on an Android emulator or phone.
//
// Needs a model in assets/ml/ with its test photo (see the README, "Testing"):
//   python export_onnx.py --stand-in --reference <photo>
// and the device in airplane mode:
//   adb shell cmd connectivity airplane-mode enable
//   patrol test -t integration_test/offline_test.dart \
//     --dart-define=ZSI_ALLOW_STAND_IN_MODEL=true --dart-define=ZSI_API_KEY=test

import 'dart:convert';
import 'dart:io';

import 'package:fish_id_india/app.dart';
import 'package:fish_id_india/core/services/offline_identifier.dart';
import 'package:fish_id_india/main.dart' as entry;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:path_provider/path_provider.dart';
import 'package:patrol/patrol.dart';

class _FixturePicker extends ImagePickerPlatform {
  _FixturePicker(this.path);

  final String path;

  @override
  Future<XFile?> getImageFromSource({
    required ImageSource source,
    ImagePickerOptions options = const ImagePickerOptions(),
  }) async => XFile(path);
}

Future<Uint8List> _photo() async => (await rootBundle.load(
  'assets/ml/offline_reference.png',
)).buffer.asUint8List();

void main() {
  patrolTest('the phone reproduces the reference probabilities', ($) async {
    final photo = await _photo();
    final expected = (jsonDecode(
      await rootBundle.loadString('assets/ml/offline_reference.json'),
    ) as List).cast<num>();

    final timer = Stopwatch()..start();
    final first = await OfflineIdentifier.probabilities(photo);
    final firstMs = timer.elapsedMilliseconds;
    timer.reset();
    final second = await OfflineIdentifier.probabilities(photo);
    // ignore: avoid_print
    print('OFFLINE first=${firstMs}ms next=${timer.elapsedMilliseconds}ms');

    expect(first, hasLength(expected.length));
    var worst = 0.0;
    for (var i = 0; i < expected.length; i++) {
      final difference = (first[i] - expected[i]).abs();
      if (difference > worst) worst = difference;
    }
    // ignore: avoid_print
    print('OFFLINE worst difference from reference: $worst');
    // Pipeline mistakes (channel order, resize, scaling) shift it by 0.03+.
    expect(worst, lessThan(0.002));
    expect(first.reduce((a, b) => a + b), closeTo(1, 0.001));
    expect(second, first, reason: 'same photo, same answer');
  });

  patrolTest('with no network the app identifies on the phone', ($) async {
    // Otherwise this would prove nothing.
    await expectLater(
      InternetAddress.lookup('example.com'),
      throwsA(isA<SocketException>()),
      reason: 'put the device in airplane mode first',
    );

    await entry.bootstrap(forceSemantics: false);
    final file = File('${(await getTemporaryDirectory()).path}/photo.png');
    await file.writeAsBytes(await _photo(), flush: true);
    ImagePickerPlatform.instance = _FixturePicker(file.path);

    await $.pumpWidgetAndSettle(const ProviderScope(child: FishIDIndiaApp()));
    await $('Continue as guest').tap();
    await $('Take photo').tap();
    // The answer must not wait for the location question, let alone for GPS.
    await $.pump(const Duration(seconds: 1));
    final note = $('No connection: identified on this phone.');
    final deadline = DateTime.now().add(const Duration(seconds: 60));
    while (!note.exists && DateTime.now().isBefore(deadline)) {
      await $.pump(const Duration(milliseconds: 200));
    }
    expect(note, findsOneWidget);
    if (await $.platform.mobile.isPermissionDialogVisible(
      timeout: const Duration(seconds: 10),
    )) {
      await $.platform.mobile.grantPermissionWhenInUse();
    }
    await note.waitUntilVisible();
    // The stand-in model is never confident, so the app must not be either.
    expect($('UNSURE'), findsOneWidget);
    expect($('ALSO POSSIBLE'), findsOneWidget);
  });
}
