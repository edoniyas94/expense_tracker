import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../services/auth_service.dart';
import '../widgets/app_text_field.dart';
import '../widgets/gradient_button.dart';
import '../widgets/gradient_header.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _currentError;
  String? _newError;
  String? _confirmError;
  bool _loading = false;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final current = _currentController.text;
    final newPassword = _newController.text;
    final confirm = _confirmController.text;

    setState(() {
      _currentError = current.isEmpty ? 'Enter your current password' : null;
      _newError = newPassword.length >= 6
          ? null
          : 'Password must be at least 6 characters';
      _confirmError = confirm == newPassword ? null : 'Passwords do not match';
    });

    if (_currentError != null || _newError != null || _confirmError != null) {
      return;
    }

    setState(() => _loading = true);
    final error = await AuthService().changePassword(
      current: current,
      newPassword: newPassword,
    );
    if (!mounted) return;
    setState(() => _loading = false);

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            GradientHeader(
              height: 200,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 56, 20, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Change password',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 22),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.purple.withValues(alpha: 0.15),
                      blurRadius: 30,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Current password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                      controller: _currentController,
                      errorText: _currentError,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'New password',
                      icon: Icons.lock_reset,
                      isPassword: true,
                      controller: _newController,
                      errorText: _newError,
                    ),
                    const SizedBox(height: 14),
                    AppTextField(
                      label: 'Confirm new password',
                      icon: Icons.lock_reset,
                      isPassword: true,
                      controller: _confirmController,
                      errorText: _confirmError,
                    ),
                    const SizedBox(height: 20),
                    GradientButton(
                      text: _loading ? 'Saving...' : 'Change password',
                      onPressed: _loading ? () {} : _save,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
