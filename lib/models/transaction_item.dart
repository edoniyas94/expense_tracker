import 'package:cloud_firestore/cloud_firestore.dart';

import 'category.dart';

class TransactionItem {
  final String id; // Firestore document id
  final String title;
  final Category category;
  final double amount; // negative = expense, positive = income
  final DateTime date;

  const TransactionItem({
    this.id = '',
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
  });

  // object -> data for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category.name,
      'amount': amount,
      'date': Timestamp.fromDate(date),
    };
  }

  // data from Firestore -> object
  factory TransactionItem.fromMap(String id, Map<String, dynamic> map) {
    return TransactionItem(
      id: id,
      title: map['title'] as String,
      category: allCategories.firstWhere(
        (c) => c.name == map['category'],
        orElse: () => food,
      ),
      amount: (map['amount'] as num).toDouble(),
      date: (map['date'] as Timestamp).toDate(),
    );
  }
}
