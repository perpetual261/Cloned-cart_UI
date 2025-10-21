import 'package:flutter/material.dart';
import 'package:untitled/widgets/custom_appbar.dart';
import 'package:untitled/widgets/custom_textbutton.dart';

import '../themes/app_theme.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F5F5),
      appBar: CustomAppbar(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Credit/ Debit Card', style: AppTextStyle.headline),
              const SizedBox(height: 4),
              Image.asset('assets/images/card2.png'),

              Center(child: Image.asset('assets/images/Take a photo icon.png')),
              const SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    PaymentTextField(
                      validator: (value) {},
                      labelText: 'Name on card',
                      hintText: 'Alexandra Smith',
                    ),
                    const SizedBox(height: 30),
                    PaymentTextField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter name';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.number,
                      labelText: 'Card Number',
                      hintText: '4747  4747  4747  4747',
                      suffix: 'assets/images/mc.png',
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: PaymentTextField(
                            keyboardType: TextInputType.text,
                            labelText: 'Expiry date',
                            hintText: '07/21',
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: PaymentTextField(
                            keyboardType: TextInputType.number,
                            labelText: 'CVC',
                            hintText: '474',
                            suffix: 'assets/images/card3.png',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      height: 53,
                      width: 380,
                      child: CustomTextButton(text: 'USE THIS CARD'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final String? suffix;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  const PaymentTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.suffix,
    this.validator,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: AppColor.primary,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
        suffixIcon: suffix != null ? Image.asset(suffix!) : null,
        fillColor: Colors.white,
        filled: true,
        //  label: Text('Name on card'),
        labelText: labelText,
        labelStyle: TextStyle(color: AppColor.secondary, fontSize: 17),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color(0xFFD9D0E3), width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color(0xFFD9D0E3), width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color(0xFFD9D0E3), width: 2),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }
}
