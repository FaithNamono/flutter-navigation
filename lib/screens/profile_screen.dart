import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.purple,
            child: Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Faith Namono',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text('faithnamono@gmail.com'),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              // Simple pop to demonstrate
              Navigator.pop(context);
            },
            child: const Text('Back'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
            ),
          ),
        ],
      ),
    );
  }
}