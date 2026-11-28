
import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  final VoidCallback? onWishlist;
  final bool isWishlisted;

  const ProductTile({
    super.key,
    required this.product,
    this.onTap,
    this.onAddToCart,
    this.onWishlist,
    this.isWishlisted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        minVerticalPadding: 12,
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
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: isWishlisted
                  ? 'Remove from wishlist'
                  : 'Add to wishlist',
              onPressed: onWishlist,
              icon: Icon(
                isWishlisted
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isWishlisted ? Colors.red : null,
              ),
            ),
            IconButton(
              tooltip: 'Add ${product.name} to cart',
              onPressed: onAddToCart,
              icon: const Icon(Icons.add_shopping_cart),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
