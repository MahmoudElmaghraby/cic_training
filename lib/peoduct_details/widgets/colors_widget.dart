import 'package:flutter/material.dart';

class ColorsWidget extends StatefulWidget {
  const ColorsWidget({super.key});

  @override
  State<ColorsWidget> createState() => _ColorsWidgetState();
}

class _ColorsWidgetState extends State<ColorsWidget> {
  List<Color> availableColors = [
    Colors.red,
    Colors.amber,
    Colors.blue,
    Colors.black,
  ];

  int currentColorIndex = 0;



  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(availableColors.length, (index) {
        bool isColorSelected = currentColorIndex == index;
        return Row(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  currentColorIndex = index;

                });
              },
              child: Stack(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: availableColors[index],
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (isColorSelected)
                    Positioned(
                      right: 0,
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Icon(
                        Icons.check,
                        color: currentColorIndex == 3
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: 20),
          ],
        );
      }),
      // Stack(
      //   children: [
      //     Container(
      //       height: 30,
      //       width: 30,
      //       decoration: BoxDecoration(
      //         color: Colors.red,
      //         shape: BoxShape.circle,
      //       ),
      //     ),
      //     Positioned(
      //       right: 0,
      //       left: 0,
      //       top: 0,
      //       bottom: 0,
      //       child: Icon(Icons.check),
      //     ),
      //   ],
      // ),
      // SizedBox(width: 30),
      // Container(
      //   height: 30,
      //   width: 30,
      //   decoration: BoxDecoration(
      //     color: Colors.amber,
      //     shape: BoxShape.circle,
      //   ),
      // ),
      // SizedBox(width: 30),
      // Container(
      //   height: 30,
      //   width: 30,
      //   decoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
      // ),
      // SizedBox(width: 30),
      // Container(
      //   height: 30,
      //   width: 30,
      //   decoration: BoxDecoration(
      //     color: Colors.black,
      //     shape: BoxShape.circle,
      //   ),
      // ),
    );
  }
}
