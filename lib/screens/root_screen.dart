import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class RootScreen extends StatefulWidget {
  static const routeName = "/RootScreen";
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late List<Widget> screens;
  int currentscreen = 0;
  late PageController controller;

  @override
  void initState() {
    super.initState();
    screens = [HomeScreen(), CartScreen(), const ProfileScreen()];
    controller = PageController(initialPage: currentscreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: controller,
        children: screens,
        onPageChanged: (index) {
          setState(() {
            currentscreen = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentscreen,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: (index) {
          setState(() {
            currentscreen = index;
          });
          controller.jumpToPage(index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(IconlyBold.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(IconlyBold.buy), label: 'Cart'),
          BottomNavigationBarItem(
            icon: Icon(IconlyBold.profile),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
