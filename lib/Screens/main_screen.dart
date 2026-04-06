import 'package:flutter/material.dart';
import 'package:flutter_shop/Screens/cart_screen.dart';
import 'package:flutter_shop/Screens/home_screen.dart';
import 'package:flutter_shop/Screens/profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();

}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const CartScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('shop'),
        actions: [
          IconButton(
            onPressed: () {
              currentIndex = 1;
              setState(() {});              
            },
            icon: Icon(Icons.shopping_cart_outlined))
        ],
      ),
      body: screens[currentIndex],
      bottomNavigationBar:NavigationBar(
        selectedIndex: currentIndex,
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
          ],
          onDestinationSelected: (int value) {
            setState(() {
              currentIndex = value;
            });
          }, 
        )
    );
  }

}