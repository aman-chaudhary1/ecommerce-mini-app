/// Application-wide constants used across layers.
class AppConstants {
  AppConstants._(); // Prevent instantiation

  // --- API ---
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';

  // --- Spacing ---
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // --- Border Radius ---
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;

  // --- Card Elevation ---
  static const double cardElevation = 2.0;

  // --- Strings ---
  static const String appName = 'ShopMini';
  static const String productsTabLabel = 'Products';
  static const String cartTabLabel = 'Cart';
  static const String addToCart = 'Add to Cart';
  static const String checkout = 'Checkout';
  static const String emptyCartMessage = 'Your cart is empty.\nStart shopping to add items!';
  static const String orderSuccessTitle = 'Order Placed! 🎉';
  static const String orderSuccessMessage =
      'Your order has been placed successfully.\nThank you for shopping with us!';
  static const String retryLabel = 'Retry';
  static const String somethingWentWrong = 'Something went wrong. Please try again.';
}
