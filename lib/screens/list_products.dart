import 'package:flutter/material.dart';

class ListProducts extends StatelessWidget {
  const ListProducts({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      "name": "Refrigeradora 300L",
      "price": 650.00,
      "category": "Refrigeración"
    },
    {
      "name": "Lavadora 15kg",
      "price": 480.00,
      "category": "Lavado"
    },
    {
      "name": "Cocina a gas 4 hornillas",
      "price": 320.00,
      "category": "Cocinas"
    },
    {
      "name": "Televisor 55\" Smart",
      "price": 799.00,
      "category": "Televisores"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (_, index) {
        final item = products[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.devices_other),
            title: Text(item['name']),
            subtitle: Text(item['category']),
            trailing: Text('\$${item['price']}'),
          ),
        );
      },
    );
  }
}