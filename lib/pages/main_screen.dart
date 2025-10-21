import 'package:flutter/material.dart';
import 'package:untitled/pages/profile_page.dart';

import 'cart_page.dart';
import 'categories_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [CategoriesPage(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFD9D0E3))),
        ),
        child: BottomNavigationBar(
          iconSize: 23,
          backgroundColor: const Color(0xFFF8F8F8),
          showUnselectedLabels: false,
          showSelectedLabels: false,
          onTap: (int index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          currentIndex: _selectedIndex,
          selectedItemColor: const Color(0xFF7203FF),
          unselectedItemColor: const Color(0xFF9586A8),
          items: [
            BottomNavigationBarItem(
              activeIcon: const Icon(Icons.grid_view_rounded),
              label: 'Home',
              icon: const Icon(Icons.grid_view),
            ),
            BottomNavigationBarItem(
              label: 'Home',
              icon: const Icon(Icons.shopping_cart_outlined),
            ),
            BottomNavigationBarItem(
              label: 'Home',
              activeIcon: const Icon(Icons.person_2),
              icon: const Icon(Icons.person_2_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
