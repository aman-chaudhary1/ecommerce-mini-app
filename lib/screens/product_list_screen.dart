import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../components/custom_error_widget.dart';
import '../components/loading_widget.dart';
import '../components/product_card.dart';
import '../providers/product_provider.dart';
import '../utils/app_constants.dart';
import 'product_detail_screen.dart';

/// Displays a grid of all products fetched from the FakeStore API.
///
/// Handles loading, error, and success states declaratively via Riverpod.
class ProductListScreen extends ConsumerWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the FutureProvider — automatically rebuilds on state changes
    final productsAsync = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          // Shopping bag icon for visual branding
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(Icons.shopping_bag_outlined, color: Colors.white.withValues(alpha: 0.9)),
          ),
        ],
      ),
      body: productsAsync.when(
        // ── Loading state ─────────────────────────────────────────────
        loading: () => const LoadingWidget(message: 'Fetching products…'),

        // ── Error state ───────────────────────────────────────────────
        error: (error, _) => CustomErrorWidget(
          message: error.toString().replaceFirst('ApiException: ', ''),
          onRetry: () => ref.invalidate(productsProvider),
        ),

        // ── Success state ─────────────────────────────────────────────
        data: (products) => RefreshIndicator(
          onRefresh: () async => ref.invalidate(productsProvider),
          child: GridView.builder(
            padding: const EdgeInsets.all(AppConstants.paddingM),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: AppConstants.paddingM,
              crossAxisSpacing: AppConstants.paddingM,
              childAspectRatio: 0.68, // Tall enough for image + info
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(product: product),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
