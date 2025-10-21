import 'package:flutter/material.dart';

import '../themes/app_theme.dart';

class CategoriesItems extends StatelessWidget {
  final String text;
  final String imageAsset;
  final String quantity;
  final void Function()? onTap;

  const CategoriesItems({
    super.key,
    required this.text,
    required this.imageAsset,
    required this.quantity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5),
      child: InkWell(
        onTap: onTap,
        splashColor: Color(0xFFD9D0E3).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: BoxBorder.all(color: Color(0xFFD9D0E3), width: 2),
          ),
          child: Stack(
            children: [
              Image.asset(imageAsset),
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: EdgeInsets.all(8),
                  color: Colors.white,
                  width: double.infinity,
                  height: 60,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Text(
                          text,
                          style: TextStyle(
                            color: AppColor.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Expanded(
                        child: Text(
                          quantity,
                          style: TextStyle(color: AppColor.secondary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<CategoriesItems> items = [
  CategoriesItems(
    text: 'Vegetables',
    imageAsset: 'assets/images/Media.png',
    quantity: '(32)',
    onTap: () {},
  ),
  CategoriesItems(
    text: 'Fruits',
    imageAsset: 'assets/images/oranges.png',
    quantity: '(38)',
    onTap: () {},
  ),
  CategoriesItems(
    text: 'Bread',
    imageAsset: 'assets/images/bread.png',
    quantity: '(32)',
    onTap: () {},
  ),
  CategoriesItems(
    text: 'Sweets',
    imageAsset: 'assets/images/sweet.png',
    quantity: '(15)',
    onTap: () {},
  ),
  CategoriesItems(
    text: 'Cotton',
    imageAsset: 'assets/images/cotton.png',
    quantity: '(23)',
    onTap: () {},
  ),
  CategoriesItems(
    text: 'Coffee',
    imageAsset: 'assets/images/coffee.png',
    quantity: '(45)',
    onTap: () {},
  ),
];
