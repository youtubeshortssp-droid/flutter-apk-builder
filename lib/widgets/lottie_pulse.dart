import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimatedLottieBadge extends StatelessWidget {
  final String asset;
  final double size;
  const AnimatedLottieBadge({super.key, this.asset = 'assets/lottie/success.json', this.size = 76});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.88, end: 1.0),
      duration: const Duration(milliseconds: 700),
      curve: Curves.elasticOut,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: SizedBox(
        width: size,
        height: size,
        child: Lottie.asset(asset, repeat: true, fit: BoxFit.contain),
      ),
    );
  }
}
