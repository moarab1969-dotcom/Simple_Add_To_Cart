import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key});

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Checkout"),
        actions: [
          Consumer<Cart>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: Text(
                  "${cart.totalprice}",
                  style: TextStyle(fontSize: 20),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<Cart>(
        builder: (context, cart, child) {
          return Container(
            child: ListView.builder(
              itemCount: cart.basketitem.length,
              itemBuilder: (context, i) {
                return Card(
                  child: ListTile(
                    title: Text("${cart.basketitem[i].name}"),
                    subtitle: Text("${cart.basketitem[i].price}"),
                    trailing: IconButton(
                      onPressed: () {
                        cart.remove(cart.basketitem[i]);
                      },
                      icon: Icon(Icons.remove),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
