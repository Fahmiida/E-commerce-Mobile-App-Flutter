import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: cart.items.isEmpty
          ? const Center(child: Text("Cart is empty"))
          : ListView.builder(
        itemCount: cart.items.length,
        itemBuilder: (ctx, i) {
          final item = cart.items.values.toList()[i];
          return ListTile(
            title: Text(item.title),
            subtitle: Text("Qty: ${item.quantity}"),
            trailing: Text("\$${(item.price * item.quantity).toStringAsFixed(2)}"),
          );
        },
      ),
    );
  }
}
