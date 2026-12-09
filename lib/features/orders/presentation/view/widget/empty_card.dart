import 'package:flutter/material.dart';

class EmptyCartWidget extends StatelessWidget {
  const EmptyCartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.coffee_outlined, size: 80, color: Color(0xffd9c2ae)),
          SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff302017),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Add your favorite coffee',
            style: TextStyle(fontSize: 13, color: Colors.brown),
          ),
        ],
      ),
    );
  }
}
