import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../core/constants.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _icons = [
    CupertinoIcons.home,
    CupertinoIcons.doc_plaintext,
    CupertinoIcons.chart_bar,
    CupertinoIcons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 14),
        height: 66,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.purple.withValues(alpha: 0.15),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_icons.length, (i) {
            final selected = i == currentIndex;
            return GestureDetector(
              onTap: () => onTap(i),
              child: Container(
                width: 50,
                height: 44,
                decoration: BoxDecoration(
                  gradient: selected ? appGradient : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  _icons[i],
                  color: selected ? Colors.white : AppColors.muted,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
