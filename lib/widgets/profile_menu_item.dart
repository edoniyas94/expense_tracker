import 'package:flutter/material.dart';

import '../core/constants.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final List<Color> colors;
  final String title;
  final Widget? trailing; // text, switch... (arrow if empty)
  final VoidCallback? onTap;
  final bool danger;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.colors,
    required this.title,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: colors),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: danger ? AppColors.expense : AppColors.ink,
                ),
              ),
            ),
            trailing ?? const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
