
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../widgets/product_tile.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';
import 'cart_page.dart';
import 'account_page.dart';
import 'wishlist_page.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.onToggleTheme,
  });

  final List<Product> items;
  final VoidCallback onToggleTheme;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final List<CartItem> _cartItems = [];
  final List<Product> _wishlistItems = [];

  int _selectedIndex = 0;

  void _addToCart(Product product) {
    setState(() {
      final index = _cartItems.indexWhere(
        (item) => item.product.id == product.id,
      );

      if (index != -1) {
        _cartItems[index].quantity++;
      } else {
        _cartItems.add(CartItem(product: product));
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} added to cart!'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _increaseQuantity(CartItem item) {
    setState(() {
      item.quantity++;
    });
  }

  void _decreaseQuantity(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        _cartItems.remove(item);
      }
    });
  }

  void _removeFromCart(CartItem item) {
    setState(() {
      _cartItems.remove(item);
    });
  }

  void _toggleWishlist(Product product) {
    setState(() {
      final exists = _wishlistItems.any(
        (item) => item.id == product.id,
      );

      if (exists) {
        _wishlistItems.removeWhere(
          (item) => item.id == product.id,
        );
      } else {
        _wishlistItems.add(product);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _wishlistItems.any((item) => item.id == product.id)
              ? '${product.name} added to wishlist!'
              : '${product.name} removed from wishlist!',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  int get _cartCount {
    return _cartItems.fold(
      0,
      (total, item) => total + item.quantity,
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          cartItems: _cartItems,
          onIncrease: _increaseQuantity,
          onDecrease: _decreaseQuantity,
          onRemove: _removeFromCart,
        ),
      ),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  void _openProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: product,
        ),
      ),
    );
  }

  Widget _buildHome() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        if (width < 600) {
          return ListView.builder(
            itemCount: widget.items.length,
            itemBuilder: (context, index) {
              final product = widget.items[index];

              final isWishlisted = _wishlistItems.any(
                (item) => item.id == product.id,
              );

              return ProductTile(
                product: product,
                onTap: () => _openProductDetails(product),
                onAddToCart: () => _addToCart(product),
                onWishlist: () => _toggleWishlist(product),
                isWishlisted: isWishlisted,
              );
            },
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: width < 840 ? 2 : 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: widget.items.length,
          itemBuilder: (context, index) {
            final product = widget.items[index];

            final isWishlisted = _wishlistItems.any(
              (item) => item.id == product.id,
            );

            return ProductCard(
              product: product,
              onTap: () => _openProductDetails(product),
              onAddToCart: () => _addToCart(product),
              onWishlist: () => _toggleWishlist(product),
              isWishlisted: isWishlisted,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
              title: const Text('Cyber Shop'),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: widget.onToggleTheme,
                  tooltip: 'Toggle light and dark theme',
                  icon: const Icon(Icons.brightness_6),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Badge(
                    isLabelVisible: _cartCount > 0,
                    label: Text('$_cartCount'),
                    child: IconButton(
                      onPressed: _openCart,
                      tooltip: 'Open shopping cart',
                      icon: const Icon(Icons.shopping_cart),
                    ),
                  ),
                ),
              ],
            )
          : null,

      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildHome(),
          WishlistPage(
            wishlistItems: _wishlistItems,
            onRemove: _toggleWishlist,
            onProductTap: _openProductDetails,
          ),
          const AccountPage(),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
