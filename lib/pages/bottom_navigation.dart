import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:shoppingapp/pages/home.dart';
import 'package:shoppingapp/pages/order.dart';
import 'package:shoppingapp/pages/profile.dart';
import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  late List<Widget> pages;

  late Home HomePage;
  late Order OrderPage;
  late Profile ProfilePage;
  int curentTabIndex = 0;

  @override
  void initState() {
    HomePage = const Home();
    OrderPage = Order();
    ProfilePage = Profile();

    pages = [HomePage, OrderPage, ProfilePage];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 45,
        backgroundColor: Colors.white,
        color: Colors.black,
        animationDuration: const Duration(milliseconds: 500),
        onTap: (index) {
          setState(() {
            curentTabIndex = index;
          });
        },
        items: const [
          Icon(Icons.home_outlined, size: 25, color: Colors.white),
          Icon(Icons.shopping_bag_outlined, size: 25, color: Colors.white),
          Icon(Icons.person_outlined, size: 25, color: Colors.white),
        ],
      ),
      body: pages[curentTabIndex],
    );
  }
}
