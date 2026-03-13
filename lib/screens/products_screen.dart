import 'package:flutter/material.dart';
import 'home_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {'name': 'Fresh Matooke', 'price': 15000, 'description': 'Fresh green bananas'},
    {'name': 'Ugali Flour', 'price': 5000, 'description': 'Fine maize flour'},
    {'name': 'Beef (1kg)', 'price': 25000, 'description': 'Fresh beef'},
    {'name': 'Fresh Milk', 'price': 4000, 'description': 'Fresh milk'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.purple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple,
                child: Text('${index + 1}'),
              ),
              title: Text(products[index]['name'] as String),
              subtitle: Text('UGX ${products[index]['price']}'),
              trailing: const Icon(Icons.arrow_forward, color: Colors.purple),
              onTap: () {
                // Navigate with direct constructor
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      name: products[index]['name'] as String,
                      price: products[index]['price'] as int,
                      description: products[index]['description'] as String,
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