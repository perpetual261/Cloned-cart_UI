import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(decoration: InputDecoration(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(27),
        borderSide: BorderSide(color: Color(0xFFD9D0E3), width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(27),
        borderSide: BorderSide(color: Color(0xFFD9D0E3), width: 2),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(27),
        borderSide: BorderSide(color: Color(0xFFD9D0E3)),
      ),
      //  border: InputBorder.none,
      fillColor: Colors.white,
      filled: true,
      prefixIcon: Icon(Icons.search),
      hintText: 'Search',
      hintStyle: AppTextStyle.body,
    ),);
  }
}
