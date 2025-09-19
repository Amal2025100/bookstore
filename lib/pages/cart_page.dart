import 'package:flutter/material.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../models/book.dart';
import '../utils/styles.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final List<Book> cartItems = cart.items;
    final double total = cart.total;

    return Scaffold(
      body: Column(
        children: [
          Header(),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(20),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final book = cartItems[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: AppStyles.backgroundColor,
                      border: Border.all(color: AppStyles.secondaryColor),
                      borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(book.title,
                          style: TextStyle(
                              fontSize: AppStyles.subtitleFontSize,
                              color: AppStyles.textColor)),
                      Text('\$${book.price}',
                          style: TextStyle(
                              fontSize: AppStyles.bodyFontSize,
                              color: AppStyles.textColor)),
                      IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          context.read<CartProvider>().remove(book);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('تم حذف ${book.title} من السلة'),
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      )
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الإجمالي: \$${total.toStringAsFixed(2)}',
                    style: TextStyle(
                        fontSize: AppStyles.titleFontSize,
                        fontWeight: FontWeight.bold)),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppStyles.buttonColor,
                    padding: AppStyles.buttonPadding,
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppStyles.buttonRadius)),
                  ),
                  onPressed: () {
                    if (cart.count == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('السلة فارغة'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ));
                      return;
                    }
                    context.read<CartProvider>().clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تم إتمام الطلب بنجاح'),
                        behavior: SnackBarBehavior.floating,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: Text('إنهاء الشراء'),
                )
              ],
            ),
          ),
          Footer(),
        ],
      ),
    );
  }
}
