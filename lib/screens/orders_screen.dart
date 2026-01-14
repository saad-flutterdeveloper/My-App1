import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  final List<Map<String, String>> dummyOrders = const [
    {
      'id': '#001',
      'item': 'Pepperoni Pizza',
      'price': 'Rs. 799',
      'date': '2025-08-05',
      'status': 'Delivered',
    },
    {
      'id': '#002',
      'item': 'Zinger Burger',
      'price': 'Rs. 649',
      'date': '2025-08-04',
      'status': 'In Progress',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: dummyOrders.length,
        itemBuilder: (context, index) {
          final order = dummyOrders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.amber,
                child: Text(order['id']!.substring(1)),
              ),
              title: Text(order['item']!),
              subtitle: Text('Date: ${order['date']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(order['price']!),
                  Text(
                    order['status']!,
                    style: TextStyle(
                      color: order['status'] == 'Delivered'
                          ? Colors.green
                          : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
