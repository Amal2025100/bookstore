import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bookstore_flutter_web/main.dart';
import 'package:bookstore_flutter_web/widgets/header.dart';
import 'package:bookstore_flutter_web/widgets/book_card.dart';

void main() {
  testWidgets('HomePage displays Header and BookCards', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(BookStoreApp());

    // تحقق أن Header موجود
    expect(find.byType(Header), findsOneWidget);

    // تحقق أن على الأقل BookCard موجودة
    expect(find.byType(BookCard), findsWidgets);

    // تحقق أن نص أحد الكتب موجود
    expect(find.text('Flutter Basics'), findsOneWidget);
  });
}
