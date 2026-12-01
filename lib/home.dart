import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled44/checckout.dart';
import 'package:untitled44/item.dart';

import 'cart.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Item> items = [
    Item(name: "iphone 12 pro", price: 350),
    Item(name: "iphone 12 pro max", price: 450),
    Item(name: "iphone 13 pro", price: 550),
    Item(name: "iphone 13 pro max", price: 700),
    Item(name: "iphone 15 pro", price: 850),
    Item(name: "iphone 15 pro max", price: 900),
    Item(name: "iphone 16 pro", price: 1000),
    Item(name: "iphone 16 pro max", price: 1050),
    Item(name: "iphone 17 pro", price: 1100),
    Item(name: "iphone 17 pro max", price: 1200),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("home Page"),
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => Checkout()));
                },
                icon: Icon(Icons.add_shopping_cart_outlined),
              ),
              Consumer<Cart>(
                builder: (context, cart, child) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      "${cart.count}",
                      style: TextStyle(fontSize: 20),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      body: Container(
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, i) {
            return Consumer<Cart>(
              builder: (context, cart, child) {
                return Card(
                  child: ListTile(
                    title: Text("${items[i].name}"),
                    subtitle: Text("${items[i].price}"),
                    trailing: IconButton(
                      onPressed: () {
                        cart.add(items[i]);
                      },
                      icon: Icon(Icons.add),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
