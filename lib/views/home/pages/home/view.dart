import 'package:flutter/material.dart';

import 'widgets/categories.dart';
import 'widgets/products.dart';
import 'widgets/sliders.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [Sliders(), Categories(), Products()],
      ),
    );
  }
}
