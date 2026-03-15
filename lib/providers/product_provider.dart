import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../repositories/product_repository.dart';

/// Provides a singleton [ProductRepository] instance.
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

/// Fetches the full product list from the API.
///
/// Exposes an [AsyncValue<List<Product>>] to the UI which handles
/// loading, error, and data states declaratively.
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.read(productRepositoryProvider);
  return repository.fetchProducts();
});
