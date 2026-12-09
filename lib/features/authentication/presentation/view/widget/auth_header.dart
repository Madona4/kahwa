import 'package:flutter/material.dart';

import 'app_colors.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.topPadding});

  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250 + topPadding,
      child: ClipPath(
        clipper: CurveClipper(),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.dark, AppColors.primary],
            ),
          ),
          padding: EdgeInsets.only(
            top: topPadding + 40,
            left: 26,
            right: 26,
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'COFFEE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  letterSpacing: 6,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'HOUSE',
                style: TextStyle(
                  color: Color(0xCCFFFFFF),
                  fontSize: 11,
                  letterSpacing: 6,
                ),
              ),
              SizedBox(height: 18),
              Text(
                'Welcome back! Login to continue',
                style: TextStyle(
                  color: Color(0xB3FFFFFF),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..lineTo(0, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.32,
        size.width,
        size.height * 0.62,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
