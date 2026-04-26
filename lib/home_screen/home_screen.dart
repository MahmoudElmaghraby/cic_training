import 'package:cic_training/home_screen/widgets/product_card_widget.dart';
import 'package:cic_training/home_screen/widgets/products_crid.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Kicker',
            style: TextStyle(color: Colors.red, fontSize: 40),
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
      ),
    );
  }
}
