import 'package:flutter/material.dart';
import 'package:flutter_shop/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final cartItems = cartProvider.items;

    return Scaffold(
      body: cartItems.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];
                        
                        return ListTile(
                          leading: SizedBox(
                            height: 30,
                            width: 30,
                            child: Image.network(item.product.imageUrl),
                          ),
                          title: Text(item.product.name),
                          subtitle: Text(  'Quantity: ${item.quantity} - Total: \$${item.totalPrice.toStringAsFixed(2)}',
                            ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () {
                                  cartProvider.decreaseQuantity(item.product);
                                }, 
                                icon: Icon(Icons.remove)
                              ),
                              IconButton(
                                onPressed: () {
                                  cartProvider.increaseQuantity(item.product);
                                }, 
                                icon: Icon(Icons.add)
                              ),
                              IconButton(
                                onPressed: () {
                                  cartProvider.removeFromCart(item.product);
                                }, 
                                icon: Icon(Icons.delete)
                              ),

                            ],
                          ),

                        );
                      } ) 
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Checkout logic here
                          },
                          child: Text('Checkout - \$${cartProvider.totalPrice.toStringAsFixed(2)}'),
                        ),
                      ),
                    )
                ],
              ),
            
    );
  }
}
