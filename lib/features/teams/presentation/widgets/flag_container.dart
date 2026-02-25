import 'package:flutter/material.dart';
import 'dart:ui';

class GlassFlagContainer extends StatelessWidget {
  final String flagPath;
  final double size;
  final bool isCircular;

  const GlassFlagContainer({
    Key? key,
    required this.flagPath,
    this.size = 48,
    this.isCircular = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.50),
            blurRadius: 2,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipOval(
        child: Stack(
          children: [
            Image.asset(flagPath, width: size, height: size, fit: BoxFit.cover),

            Positioned(
              top: size * 0.05,
              left: size * 0.1,
              child: Container(
                width: size * 1,
                height: size * 0.45,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(size),
                  gradient: RadialGradient(
                    center: const Alignment(-0.6, -0.8),
                    radius: 1,
                    colors: [
                      Colors.white,
                      Colors.white.withValues(alpha: 0.25),
                      Colors.transparent,
                    ],
                    stops: const [0, 0.5, 1],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
