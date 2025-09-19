import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../widgets/category_card.dart';
import '../models/category.dart';

class CategoriesPage extends StatelessWidget {
  final List<Category> categories = [
    Category(name: 'روايات', imageUrl: 'assets/images/categories/novels.svg'),
    Category(name: 'قصص', imageUrl: 'assets/images/categories/stories.svg'),
    Category(name: 'أطفال', imageUrl: 'assets/images/categories/children.svg'),
    Category(name: 'علوم', imageUrl: 'assets/images/categories/science.svg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Header(),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                children: categories
                    .map((cat) => CategoryCard(category: cat))
                    .toList(),
              ),
            ),
          ),
          Footer(),
        ],
      ),
    );
  }
}
