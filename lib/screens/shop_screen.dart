// FILE: lib/screens/shop_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {'name': 'Organic Eggs', 'price': '\$4.99', 'category': 'Dairy'},
      {'name': 'Chicken Breast', 'price': '\$8.99', 'category': 'Meat'},
      {'name': 'Fresh Vegetables', 'price': '\$6.99', 'category': 'Produce'},
      {'name': 'Whole Wheat Bread', 'price': '\$3.49', 'category': 'Bakery'},
    ];

    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Shop',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkText,
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    name: product['name']!,
                    price: product['price']!,
                    category: product['category']!,
                  ).animate().fadeIn(duration: 400.ms, delay: (index * 100).ms);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}