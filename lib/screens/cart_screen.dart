import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../components/cart_item_tile.dart';
import '../providers/cart_provider.dart';
import '../utils/app_constants.dart';

/// Shopping cart screen showing all cart items, quantity controls, total price,
/// and a checkout button.
class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          if (cartState.itemList.isNotEmpty)
            TextButton.icon(
              onPressed: () => _showClearCartDialog(context, cartNotifier),
              icon: Icon(Icons.delete_sweep_outlined,
                  color: Colors.white.withValues(alpha: 0.9), size: 20),
              label: Text(
                'Clear',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
              ),
            ),
        ],
      ),
      body: cartState.itemList.isEmpty
          // ── Empty State ──────────────────────────────────────────────
          ? _buildEmptyCart(context)
          // ── Cart Items List ──────────────────────────────────────────
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.paddingS),
                    itemCount: cartState.itemList.length,
                    itemBuilder: (context, index) {
                      final item = cartState.itemList[index];
                      return CartItemTile(
                        cartItem: item,
                        onIncrease: () =>
                            cartNotifier.increaseQuantity(item.product.id),
                        onDecrease: () =>
                            cartNotifier.decreaseQuantity(item.product.id),
                        onRemove: () =>
                            cartNotifier.removeFromCart(item.product.id),
                      );
                    },
                  ),
                ),

                // ── Order Summary + Checkout ───────────────────────────
                _buildCheckoutBar(
                  context,
                  cartState.totalPrice,
                  cartState.itemCount,
                  cartNotifier,
                ),
              ],
            ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: colorScheme.primary.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Your Cart is Empty',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppConstants.emptyCartMessage,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.55),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutBar(
    BuildContext context,
    double totalPrice,
    int itemCount,
    CartNotifier cartNotifier,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingM),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Order summary rows
            _SummaryRow(
              label: 'Items ($itemCount)',
              value: '\$${totalPrice.toStringAsFixed(2)}',
              textTheme: textTheme,
              colorScheme: colorScheme,
            ),
            const SizedBox(height: 4),
            _SummaryRow(
              label: 'Shipping',
              value: 'FREE',
              textTheme: textTheme,
              colorScheme: colorScheme,
              valueColor: Colors.green.shade600,
            ),
            const Divider(height: 20),
            _SummaryRow(
              label: 'Total',
              value: '\$${totalPrice.toStringAsFixed(2)}',
              textTheme: textTheme,
              colorScheme: colorScheme,
              isTotal: true,
            ),
            const SizedBox(height: 16),

            // Checkout button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _showCheckoutDialog(context, cartNotifier),
                icon: const Icon(Icons.lock_outlined, size: 18),
                label: Text(
                  '${AppConstants.checkout} • \$${totalPrice.toStringAsFixed(2)}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCheckoutDialog(BuildContext context, CartNotifier cartNotifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(AppConstants.orderSuccessTitle,
            textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Colors.green, size: 64),
            const SizedBox(height: 12),
            Text(
              AppConstants.orderSuccessMessage,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);        // Close dialog
              cartNotifier.clearCart(); // Clear cart after order
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showClearCartDialog(BuildContext context, CartNotifier cartNotifier) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear Cart?'),
        content: const Text('Are you sure you want to remove all items from your cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              cartNotifier.clearCart();
            },
            child: const Text('Clear'),
          ),
        ],
      ),
    );
  }
}

/// A single row in the order summary section.
class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final TextTheme textTheme;
  final ColorScheme colorScheme;
  final bool isTotal;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.textTheme,
    required this.colorScheme,
    this.isTotal = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final labelStyle = isTotal
        ? textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)
        : textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.65));

    final valueStyle = isTotal
        ? textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800, color: colorScheme.primary)
        : textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor ?? colorScheme.onSurface);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: labelStyle),
        Text(value, style: valueStyle),
      ],
    );
  }
}
