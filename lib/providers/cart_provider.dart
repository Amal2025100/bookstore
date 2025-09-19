import 'package:flutter/foundation.dart';
import '../models/book.dart';

class CartProvider extends ChangeNotifier {
  final List<Book> _items = [];

  List<Book> get items => List.unmodifiable(_items);

  void add(Book book) {
    _items.add(book);
    notifyListeners();
  }

  void remove(Book book) {
    _items.remove(book);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  double get total => _items.fold(0.0, (sum, b) => sum + b.price);

  int get count => _items.length;
}
