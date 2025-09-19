import 'package:flutter/material.dart';
import '../models/book.dart';
import '../utils/styles.dart';
import '../pages/book_details_page.dart'; // استدعاء صفحة التفاصيل
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../pages/image_viewer_page.dart';

class BookCard extends StatelessWidget {
  final Book book;

  BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // الانتقال لصفحة التفاصيل عند الضغط على الكتاب
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BookDetailsPage(book: book),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppStyles.backgroundColor,
          border: Border.all(color: AppStyles.secondaryColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ImageViewerPage(
                          path: book.imageUrl,
                          heroTag: 'book-${book.title}',
                          caption: book.title,
                        ),
                      ),
                    );
                  },
                  child: Hero(
                    tag: 'book-${book.title}',
                    child: Container(
                      color: AppStyles.secondaryColor,
                      child: _buildImage(book.imageUrl),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                children: [
                  Text(
                    book.title,
                    style: TextStyle(
                        fontSize: AppStyles.titleFontSize,
                        fontWeight: FontWeight.bold,
                        color: AppStyles.textColor),
                  ),
                  Text(book.author,
                      style: TextStyle(
                          fontSize: AppStyles.subtitleFontSize,
                          color: AppStyles.textColor)),
                  Text('\$${book.price.toString()}',
                      style: TextStyle(
                          fontSize: AppStyles.bodyFontSize,
                          color: AppStyles.textColor)),
                  SizedBox(height: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppStyles.buttonColor,
                      padding: AppStyles.buttonPadding,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppStyles.buttonRadius)),
                    ),
                    onPressed: () {
                      context.read<CartProvider>().add(book);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('تمت إضافة ${book.title} إلى السلة'),
                          behavior: SnackBarBehavior.floating,
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Text(
                      'Add to Cart',
                      style: TextStyle(
                          fontSize: AppStyles.bodyFontSize,
                          color: AppStyles.textColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

Widget _buildImage(String path) {
  if (path.isEmpty) {
    return Center(child: Icon(Icons.menu_book, color: Colors.white70, size: 40));
  }
  final isNetwork = path.startsWith('http');
  if (isNetwork) {
    return Image.network(
      path,
      fit: BoxFit.cover,
      width: double.infinity,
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
      errorBuilder: (context, error, stackTrace) => Center(
        child: Icon(Icons.broken_image, color: Colors.white70, size: 40),
      ),
    );
  }
  // Local asset
  if (path.toLowerCase().endsWith('.svg')) {
    return SvgPicture.asset(
      path,
      fit: BoxFit.cover,
      width: double.infinity,
    );
  }
  return Image.asset(
    path,
    fit: BoxFit.cover,
    width: double.infinity,
    errorBuilder: (context, error, stackTrace) => Center(
      child: Icon(Icons.broken_image, color: Colors.white70, size: 40),
    ),
  );
}
}
