class Product {
  final int Id;
  final String Name;
  final double Price;
  final String Image;

  Product({
    required this.Id,
    required this.Name,
    required this.Price,
    required this.Image,
  });

  static List<Product> productList = [
    Product(
      Id: 1,
      Name: 'Honey lime combo',
      Price: 2000,
      Image: 'assets/images/Honey_lime_combo.png',
    ),
    Product(
      Id: 2,
      Name: 'Berry mango combo',
      Price: 3000,
      Image: 'assets/images/Berry_mango_combo.png',
    ),
  ];
  static List<Product> product=[
    Product(
      Id: 3,
      Name: 'Quinoa fruit salad',
      Price: 2000,
      Image: 'assets/images/Quinoa_Fruit_Salad.png',
    ),
    Product(
      Id: 4,
      Name: 'Tropical fruit salad',
      Price: 3000,
      Image: 'assets/images/Tropical_fruit_salad.png',
    ),
    Product(
      Id: 5,
      Name: 'melon fruit salad',
      Price: 4000,
      Image: 'assets/images/Honey_lime_combo.png',
    ),
  ];
}
