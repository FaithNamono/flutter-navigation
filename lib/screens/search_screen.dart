import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {'name': 'Fresh Matooke', 'price': 15000, 'description': 'Fresh green bananas from the farm'},
    {'name': 'Ugali Flour', 'price': 5000, 'description': 'Fine maize flour for ugali'},
    {'name': 'Beef (1kg)', 'price': 25000, 'description': 'Fresh beef, 1 kilogram'},
    {'name': 'Fresh Milk', 'price': 4000, 'description': 'Fresh pasteurized milk'},
    {'name': 'Rice (5kg)', 'price': 35000, 'description': 'Long grain rice'},
    {'name': 'Cooking Oil', 'price': 12000, 'description': '2 liters vegetable oil'},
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
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.purple,
                child: Text('${index + 1}'),
              ),
              title: Text(
                products[index]['name'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('UGX ${products[index]['price']}'),
              trailing: const Icon(Icons.arrow_forward, color: Colors.purple),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.detail,
                  arguments: products[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}