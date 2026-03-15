import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

/// Holds the full state of the shopping cart: a map of product ID → CartItem.
class CartState {
  final Map<int, CartItem> items;

  const CartState({required this.items});

  /// Creates an empty cart state.
  factory CartState.empty() => const CartState(items: {});

  /// Returns all cart items as an ordered list.
  List<CartItem> get itemList => items.values.toList();

  /// Sum of all line totals in the cart.
  double get totalPrice =>
      items.values.fold(0.0, (sum, item) => sum + item.lineTotal);

  /// Total number of individual product units in the cart.
  int get itemCount =>
      items.values.fold(0, (sum, item) => sum + item.quantity);

  /// Returns a new [CartState] with updated [items] map.
  CartState copyWith({Map<int, CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }
}

/// Manages the cart state and exposes mutation methods to the UI.
class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState.empty());

  /// Adds a [product] to the cart. If it already exists, increments quantity.
  void addToCart(Product product) {
    final currentItems = Map<int, CartItem>.from(state.items);
    if (currentItems.containsKey(product.id)) {
      // Product exists → increment quantity
      currentItems[product.id] = currentItems[product.id]!
          .copyWith(quantity: currentItems[product.id]!.quantity + 1);
    } else {
      // New product → create a CartItem with quantity 1
      currentItems[product.id] = CartItem(product: product, quantity: 1);
    }
    state = state.copyWith(items: currentItems);
  }

  /// Removes a product entirely from the cart by its [productId].
  void removeFromCart(int productId) {
    final currentItems = Map<int, CartItem>.from(state.items)
      ..remove(productId);
    state = state.copyWith(items: currentItems);
  }

  /// Increases the quantity of the cart item with [productId] by 1.
  void increaseQuantity(int productId) {
    final currentItems = Map<int, CartItem>.from(state.items);
    if (currentItems.containsKey(productId)) {
      currentItems[productId] = currentItems[productId]!
          .copyWith(quantity: currentItems[productId]!.quantity + 1);
      state = state.copyWith(items: currentItems);
    }
  }

  /// Decreases the quantity of the cart item with [productId] by 1.
  /// Removes the item if the quantity would drop to 0.
  void decreaseQuantity(int productId) {
    final currentItems = Map<int, CartItem>.from(state.items);
    if (!currentItems.containsKey(productId)) return;

    final currentQty = currentItems[productId]!.quantity;
    if (currentQty <= 1) {
      currentItems.remove(productId); // Remove item when qty reaches 0
    } else {
      currentItems[productId] =
          currentItems[productId]!.copyWith(quantity: currentQty - 1);
    }
    state = state.copyWith(items: currentItems);
  }

  /// Clears all items from the cart (used after successful checkout).
  void clearCart() {
    state = CartState.empty();
  }

  /// Returns the total price of all items in the cart.
  double getTotalPrice() => state.totalPrice;

  /// Returns the total number of individual product units in the cart.
  int getCartItemCount() => state.itemCount;
}

/// Global provider for the cart state.
final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
