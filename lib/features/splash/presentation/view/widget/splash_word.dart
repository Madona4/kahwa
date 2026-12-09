import 'package:flutter/material.dart';

class SplashWord extends StatelessWidget {
  const SplashWord({
    super.key,
    required this.intro,
    required this.word,
    required this.size,
    required this.color,
    required this.start,
    required this.step,
  });

  final Animation<double> intro;
  final String word;
  final double size;
  final Color color;
  final double start;
  final double step;

  double _t(double begin, double end) =>
      ((intro.value - begin) / (end - begin)).clamp(0.0, 1.0).toDouble();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < word.length; i++)
          AnimatedBuilder(
            animation: intro,
            builder: (_, child) => Opacity(
              opacity: _t(start + i * step, start + i * step + 0.10),
              child: child,
            ),
            child: Padding(
              padding: EdgeInsets.only(
                right: i == word.length - 1 ? 0 : size * 0.24,
              ),
              child: Text(
                word[i],
                style: TextStyle(
                  color: color,
                  fontSize: size,
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

