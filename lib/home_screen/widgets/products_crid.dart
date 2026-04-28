import 'package:cic_training/home_screen/widgets/product_card_widget.dart';
import 'package:cic_training/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductsCrid extends StatefulWidget {
  ProductsCrid({super.key});

  @override
  State<ProductsCrid> createState() => _ProductsCridState();
}

class _ProductsCridState extends State<ProductsCrid> {
  List<String> categories = [
    'Explore',
    'popular',
    'Newest Deals',
    'High ratings',
  ];

  int currentIndex = 0;

  PageController pageController = PageController();


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(categories.length, (index) {
              bool isSelected = currentIndex == index;

              return InkWell(
                onTap: () {
                  setState(() {
                    pageController.animateToPage(
                      index,
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  });
                },
                child: Column(
                  children: [
                    Text(
                      categories[index],
                      style: TextStyle(fontSize: isSelected ? 20 : 15),
                    ),
                    if (isSelected)
                      Container(
                        height: 6,
                        width: 6,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
        Expanded(
          child: PageView(
            controller: pageController,
            onPageChanged: (currentPage) {
              setState(() {
                currentIndex = currentPage;
              });
            },
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  double maxWidth = constraints.maxWidth;
                  int numOfProductsInRow =maxWidth > 600 && maxWidth < 900 ?  3 : 2;
                  return Padding(
                    padding: const EdgeInsets.only(left: 16),
                    child: GridView.count(
                      crossAxisCount: numOfProductsInRow,
                      children: List.generate(
                        ProductModel.dummyProducts.length,
                            (index) => ProductCardWidget(
                          myProductModel: ProductModel.dummyProducts[index],
                        ),
                      ),
                      crossAxisSpacing: 3,
                      childAspectRatio: numOfProductsInRow == 2 ? 0.9 : 1.3,
                    ),
                  );
                },
              ),
              Center(child: Text('popular screen')),
              Center(child: Text('newest screen')),
              Center(child: Text('high rating screen')),
            ],
          ),
        ),
      ],
    );
  }
}
