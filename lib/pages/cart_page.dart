import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/themes/app_theme.dart';
import 'package:untitled/widgets/custom_appbar.dart';
import 'package:untitled/widgets/custom_row_items.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int? selectedIndex;

  bool _isSwitchValue = true;

  void _onSelect(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F5F5),
      appBar: CustomAppbar(title: 'Checkout'),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Payment method', style: AppTextStyle.headline2),
                ChangeButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/paymentPage');
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Icon(Icons.credit_card_rounded, color: AppColor.primary),
                const SizedBox(width: 25),
                Text('**** **** **** 4747', style: AppTextStyle.body),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery address', style: AppTextStyle.headline2),
                ChangeButton(),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/home.png'),
                const SizedBox(width: 25),
                Text(
                  "Alexandra Smith\n  Cesu 31 k-2 5.st, SIA Chili\n  Riga\n  LV–1012\n  Latvia",
                  style: AppTextStyle.body,
                ),
              ],
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery options', style: AppTextStyle.headline2),
                ChangeButton(),
              ],
            ),
            const SizedBox(height: 30),
            CustomRowItems(
              text: "I'll pick it up myself",
              leading: Icon(Icons.directions_walk, color: AppColor.primary),
              selected: selectedIndex == 0,
              onChanged: () {
                return _onSelect(0);
              },
            ),
            const SizedBox(height: 35),
            CustomRowItems(
              text: 'By Courier',
              leading: Icon(Icons.directions_bike, color: AppColor.primary),
              selected: selectedIndex == 1,
              onChanged: () {
                return _onSelect(1);
              },
            ),
            const SizedBox(height: 35),
            CustomRowItems(
              text: 'By Drone',
              leading: Image.asset(
                'assets/images/Drone.png',
                color: AppColor.primary,
              ),
              selected: selectedIndex == 2,
              onChanged: () {
                return _onSelect(2);
              },
            ),

            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Non-contact-delivery', style: AppTextStyle.headline2),
                CupertinoSwitch(
                  activeTrackColor: Color(0xFFE2CBFF),
                  value: _isSwitchValue,
                  onChanged: (newValue) {
                    setState(() {
                      _isSwitchValue = newValue;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChangeButton extends StatelessWidget {
  final void Function()? onPressed;

  const ChangeButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text('CHANGE', style: TextStyle(color: Color(0xFF7203FF))),
    );
  }
}
