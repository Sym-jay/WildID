// ignore: deprecated_member_use, see analysis_options.yaml
import 'package:flutter/material.dart';

import '../core/config/error_handler.dart';
import '../core/services/auth_service.dart';
import '../l10n/l10n.dart';
import '../widgets/auth_scaffold.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      await AuthService.registerUser(
        _emailController.text.trim(),
        _passwordController.text,
        _phoneController.text.trim(),
      );
      await AuthService.loginWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text,
      );
      if (!mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.accountCreated)),
      );
    } on AppException catch (e) {
      if (mounted) setState(() => _error = authErrorMessage(context.l10n, e));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l = context.l10n;
    return AuthScaffold(
      title: l.createAccount,
      subtitle: l.registerIntro,
      showBack: true,
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(
                  labelText: l.email,
                  prefixIcon: const Icon(Icons.mail_outline),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return l.enterEmail;
                  if (!v.contains('@')) return l.enterValidEmail;
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.telephoneNumber],
                decoration: InputDecoration(
                  labelText: l.mobileNumber,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  hintText: '98765 43210',
                ),
                validator: (v) {
                  final digits = AuthService.normalizePhone(v ?? '');
                  if (digits.isEmpty) return l.enterMobile;
                  if (!RegExp(r'^[6-9]\d{9}$').hasMatch(digits)) {
                    return l.enterIndianMobile;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
                decoration: InputDecoration(
                  labelText: l.password,
                  helperText: l.passwordHelper,
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    tooltip: _obscurePassword ? l.showPassword : l.hidePassword,
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return l.choosePassword;
                  if (v.length < 8) return l.passwordTooShort;
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscurePassword,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _handleRegister(),
                decoration: InputDecoration(
                  labelText: l.repeatPassword,
                  prefixIcon: const Icon(Icons.lock_outline),
                ),
                validator: (v) =>
                    v != _passwordController.text ? l.passwordsDontMatch : null,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(
                  _error!,
                  style: TextStyle(color: scheme.error, fontSize: 15),
                ),
              ],
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _isLoading ? null : _handleRegister,
                child: Text(_isLoading ? l.creatingAccount : l.createAccount),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l.haveAccount),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
