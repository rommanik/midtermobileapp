import 'package:flutter/material.dart';

void main() {
  runApp(const FoodMenuApp());
}

class FoodMenuApp extends StatelessWidget {
  const FoodMenuApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FoodMenuScreen(),
    );
  }
}

class FoodMenuScreen extends StatelessWidget {
  const FoodMenuScreen({Key? key}) : super(key: key);

  // Sample data containing 8 food items
  final List<Map<String, dynamic>> foodItems = const [
    {"name": "Burger", "price": "\$4.50", "icon": Icons.lunch_dining},
    {"name": "Pizza", "price": "\$8.00", "icon": Icons.local_pizza},
    {"name": "Donut", "price": "\$2.50", "icon": Icons.donut_large},
    {"name": "Cake", "price": "\$5.00", "icon": Icons.cake},
    {"name": "Ice Cream", "price": "\$3.00", "icon": Icons.icecream},
    {"name": "Ramen", "price": "\$7.50", "icon": Icons.ramen_dining},
    {"name": "Hotdog", "price": "\$3.50", "icon": Icons.fastfood},
    {"name": "Croissant", "price": "\$2.80", "icon": Icons.bakery_dining},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Menu'),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        itemCount: foodItems.length,
        itemBuilder: (context, index) {
          final item = foodItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: ListTile(
              leading: Icon(
                  item["icon"],
                  size: 40,
                  color: Colors.orange
              ),
              title: Text(
                item["name"],
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Price: ${item["price"]}',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: Colors.red),
                onPressed: () {},
              ),
            ),
          );
        },
      ),
    );
  }
}