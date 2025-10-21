import 'package:flutter/material.dart';
import 'package:untitled/pages/profile_page.dart';
import 'package:untitled/themes/app_theme.dart';
import 'package:untitled/widgets/categories_items.dart';
import 'package:untitled/widgets/custom_appbar.dart';
import 'package:untitled/widgets/custom_textfield.dart';

import 'cart_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F5F5),
      appBar: CustomAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Categories', style: AppTextStyle.headline),
            const SizedBox(height: 20),
            CustomTextField(),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  crossAxisCount: 2,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return CategoriesItems(
                    text: item.text,
                    imageAsset: item.imageAsset,
                    quantity: item.quantity,
                    onTap: () {
                      Navigator.pushNamed(context, '/detailsPage');
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
