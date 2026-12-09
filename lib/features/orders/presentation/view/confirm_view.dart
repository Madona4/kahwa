import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ConfirmView extends StatelessWidget {
  const ConfirmView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle,
                size: 90, color: Color(0xff6f4e37)),
            const SizedBox(height: 16),
            const Text('Order confirmed',
                style: TextStyle(fontSize: 18, color: Color(0xff302017))),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}

