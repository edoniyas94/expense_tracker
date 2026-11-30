// ignore_for_file: use_build_context_synchronously

import 'package:expense_tracker/screens/edit_profile_screen.dart';
import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../widgets/gradient_header.dart';
import '../widgets/profile_menu_item.dart';
import 'login_screen.dart';
import '../services/auth_service.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'change_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;

  void _chooseCurrency() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: ['ETB', '\$', '€'].map((c) {
          return ListTile(
            title: Text(c),
            trailing: c == currencyCode
                ? const Icon(Icons.check, color: AppColors.violet)
                : null,
            onTap: () {
              currencyNotifier.value = c;
              Navigator.pop(context);
            },
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final name = user?.displayName ?? 'User';
    final email = user?.email ?? '';
    final letter = name.isEmpty ? 'U' : name[0].toUpperCase();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            GradientHeader(
              height: 290,
              child: Padding(
                padding: const EdgeInsets.only(top: 64),
                child: Column(
                  children: [
                    const Text(
                      'Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: 92,
                      height: 92,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFFF9A3D),
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: Text(
                        letter,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(email, style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 22),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  ProfileMenuItem(
                    icon: Icons.person_outline,
                    colors: const [AppColors.purple, AppColors.violet],
                    title: 'Edit profile',
                    onTap: () async {
                      final changed = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EditProfileScreen(),
                        ),
                      );
                      if (changed == true) setState(() {});
                    },
                  ),
                  ProfileMenuItem(
                    icon: Icons.attach_money,
                    colors: const [Color(0xFFF5A623), Color(0xFFFF7A59)],
                    title: 'Currency',
                    onTap: _chooseCurrency,
                    trailing: Text(
                      currencyCode,
                      style: const TextStyle(color: AppColors.muted),
                    ),
                  ),
                  ProfileMenuItem(
                    icon: Icons.notifications_none,
                    colors: const [Color(0xFFF43F5E), Color(0xFFF25FA8)],
                    title: 'Notifications',
                    trailing: Switch(
                      value: _notifications,
                      activeTrackColor: AppColors.violet,
                      onChanged: (v) => setState(() => _notifications = v),
                    ),
                  ),

                  ProfileMenuItem(
                    icon: Icons.lock_outline,
                    colors: const [Color(0xFF2E90FA), Color(0xFF6AB7FF)],
                    title: 'Change password',
                    onTap: () async {
                      if (!AuthService().hasPassword) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'You signed in with Google, so there is no password to change',
                            ),
                          ),
                        );
                        return;
                      }
                      final changed = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ChangePasswordScreen(),
                        ),
                      );
                      if (changed == true && mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Password changed')),
                        );
                      }
                    },
                  ),
                  ProfileMenuItem(
                    icon: Icons.logout,
                    colors: const [Color(0xFFE5384F), Color(0xFFFF7A8A)],
                    title: 'Log out',
                    danger: true,
                    trailing: const SizedBox(),
                    onTap: () async {
                      await AuthService().logOut();
                      if (!mounted) return;
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
