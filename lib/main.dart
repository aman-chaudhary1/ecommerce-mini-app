import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/cart_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/product_list_screen.dart';
import 'utils/app_constants.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(
    // ProviderScope is required at the root for Riverpod to work
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      // Follows the system theme preference
      themeMode: ThemeMode.system,
      home: const MainShell(),
    );
  }
}

/// Root shell widget that hosts the Bottom Navigation Bar and the two main tabs.
class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _currentIndex = 0;

  // Lazily-built screens for efficient navigation (keeps screens alive)
  static const List<Widget> _screens = [
    ProductListScreen(),
    CartScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // Watch cart item count for badge
    final cartItemCount = ref.watch(
      cartProvider.select((state) => state.itemCount),
    );

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          // ── Products Tab ─────────────────────────────────────
          const BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: AppConstants.productsTabLabel,
          ),

          // ── Cart Tab (with badge) ─────────────────────────────
          BottomNavigationBarItem(
            icon: _buildCartIcon(cartItemCount, isActive: false),
            activeIcon: _buildCartIcon(cartItemCount, isActive: true),
            label: AppConstants.cartTabLabel,
          ),
        ],
      ),
    );
  }

  /// Builds the cart icon with an item-count badge when the cart is non-empty.
  Widget _buildCartIcon(int count, {required bool isActive}) {
    final colorScheme = Theme.of(context).colorScheme;
    final icon = Icon(
      isActive ? Icons.shopping_cart : Icons.shopping_cart_outlined,
    );

    if (count == 0) return icon;

    return badges.Badge(
      badgeContent: Text(
        count > 99 ? '99+' : '$count',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
      badgeStyle: badges.BadgeStyle(
        badgeColor: colorScheme.secondary,
        padding: const EdgeInsets.all(4),
      ),
      child: icon,
    );
  }
}
