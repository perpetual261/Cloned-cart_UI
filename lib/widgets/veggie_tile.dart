import 'package:flutter/material.dart';
import 'package:untitled/widgets/custom_outlined_button.dart';

import '../themes/app_theme.dart';

class VeggieTile extends StatelessWidget {
  final String image;
  final String name;
  final String price;
  //  final void Function()? onTap;

  const VeggieTile({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    // this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, '/veggieItem');
          },
          splashColor: AppColor.primary.withValues(alpha: 0.3),
          child: Image.asset(image),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                color: AppColor.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Text(
                  price,
                  style: TextStyle(
                    color: AppColor.primary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 2),
                Text(
                  '\$/piece',
                  style: TextStyle(color: AppColor.secondary, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                CustomOutlinedButton(),
                const SizedBox(width: 15),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Color(0xFF0BCE83),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  onPressed: () {},
                  child: Icon(Icons.shopping_cart_outlined),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
