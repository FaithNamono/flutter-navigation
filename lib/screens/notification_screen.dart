import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {
      'title': 'Order Confirmed',
      'message': 'Your order #1234 has been confirmed',
      'time': '5 min ago',
      'icon': Icons.check_circle,
    },
    {
      'title': 'Special Offer',
      'message': '20% off on all products today!',
      'time': '1 hour ago',
      'icon': Icons.local_offer,
    },
    {
      'title': 'New Arrival',
      'message': 'Fresh fruits just arrived',
      'time': '2 hours ago',
      'icon': Icons.fiber_new,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return notifications.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.notifications_off, size: 80, color: Colors.grey),
                SizedBox(height: 20),
                Text(
                  'No notifications',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          )
        : ListView.builder(
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.purple,
                    child: Icon(
                      notifications[index]['icon'] as IconData,
                      color: Colors.white,
                    ),
                  ),
                  title: Text(notifications[index]['title'] as String),
                  subtitle: Text(notifications[index]['message'] as String),
                  trailing: Text(
                    notifications[index]['time'] as String,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              );
            },
          );
  }
}