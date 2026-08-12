import '../models/cart_model.dart';

class CartService {
  static final List<CartModel> cartItems = [];

  static void addToCart(CartModel cartItem) {
    cartItems.add(cartItem);
  }

  static void removeFromCart(CartModel cartItem) {
    cartItems.remove(cartItem);
  }

  static double getTotalPrice() {
    double total = 0;

    for (var item in cartItems) {
      total += item.totalPrice;
    }

    return total;
  }

  static void clearCart() {
    cartItems.clear();
  }
}