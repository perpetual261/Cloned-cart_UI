import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CustomOutlinedButton extends StatelessWidget {
  const CustomOutlinedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: BorderSide(color: Color(0xFFD9D0E3)),
        backgroundColor: Colors.white,
      ),
      onPressed: () {},
      child: Icon(Icons.favorite_border, color: AppColor.secondary),
    );
  }
}
