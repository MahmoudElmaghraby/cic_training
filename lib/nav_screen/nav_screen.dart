import 'package:cic_training/nav_screen/products_nav_screen.dart';
import 'package:flutter/material.dart';

class NavScreen extends StatefulWidget {
  NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  List<Widget> screens = [
    ProductsNavScreen(),
    Center(child: Text("Favorite")),
    Center(child: Text("Alert")),
    Center(child: Text("Cart")),
  ];

  int currentScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: false,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {},
        child: Icon(Icons.qr_code_scanner, color: Colors.white),
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8,
        padding: EdgeInsets.zero,
        // color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  currentScreenIndex = 0;
                });
              },
              icon: Icon(
                Icons.home,
                size: 40,
                color: currentScreenIndex == 0 ? Colors.red : Colors.grey,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  currentScreenIndex = 1;
                });
              },
              icon: Icon(
                Icons.favorite,
                size: 40,
                color: currentScreenIndex == 1 ? Colors.red : Colors.grey,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  currentScreenIndex = 2;
                });
              },
              icon: Icon(
                Icons.notifications,
                size: 40,
                color: currentScreenIndex == 2 ? Colors.red : Colors.grey,
              ),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  currentScreenIndex = 3;
                });
              },
              icon: Icon(
                Icons.shopping_cart,
                size: 40,
                color: currentScreenIndex == 3 ? Colors.red : Colors.grey,
              ),
            ),
          ],
        ),
      ),
      body: screens[currentScreenIndex],
    );
  }
}
