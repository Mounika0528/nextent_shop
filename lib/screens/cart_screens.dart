
import 'package:flutter/material.dart';

import 'main.dart';

class CartScreen extends StatefulWidget {
  final Map<Product, int> cart;
  final VoidCallback onCartChanged;

  const CartScreen({
    super.key,
    required this.cart,
    required this.onCartChanged,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get total {
    return widget.cart.entries.fold(
      0,
      (sum, item) => sum + item.key.price * item.value,
    );
  }

  void updateQuantity(Product product, int change) {
    setState(() {
      final quantity = (widget.cart[product] ?? 0) + change;

      if (quantity <= 0) {
        widget.cart.remove(product);
      } else {
        widget.cart[product] = quantity;
      }
    });

    widget.onCartChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shopping Cart'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: widget.cart.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty!',
                style: TextStyle(fontSize: 20),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: widget.cart.entries.map((item) {
                      final product = item.key;
                      final quantity = item.value;

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          leading: Icon(
                            product.icon,
                            color: product.color,
                            size: 35,
                          ),
                          title: Text(product.name),
                          subtitle: Text(
                            '₹${product.price.toStringAsFixed(0)}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () =>
                                    updateQuantity(product, -1),
                                icon: const Icon(Icons.remove),
                              ),
                              Text('$quantity'),
                              IconButton(
                                onPressed: () =>
                                    updateQuantity(product, 1),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        'Total: ₹${total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text('Proceed to Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
