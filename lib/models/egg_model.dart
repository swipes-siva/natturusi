class EggModel {
  final String eggType;
  final double pricePerEgg;
  final double pricePerDozen;
  final int stock;
  final String description;
  final String image;

  EggModel({
    required this.eggType,
    required this.pricePerEgg,
    required this.pricePerDozen,
    required this.stock,
    required this.description,
    required this.image,
  });
}