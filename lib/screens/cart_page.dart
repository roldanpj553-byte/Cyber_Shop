
import 'package:flutter/material.dart';
import '../models/cart_item.dart';

class CartPage extends StatefulWidget {
  const CartPage({
    super.key,
    required this.cartItems,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  final List<CartItem> cartItems;
  final Function(CartItem) onIncrease;
  final Function(CartItem) onDecrease;
  final Function(CartItem) onRemove;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  void refresh(VoidCallback action) {
    action();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shopping Cart'),
        centerTitle: true,
      ),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text('Your cart is empty!'),
            )
          : ListView.builder(
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: Image.asset(
                      item.product.imagePath,
                      width: 65,
                      height: 65,
                      fit: BoxFit.cover,
                      semanticLabel: item.product.name,
                    ),
                    title: Text(item.product.name),
                    subtitle: Row(
                      children: [
                        IconButton(
                          onPressed: () => refresh(
                            () => widget.onDecrease(item),
                          ),
                          icon: const Icon(Icons.remove),
                        ),
                        Text('${item.quantity}'),
                        IconButton(
                          onPressed: () => refresh(
                            () => widget.onIncrease(item),
                          ),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () => refresh(
                        () => widget.onRemove(item),
                      ),
                      icon: const Icon(
                        Icons.delete,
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
