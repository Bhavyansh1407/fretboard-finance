import 'package:flutter/material.dart';

enum Category { food, transport, bills, shopping, health, entertainment, other }

enum TransactionType { expense, income }

const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.transport: Icons.directions_car,
  Category.bills: Icons.receipt_long,
  Category.shopping: Icons.shopping_bag,
  Category.health: Icons.favorite,
  Category.entertainment: Icons.movie,
  Category.other: Icons.category,
};

const categoryColors = {
  Category.food: Color(0xFFFF6B6B),
  Category.transport: Color(0xFF4ECDC4),
  Category.bills: Color(0xFFFFE66D),
  Category.shopping: Color(0xFFA855F7),
  Category.health: Color(0xFF06D6A0),
  Category.entertainment: Color(0xFFFF9F1C),
  Category.other: Color(0xFF8E9EAB),
};

const incomeIcons = {
  'Salary': Icons.work,
  'Freelance': Icons.laptop,
  'Business': Icons.store,
  'Investment': Icons.trending_up,
  'Gift': Icons.card_giftcard,
  'Other': Icons.attach_money,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;
  final TransactionType type;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.type = TransactionType.expense,
  });

  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class Income {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String source;

  Income({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.source,
  });

  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }
}
