import 'package:cic_training/home_screen/widgets/product_card_widget.dart';
import 'package:cic_training/home_screen/widgets/products_crid.dart';
import 'package:cic_training/nav_screen/nav_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NavScreen(),
    );
  }
}
