import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // SAFELY get arguments with null check
    final args = ModalRoute.of(context)?.settings.arguments;
    
    // Handle case when no arguments are passed
    if (args == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
          backgroundColor: Colors.purple,
        ),
        body: const Center(
          child: Text('No product data found'),
        ),
      );
    }

    // Safely cast to Map
    final Map<String, dynamic> productData;
    if (args is Map<String, dynamic>) {
      productData = args;
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
          backgroundColor: Colors.purple,
        ),
        body: const Center(
          child: Text('Invalid product data'),
        ),
      );
    }

    // Safely extract values with defaults
    final String name = productData['name']?.toString() ?? 'Unknown Product';
    final int price = productData['price'] as int? ?? 0;
    final String description = productData['description']?.toString() ?? 'No description available';
    final IconData icon = productData['image'] as IconData? ?? Icons.shopping_bag;

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 100,
                  color: Colors.purple,
                ),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Price: UGX $price',
              style: const TextStyle(fontSize: 22, color: Colors.green),
            ),
            const SizedBox(height: 20),
            const Text(
              'Description:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Go Back'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}