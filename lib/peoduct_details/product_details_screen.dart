import 'package:cic_training/peoduct_details/widgets/colors_widget.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  String image;
  String name;

  ProductDetailsScreen(this.image, this.name);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.red),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Add to cart', style: TextStyle(fontSize: 25)),
            SizedBox(width: 20),
            Icon(Icons.shopping_cart),
          ],
        ),
      ),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        title: Text(
          'Purchase',
          style: TextStyle(color: Colors.red, fontSize: 30),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(image),
              Text(name, style: TextStyle(fontSize: 30)),
              Text(
                'Limited edition nike sneakers, marketed in 2021 over 20+ countries globally',
                style: TextStyle(fontSize: 25),
              ),
              Text('Colors available'),
              ColorsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
