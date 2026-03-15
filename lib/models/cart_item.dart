import 'product.dart';

/// Represents a single item in the shopping cart.
class CartItem {
  final Product product;
  final int quantity;

  const CartItem({
    required this.product,
    required this.quantity,
  });

  /// Creates a copy of this CartItem with an updated quantity.
  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  /// Returns the total price for this cart item (unit price × quantity).
  double get lineTotal => product.price * quantity;
}
