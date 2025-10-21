import 'package:flutter/material.dart';
//import 'package:untitled/widgets/categories_items.dart';
import 'package:untitled/widgets/custom_appbar.dart';
import 'package:untitled/widgets/custom_filter_chips.dart';

import '../themes/app_theme.dart';
import '../widgets/custom_textfield.dart';
import '/widgets/veggie_tile.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F5F5),
      appBar: CustomAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Vegetables', style: AppTextStyle.headline),
              const SizedBox(height: 20),
              CustomTextField(),
              const SizedBox(height: 20),
              CustomFilterChips(),
              const SizedBox(height: 30),
              VeggieTile(
                image: 'assets/images/vegetable1.png',
                name: 'Boston Lettuce',
                price: '1.10',
              ),
              const SizedBox(height: 30),
              VeggieTile(
                image: 'assets/images/vegetable2.png',
                name: 'Purple Cauliflower',
                price: '1.45',
              ),
              const SizedBox(height: 30),
              VeggieTile(
                image: 'assets/images/vegetable3.png',
                name: 'Savoy Cabbage',
                price: '1.10',
              ),
              const SizedBox(height: 30),
              //.map((tile) => VeggieTile(image: tile.image, name: tile.name, price: tile.price)).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
