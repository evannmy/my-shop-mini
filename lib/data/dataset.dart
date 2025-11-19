import 'package:flutter/material.dart';
import '../models/product.dart';

final Map<String, List<Product>> dummyData = {
  'Makanan': [
    Product(name: 'Donat Glaze', price: 'Rp 15.000', icon: Icons.donut_large),
    Product(name: 'Croissant', price: 'Rp 25.000', icon: Icons.bakery_dining),
    Product(name: 'Burger', price: 'Rp 45.000', icon: Icons.lunch_dining),
    Product(name: 'Pizza Slice', price: 'Rp 30.000', icon: Icons.local_pizza),
  ],
  'Minuman': [
    Product(name: 'Matcha Latte', price: 'Rp 28.000', icon: Icons.local_cafe),
    Product(name: 'Boba Tea', price: 'Rp 22.000', icon: Icons.bubble_chart),
    Product(name: 'Fresh Juice', price: 'Rp 18.000', icon: Icons.local_drink),
  ],
  'Elektronik': [
    Product(name: 'Headphone', price: 'Rp 500.000', icon: Icons.headphones),
    Product(name: 'Smart Watch', price: 'Rp 1.200.000', icon: Icons.watch),
    Product(name: 'Mouse', price: 'Rp 150.000', icon: Icons.mouse),
    Product(name: 'Keyboard', price: 'Rp 350.000', icon: Icons.keyboard),
  ],
};