import 'product_model.dart';

class CartModel {
  final ProductModel product;

  double quantity;

  double totalPrice;

  CartModel({
    required this.product,
    required this.quantity,
    required this.totalPrice,
  });
}