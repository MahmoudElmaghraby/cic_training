import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../home_screen/widgets/products_crid.dart';

class ProductsNavScreen extends StatelessWidget {
  const ProductsNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLandscap = MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: isLandscap ?null: AppBar(
        title: Text(
          'Kicker',
          style: GoogleFonts.pacifico(fontSize: 40, color: Colors.red),
        ),
        centerTitle: true,
        leading: Icon(Icons.menu),
        actions: [
          CircleAvatar(child: Icon(Icons.person)),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: TextFormField(
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.search),
                  hint: Text('e.g Nike Air Jordans'),
                  enabledBorder: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(),
                ),
              ),
            ),

            Expanded(child: ProductsCrid()),
          ],
        ),
      ),
    );
  }
}
