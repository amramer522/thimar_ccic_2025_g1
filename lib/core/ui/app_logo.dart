import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Center(
        child: Image.asset(
          'assets/images/logo.png',
          height: 140,
          width: 140,
        ),
      ),
    );
  }
}
