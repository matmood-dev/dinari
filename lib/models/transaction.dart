import 'package:flutter/material.dart';

enum TransactionType { income, expense }

enum TransactionCategory {
  salary,
  freelance,
  investment,
  food,
  transport,
  shopping,
  bills,
  entertainment,
  health,
  education,
  other,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get name {
    switch (this) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.freelance:
        return 'Freelance';
      case TransactionCategory.investment:
        return 'Investment';
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.transport:
        return 'Transport';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.bills:
        return 'Bills';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.health:
        return 'Health';
      case TransactionCategory.education:
        return 'Education';
      case TransactionCategory.other:
        return 'Other';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.salary:
        return Icons.work;
      case TransactionCategory.freelance:
        return Icons.laptop;
      case TransactionCategory.investment:
        return Icons.trending_up;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.transport:
        return Icons.directions_car;
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.bills:
        return Icons.receipt;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.health:
        return Icons.favorite;
      case TransactionCategory.education:
        return Icons.school;
      case TransactionCategory.other:
        return Icons.more_horiz;
    }
  }

  Color get color {
    switch (this) {
      case TransactionCategory.salary:
        return const Color(0xFF4CAF50);
      case TransactionCategory.freelance:
        return const Color(0xFF2196F3);
      case TransactionCategory.investment:
        return const Color(0xFF9C27B0);
      case TransactionCategory.food:
        return const Color(0xFFFF9800);
      case TransactionCategory.transport:
        return const Color(0xFF00BCD4);
      case TransactionCategory.shopping:
        return const Color(0xFFE91E63);
      case TransactionCategory.bills:
        return const Color(0xFFF44336);
      case TransactionCategory.entertainment:
        return const Color(0xFFFF5722);
      case TransactionCategory.health:
        return const Color(0xFF8BC34A);
      case TransactionCategory.education:
        return const Color(0xFF3F51B5);
      case TransactionCategory.other:
        return const Color(0xFF607D8B);
    }
  }

  static TransactionCategory fromString(String value) {
    return TransactionCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionCategory.other,
    );
  }
}

class Transaction {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? note;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.note,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] == 'income' ? TransactionType.income : TransactionType.expense,
      category: TransactionCategoryExtension.fromString(json['category'] as String),
      date: DateTime.parse(json['date'] as String),
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'type': type == TransactionType.income ? 'income' : 'expense',
      'category': category.name,
      'date': date.toIso8601String(),
      'note': note,
    };
  }
}
