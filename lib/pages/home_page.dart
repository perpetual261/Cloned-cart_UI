import 'package:flutter/material.dart';
import 'package:untitled/pages/categories_page.dart';
import 'package:untitled/themes/app_theme.dart';
import 'package:untitled/widgets/custom_textbutton.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF8C33FF),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/images/logo.png'),
            const Spacer(),
            Expanded(
              flex: 3,
              child: SizedBox(
                width: double.infinity,
                // height: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(25),
                    topLeft: Radius.circular(25),
                  ),
                  child: Container(
                    color: Color(0xFFF6F5F5),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          const SizedBox(height: 30),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Container(
                              padding: EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0XFFFFFFFF),
                              ),
                              child: Image.asset('assets/images/box.png'),
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            textAlign: TextAlign.center,
                            'Non-Contact \n Deliveries',

                            style: AppTextStyle.headline,
                          ),
                          const SizedBox(height: 15),
                         const Text(
                            textAlign: TextAlign.center,
                            "When placing an order, select the option \n “Contactless delivery” and the courier will leave \n your order at the door.",
                            style: AppTextStyle.body,
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 53,
                            width: 380,
                            child: CustomTextButton(
                              text: 'Order Now',
                              onPressed: () {
                                Navigator.pushNamed(context, '/mainScreen');
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: Color(0xFF9586A8),
                            ),
                            onPressed: () {},
                            child: Text('DISMISS'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
