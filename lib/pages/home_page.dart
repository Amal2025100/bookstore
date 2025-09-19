import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../widgets/book_card.dart';
import '../models/book.dart';

class HomePage extends StatelessWidget {
  final List<Book> books = [
    Book(
        title: 'Flutter Basics',
        author: 'Ali',
        price: 20,
        imageUrl: 'assets/images/books/flutter_basics.svg'),
    Book(
        title: 'Advanced Dart',
        author: 'Sara',
        price: 25,
        imageUrl: 'assets/images/books/advanced_dart.svg'),
    Book(
        title: 'UI/UX Design',
        author: 'John',
        price: 30,
        imageUrl: 'assets/images/books/ui_ux_design.svg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Header(),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(20),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 0.7,
              ),
              itemCount: books.length,
              itemBuilder: (context, index) {
                return BookCard(book: books[index]);
              },
            ),
          ),
          Footer(),
        ],
      ),
    );
  }
}
