import 'package:flutter/material.dart';
import 'package:untitled/pages/cart_page.dart';
import 'package:untitled/pages/categories_page.dart';
import 'package:untitled/pages/details_page.dart';
import 'package:untitled/pages/home_page.dart';
import 'package:untitled/pages/main_screen.dart';
import 'package:untitled/pages/payment_page.dart';
import 'package:untitled/pages/profile_page.dart';
import 'package:untitled/pages/veggie_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //initialRoute: '/',
      routes: {
        //   '/': (context) => HomePage(),
        '/mainScreen': (context) => MainScreen(),
        '/categories': (context) => CategoriesPage(),
        '/detailsPage': (context) => DetailsPage(),
        '/veggieItem': (context) => VeggieItem(),
        '/paymentPage': (context) => PaymentPage(),
      },
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(useMaterial3: true),

      home: const HomePage(),
    );
  }
}
