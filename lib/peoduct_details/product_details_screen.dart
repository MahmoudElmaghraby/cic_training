import 'package:cic_training/peoduct_details/widgets/add_to_cart_widget.dart';
import 'package:cic_training/peoduct_details/widgets/colors_widget.dart';
import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
  String image;
  String name;
  String id;

  ProductDetailsScreen(this.image, this.name, this.id);

  @override
  Widget build(BuildContext context) {

    var screenSize = MediaQuery.of(context).size;

    return Scaffold(
      bottomNavigationBar: AddToCartWidget(),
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
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(child: Image.network(image, height: screenSize.width * 0.4,), tag: 'image${id}',),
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
      ),
    );
  }
}
