class ProductModel {
  final String imageUrl;
  final String name;
  final double price;
  final double rate;
  final List<String> buyersImages;
  final String buyersNumber;

  ProductModel({
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.rate,
    required this.buyersImages,
    required this.buyersNumber,
  });

  static List<ProductModel> dummyProducts = [
    ProductModel(
      imageUrl:
      'https://freepngimg.com/thumb/running_shoes/48-nike-running-shoes-png-image.png',
      name: 'Nike Air Pegasus',
      price: 180.99,
      rate: 4.5,
      buyersImages: [
        'https://randomuser.me/api/portraits/men/1.jpg',
        'https://randomuser.me/api/portraits/men/2.jpg',
        'https://randomuser.me/api/portraits/men/3.jpg',
      ],
      buyersNumber: '2K',
    ),
    ProductModel(
      imageUrl: 'https://freepngimg.com/thumb/shoes/28090-6-sneaker-file.png',
      name: 'Jordan Jump XV',
      price: 120.99,
      rate: 4.0,
      buyersImages: [
        'https://randomuser.me/api/portraits/men/4.jpg',
        'https://randomuser.me/api/portraits/women/1.jpg',
        'https://randomuser.me/api/portraits/women/2.jpg',
      ],
      buyersNumber: '5K',
    ),
    ProductModel(
      imageUrl:
      'https://freepngimg.com/thumb/running_shoes/44-running-shoes-png-image.png',
      name: 'Nike Raptor',
      price: 260.99,
      rate: 5.0,
      buyersImages: [
        'https://randomuser.me/api/portraits/men/5.jpg',
        'https://randomuser.me/api/portraits/men/6.jpg',
        'https://randomuser.me/api/portraits/women/3.jpg',
      ],
      buyersNumber: '1.8K',
    ),
    ProductModel(
      imageUrl:
      'https://freepngimg.com/thumb/running_shoes/48-nike-running-shoes-png-image.png',
      name: 'Basketball Jordans',
      price: 110.99,
      rate: 4.5,
      buyersImages: [
        'https://randomuser.me/api/portraits/women/4.jpg',
        'https://randomuser.me/api/portraits/women/5.jpg',
        'https://randomuser.me/api/portraits/men/7.jpg',
      ],
      buyersNumber: '8K',
    ),
    ProductModel(
      imageUrl:
      'https://freepngimg.com/thumb/running_shoes/48-nike-running-shoes-png-image.png',
      name: 'Basketball Jordans',
      price: 110.99,
      rate: 4.5,
      buyersImages: [
        'https://randomuser.me/api/portraits/women/4.jpg',
        'https://randomuser.me/api/portraits/women/5.jpg',
        'https://randomuser.me/api/portraits/men/7.jpg',
      ],
      buyersNumber: '8K',
    ),
  ];
}