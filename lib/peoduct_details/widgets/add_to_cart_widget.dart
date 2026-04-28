import 'package:flutter/material.dart';

class AddToCartWidget extends StatefulWidget {
  const AddToCartWidget({super.key});

  @override
  State<AddToCartWidget> createState() => _AddToCartWidgetState();
}

class _AddToCartWidgetState extends State<AddToCartWidget> {

  bool isClicked = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        setState(() {
          isClicked = !isClicked;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 600),
        curve: Curves.bounceInOut,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.red),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          color: isClicked ? Colors.green : Colors.white
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text( isClicked?'added successfully' : 'Add to cart', style: TextStyle(fontSize: 25)),
            SizedBox(width: 20),
            Icon(isClicked ? Icons.check : Icons.shopping_cart),
          ],
        ),
      ),
    );
  }
}
