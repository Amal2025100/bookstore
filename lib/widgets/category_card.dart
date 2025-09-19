import 'package:flutter/material.dart';
import '../models/category.dart';
import '../utils/styles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../pages/image_viewer_page.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: AppStyles.secondaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ImageViewerPage(
                path: category.imageUrl,
                heroTag: 'category-${category.name}',
              ),
            ),
          );
        },
        child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(tag: 'category-${category.name}', child: _buildCategoryImage(category.imageUrl)),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black45,
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                category.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: AppStyles.subtitleFontSize,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(blurRadius: 4, color: Colors.black45)]),
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }
}

Widget _buildCategoryImage(String path) {
  if (path.isEmpty) {
    return Container(
      color: AppStyles.secondaryColor,
      child: Center(
        child: Icon(Icons.category, color: Colors.white70, size: 40),
      ),
    );
  }
  final isNetwork = path.startsWith('http');
  if (isNetwork) {
    return Image.network(
      path,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            color: Colors.white,
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                    (loadingProgress.expectedTotalBytes ?? 1)
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => Container(
        color: AppStyles.secondaryColor,
        child: Center(
          child: Icon(Icons.category, color: Colors.white70, size: 40),
        ),
      ),
    );
  }
  if (path.toLowerCase().endsWith('.svg')) {
    return SvgPicture.asset(path, fit: BoxFit.cover);
  }
  return Image.asset(
    path,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => Container(
      color: AppStyles.secondaryColor,
      child: Center(
        child: Icon(Icons.category, color: Colors.white70, size: 40),
      ),
    ),
  );
}
