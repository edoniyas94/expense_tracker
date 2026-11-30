import 'package:flutter/material.dart';

import '../core/constants.dart';

class GradientHeader extends StatelessWidget {
  final double height;
  final Widget child;

  const GradientHeader({super.key, required this.height, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        gradient: appGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(44)),
      ),
      child: Stack(
        children: [
          Positioned(right: -60, top: -70, child: _circle(230, 0.14)),
          Positioned(left: -50, bottom: -80, child: _circle(190, 0.09)),
          Positioned.fill(child: child),
        ],
      ),
    );
  }

  Widget _circle(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}
