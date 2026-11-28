
import 'package:flutter/material.dart';
import '../models/product.dart';

class WishlistPage extends StatelessWidget {
  const WishlistPage({
    super.key,
    required this.wishlistItems,
    required this.onRemove,
    required this.onProductTap,
  });

  final List<Product> wishlistItems;
  final Function(Product) onRemove;
  final Function(Product) onProductTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wishlist'),
        centerTitle: true,
      ),
      body: wishlistItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('Your wishlist is empty!'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: wishlistItems.length,
              itemBuilder: (context, index) {
                final product = wishlistItems[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        product.imagePath,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(product.name),
                    subtitle: Text(
                      '₱${product.price.toStringAsFixed(2)}',
                    ),
                    onTap: () => onProductTap(product),
                    trailing: IconButton(
                      tooltip: 'Remove from wishlist',
                      onPressed: () => onRemove(product),
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
