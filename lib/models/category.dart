import 'package:flutter/material.dart';

import '../core/constants.dart';

class Category {
  final String name;
  final IconData icon;
  final List<Color> colors;

  const Category({
    required this.name,
    required this.icon,
    required this.colors,
  });
}

const food = Category(
  name: 'Food & Drinks',
  icon: Icons.restaurant,
  colors: [Color(0xFFF5A623), Color(0xFFFF7A59)],
);

const transport = Category(
  name: 'Transport',
  icon: Icons.directions_car,
  colors: [AppColors.purple, AppColors.violet],
);

const salary = Category(
  name: 'Income',
  icon: Icons.payments_outlined,
  colors: [Color(0xFF12B981), Color(0xFF34D399)],
);

const shopping = Category(
  name: 'Shopping',
  icon: Icons.shopping_bag_outlined,
  colors: [Color(0xFFF43F5E), Color(0xFFF25FA8)],
);

const bills = Category(
  name: 'Bills',
  icon: Icons.receipt_long,
  colors: [Color(0xFF2E90FA), Color(0xFF6AB7FF)],
);

const entertainment = Category(
  name: 'Entertainment',
  icon: Icons.movie_outlined,
  colors: [Color(0xFF14B8A6), Color(0xFF5EEAD4)],
);

const expenseCategories = [food, transport, shopping, bills, entertainment];
const allCategories = [food, transport, shopping, bills, entertainment, salary];
