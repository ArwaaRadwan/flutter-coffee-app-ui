class DrinkModel {
  String name;
  String image;
  String title;
  String price;

  DrinkModel({
    required this.name,
    required this.image,
    required this.title,
    required this.price,
  });

  static List<DrinkModel> drinks = [
    DrinkModel(
      name: ' MilkShake Vanilla',
      image: 'assets/milkshake_vanilla.png',
      title: 'With Oat Milk',
      price: '\$4.20',
    ),
    DrinkModel(
      name: ' MilkShake Strawberry',
      image: 'assets/milkshake_strawberry.png',
      title: 'With Milk',
      price: '\$3.80',
    ),
    DrinkModel(
      name: ' MilkShake Banana',
      image: 'assets/milkshake_banana.png',
      title: 'Without Milk',
      price: '\$2.50',
    ),
    DrinkModel(
      name: 'Salted Caramel',
      image: 'assets/salted_caramel.png',
      title: 'Without Milk',
      price: '\$5.80',
    ),
    DrinkModel(
      name: 'Chocolate',
      image: 'assets/chocolate.png',
      title: 'Without Milk',
      price: '\$3.60',
    ),
  ];
}
