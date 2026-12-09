import 'package:flutter/material.dart';

import 'splash_word.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key, required this.intro});

  final Animation<double> intro;

  double _t(double begin, double end) =>
      ((intro.value - begin) / (end - begin)).clamp(0.0, 1.0).toDouble();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: intro,
          builder: (_, child) {
            final t = _t(0, 0.28);
            return Opacity(
              opacity: t,
              child: Transform.scale(scale: 0.8 + 0.2 * t, child: child),
            );
          },
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: const Icon(Icons.coffee, size: 55, color: Color(0xff6f4e37)),
          ),
        ),
        const SizedBox(height: 26),
        SplashWord(
          intro: intro,
          word: 'COFFEE',
          size: 30,
          color: const Color(0xffE9CBA0),
          start: 0.30,
          step: 0.06,
        ),
        const SizedBox(height: 8),
        SplashWord(
          intro: intro,
          word: 'HOUSE',
          size: 13,
          color: const Color(0x99E9CBA0),
          start: 0.68,
          step: 0.05,
        ),
        const SizedBox(height: 44),
        AnimatedBuilder(
          animation: intro,
          builder: (_, child) => Opacity(opacity: _t(0.90, 1), child: child),
          child: const SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2.5,
            ),
          ),
        ),
      ],
    );
  }
}
