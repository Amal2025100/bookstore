import 'package:flutter/material.dart';
import '../utils/styles.dart';

class Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppStyles.secondaryColor,
      padding: EdgeInsets.all(20),
      child: Center(
        child: Text(
          '© 2025 BookStore. All rights reserved.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
