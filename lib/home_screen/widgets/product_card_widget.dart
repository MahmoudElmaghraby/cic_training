import 'package:cic_training/models/product_model.dart';
import 'package:cic_training/peoduct_details/product_details_screen.dart';
import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {

  final ProductModel myProductModel;

  ProductCardWidget({required this.myProductModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return ProductDetailsScreen(myProductModel.imageUrl, myProductModel.name);
            },
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(height: 100, myProductModel.imageUrl),
          Text(myProductModel.name, style: TextStyle(fontSize: 20)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('\$${myProductModel.price}', style: TextStyle(fontSize: 25)),
              Text('99', style: TextStyle(fontSize: 15)),
              SizedBox(width: 50),
            ],
          ),

          Row(
            children: [
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star, color: Colors.amber),
              Icon(Icons.star_half, color: Colors.amber),
            ],
          ),
        ],
      ),
    );
  }
}
