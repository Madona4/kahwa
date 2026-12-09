import 'dart:math';
import 'package:flutter/material.dart';
import 'package:kahwa/features/splash/presentation/view/widget/orbit_painter.dart';
import 'package:kahwa/features/splash/presentation/view/widget/splash_content.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with TickerProviderStateMixin {
  late final AnimationController _orbit, _intro;

  @override
  void initState() {
    super.initState();
    _orbit = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..forward();
  }

  @override
  void dispose() {
    _orbit.dispose();
    _intro.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xff8b5a3c), Color(0xff3a2114)],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _orbit,
                builder: (_, __) =>
                    CustomPaint(painter: OrbitPainter(_orbit.value)),
              ),
            ),
            Center(
              child: Container(
                width: 250,
                height: 250,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0x2effffff), Color(0x00ffffff)],
                  ),
                ),
              ),
            ),
            Center(child: SplashContent(intro: _intro)),
          ],
        ),
      ),
    );
  }
}
