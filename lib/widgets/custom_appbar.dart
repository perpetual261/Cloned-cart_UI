import 'package:flutter/material.dart';
import 'package:untitled/themes/app_theme.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;

  const CustomAppbar({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: Colors.black.withValues(alpha: 0.4),
      title: title != null
          ? Text(
              title!,
              style: TextStyle(
                fontSize: 17,
                color: AppColor.primary,
                fontWeight: FontWeight.bold,
              ),
            )
          : null,
      centerTitle: true,
      backgroundColor: Color(0xFFF6F5F5),
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back_ios_outlined, size: 18),
        padding: EdgeInsets.only(top: 15),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
