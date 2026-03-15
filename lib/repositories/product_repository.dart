import '../models/product.dart';
import '../services/api_service.dart';

/// Repository layer responsible for fetching and transforming product data.
///
/// Calls [ApiService] and maps raw JSON into strongly-typed [Product] objects.
class ProductRepository {
  final ApiService _apiService;

  ProductRepository({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  /// Returns a list of all products from the remote API.
  ///
  /// Throws [ApiException] if the request or parsing fails.
  Future<List<Product>> fetchProducts() async {
    final rawList = await _apiService.getProducts();

    // Convert each JSON map into a Product instance
    return rawList
        .map((json) => Product.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
