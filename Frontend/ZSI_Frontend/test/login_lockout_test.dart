import 'package:fish_id_india/core/services/auth_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

// After five wrong passwords an account is locked for 15 minutes. The count
// and the lock are saved, so closing and reopening the app does not reset
// them and hand a password guesser five more tries.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const email = 'asha@example.com';
  const password = 'correct horse';
  var now = DateTime(2026, 12, 12, 10);

  Future<void> restart() async {
    AuthService.debugRestart();
    await AuthService.initialize();
  }

  Future<void> failTimes(int n) async {
    for (var i = 0; i < n; i++) {
      try {
        await AuthService.loginWithEmailPassword(email, 'wrong password');
      } on AuthFailure catch (e) {
        if (e.problem != AuthProblem.lockedOut) rethrow;
      }
    }
  }

  Matcher lockedOut() => throwsA(
    isA<AuthFailure>().having(
      (e) => e.problem,
      'problem',
      AuthProblem.lockedOut,
    ),
  );

  setUp(() async {
    FlutterSecureStorage.setMockInitialValues({});
    now = DateTime(2026, 12, 12, 10);
    AuthService.clock = () => now;
    await restart();
    await AuthService.registerUser(email, password, '9876543210');
  });

  tearDown(() {
    AuthService.clock = DateTime.now;
    AuthService.debugRestart();
  });

  test('a lockout survives an app restart', () async {
    await failTimes(5);
    await restart();
    expect(
      () => AuthService.loginWithEmailPassword(email, password),
      lockedOut(),
    );
  });

  test('failed attempts before the lock survive a restart', () async {
    await failTimes(4);
    await restart();
    await failTimes(1);
    expect(
      () => AuthService.loginWithEmailPassword(email, password),
      lockedOut(),
    );
  });

  test('the lock ends after 15 minutes, even across a restart', () async {
    await failTimes(5);
    now = now.add(const Duration(minutes: 16));
    await restart();
    expect(await AuthService.loginWithEmailPassword(email, password), isTrue);
  });

  test('setting the clock back does not end a lock early', () async {
    await failTimes(5);
    now = now.subtract(const Duration(days: 1));
    expect(
      () => AuthService.loginWithEmailPassword(email, password),
      lockedOut(),
    );
  });

  test('a good sign-in clears the saved count', () async {
    await failTimes(4);
    expect(await AuthService.loginWithEmailPassword(email, password), isTrue);
    await restart();
    await failTimes(4);
    expect(await AuthService.loginWithEmailPassword(email, password), isTrue);
  });
}
