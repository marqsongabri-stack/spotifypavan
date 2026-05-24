import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: const Color(0xff2A2A2A),
      child: const Center(
        child: Text('Category Card'),
      ),
    );
  }
}
