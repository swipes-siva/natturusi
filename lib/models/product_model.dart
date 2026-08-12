class ProductModel {
  /// Unique Product ID
  final String id;

  /// Product Name
  final String name;

  /// Product Description
  final String description;

  /// Actual Price
  final double price;

  /// Discount Price
  final double discountPrice;

  /// Customer Rating
  final double rating;

  /// Product Image Path / URL
  final String image;

  /// Category
  /// Example:
  /// Live Chicken
  /// Eggs
  /// Chicken Meat
  final String category;

  /// Selling Unit
  /// kg
  /// piece
  /// tray
  /// dozen
  final String unit;

  /// Available Stock
  final bool inStock;

  /// Quantity Available
  final int stockQuantity;

  /// Is Product Featured
  final bool isFeatured;

  /// Is Product Popular
  final bool isPopular;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPrice,
    required this.rating,
    required this.image,
    required this.category,
    required this.unit,
    required this.inStock,
    required this.stockQuantity,
    required this.isFeatured,
    required this.isPopular,
  });

  /// Convert Object -> JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "description": description,
      "price": price,
      "discountPrice": discountPrice,
      "rating": rating,
      "image": image,
      "category": category,
      "unit": unit,
      "inStock": inStock,
      "stockQuantity": stockQuantity,
      "isFeatured": isFeatured,
      "isPopular": isPopular,
    };
  }

  /// Convert JSON -> Object
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
      price: (json["price"] as num).toDouble(),
      discountPrice: (json["discountPrice"] as num).toDouble(),
      rating: (json["rating"] as num).toDouble(),
      image: json["image"],
      category: json["category"],
      unit: json["unit"],
      inStock: json["inStock"],
      stockQuantity: json["stockQuantity"],
      isFeatured: json["isFeatured"],
      isPopular: json["isPopular"],
    );
  }

  /// Create a modified copy of the product
  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    double? rating,
    String? image,
    String? category,
    String? unit,
    bool? inStock,
    int? stockQuantity,
    bool? isFeatured,
    bool? isPopular,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      rating: rating ?? this.rating,
      image: image ?? this.image,
      category: category ?? this.category,
      unit: unit ?? this.unit,
      inStock: inStock ?? this.inStock,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isFeatured: isFeatured ?? this.isFeatured,
      isPopular: isPopular ?? this.isPopular,
    );
  }
}