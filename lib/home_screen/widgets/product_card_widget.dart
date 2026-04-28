import 'package:cic_training/models/product_model.dart';
import 'package:cic_training/peoduct_details/product_details_screen.dart';
import 'package:flutter/material.dart';

class ProductCardWidget extends StatelessWidget {
  final ProductModel myProductModel;

  const ProductCardWidget({required this.myProductModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return ProductDetailsScreen(
                myProductModel.imageUrl,
                myProductModel.name,
                myProductModel.id.toString(),
              );
            },
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: 'image${myProductModel.id}',
            child: Image.network(
              height: 100,
              myProductModel.imageUrl,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress != null) return Center(child: CircularProgressIndicator());
                return child;
              },
              errorBuilder: (context, error, stackTrace) {
                return Text('erro while loadoing ');
              },
            ),
          ),
          Text(myProductModel.name, style: TextStyle(fontSize: 20)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('\$${myProductModel.price}', style: TextStyle(fontSize: 20)),
              Text('99', style: TextStyle(fontSize: 15)),
              Spacer(),
              Container(
                width: 60,
                height: 40,
                margin: EdgeInsets.only(right: 10),
                child: Stack(
                  children: List.generate(
                    myProductModel.buyersImages.length > 3
                        ? 3
                        : myProductModel.buyersImages.length,
                    (index) {
                      return Positioned(
                        left: index * 15,
                        child: SizedBox(
                          height: 30,
                          child: CircleAvatar(
                            radius: 10,
                            backgroundImage: NetworkImage(
                              myProductModel.buyersImages[index],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),

          Row(
            children: List.generate(5, (index) {
              if (index < myProductModel.rate.floor()) {
                return Icon(Icons.star, color: Colors.amber);
              } else if (index < myProductModel.rate &&
                  myProductModel.rate % 1 != 0) {
                return Icon(Icons.star_half, color: Colors.amber);
              }
              return Icon(Icons.star_border, color: Colors.amber);
            }),
          ),
        ],
      ),
    );
  }
}
