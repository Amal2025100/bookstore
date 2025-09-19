import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../models/book.dart';
import '../utils/styles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'image_viewer_page.dart';

class BookDetailsPage extends StatelessWidget {
  final Book book;

  BookDetailsPage({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Header(),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ImageViewerPage(
                                  path: book.imageUrl,
                                  heroTag: 'details-${book.title}',
                                ),
                              ),
                            );
                          },
                          child: Hero(
                            tag: 'details-${book.title}',
                            child: Container(
                              height: 300,
                              width: double.infinity,
                              color: AppStyles.secondaryColor,
                              child: _buildImage(book.imageUrl),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(book.title,
                          style: TextStyle(
                              fontSize: AppStyles.titleFontSize,
                              fontWeight: FontWeight.bold,
                              color: AppStyles.textColor)),
                      Text('By ${book.author}',
                          style: TextStyle(
                              fontSize: AppStyles.subtitleFontSize,
                              color: AppStyles.textColor)),
                      SizedBox(height: 10),
                      Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec euismod, nisl eget consectetur.',
                          style: TextStyle(
                              fontSize: AppStyles.bodyFontSize,
                              color: AppStyles.textColor)),
                      SizedBox(height: 20),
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
                        child: Text('أضف إلى السلة'),
                      )
                    ],
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  )
                ],
              ),
            ),
          ),
          Footer(),
        ],
      ),
    );
  }
}

Widget _buildImage(String path) {
  if (path.isEmpty) {
    return Center(child: Icon(Icons.menu_book, color: Colors.white70, size: 48));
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
      errorBuilder: (context, error, stackTrace) => Center(
        child: Icon(Icons.broken_image, color: Colors.white70, size: 48),
      ),
    );
  }
  if (path.toLowerCase().endsWith('.svg')) {
    return SvgPicture.asset(path, fit: BoxFit.cover);
  }
  return Image.asset(
    path,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => Center(
      child: Icon(Icons.broken_image, color: Colors.white70, size: 48),
    ),
  );
}
