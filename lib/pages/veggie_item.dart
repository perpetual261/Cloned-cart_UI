import 'package:flutter/material.dart';
import 'package:untitled/pages/cart_page.dart';
import 'package:untitled/themes/app_theme.dart';
import 'package:untitled/widgets/custom_outlined_button.dart';
import 'package:untitled/widgets/custom_textbutton.dart';

class VeggieItem extends StatefulWidget {
  const VeggieItem({super.key});

  @override
  State<VeggieItem> createState() => _VeggieItemState();
}

class _VeggieItemState extends State<VeggieItem> {
  final _controller = PageController();

  final List<String> images = [
    'assets/images/vegetable4.png',
    'assets/images/vegetable2.png',
    'assets/images/vegetable3.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        // alignment: AlignmentDirectional.bottomCenter,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Image.asset(
                images[index],
                repeat: ImageRepeat.repeatY,

                //   width: double.infinity,
                fit: BoxFit.cover,
              );
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 30, horizontal: 18),
              height: MediaQuery.of(context).size.height * 0.68,
              decoration: BoxDecoration(
                color: Color(0xFFF6F5F5),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(30),
                  topLeft: Radius.circular(30),
                ),
              ),
              width: double.infinity,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Boston Lettuce', style: AppTextStyle.headline),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text('1.10', style: AppTextStyle.headline),
                      const SizedBox(width: 4),
                      Text(
                        '\$/piece',
                        style: TextStyle(
                          color: AppColor.secondary,
                          //  fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '~ 150 gr / piece',
                    style: TextStyle(
                      color: Color(0xFF06BE77),
                      fontWeight: FontWeight.w600,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text('Spain', style: AppTextStyle.headline2),
                  const SizedBox(height: 10),
                  Text(
                    'Lettuce is an annual plant of the daisy family, Asteraceae. It is most often grown as a leaf vegetable, but sometimes for its stem and seeds. Lettuce is most often used for salads, although it is also seen in other kinds of food, such as soups, sandwiches and wraps; it can also be grilled.',
                    style: TextStyle(color: AppColor.secondary, fontSize: 17),
                  ),
                  const SizedBox(height: 70),
                  Row(
                    children: [
                      SizedBox(height: 53, child: CustomOutlinedButton()),
                      const SizedBox(width: 20),
                      SizedBox(
                        height: 53,
                        width: 280,
                        child: CustomTextButton(
                          text: 'ADD TO CART',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartPage(),
                              ),
                            );
                          },

                          //  foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//
