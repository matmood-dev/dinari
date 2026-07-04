import 'package:flutter/material.dart';

enum TransactionType { income, expense }

enum TransactionCategory {
  salary,
  bonuses,
  freelance,
  businessProfits,
  investmentIncome,
  benefits,
  governmentAssistance,
  otherIncome,
  housing,
  telecom,
  transportation,
  food,
  groceries,
  healthWellness,
  insurance,
  debtPayments,
  personalLifestyle,
  entertainment,
  familyDependents,
  savingsInvestments,
  giftsDonations,
  miscellaneous,
}

extension TransactionCategoryExtension on TransactionCategory {
  String get name {
    switch (this) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.bonuses:
        return 'Bonuses';
      case TransactionCategory.freelance:
        return 'Freelance';
      case TransactionCategory.businessProfits:
        return 'Business Profits';
      case TransactionCategory.investmentIncome:
        return 'Investment Income';
      case TransactionCategory.benefits:
        return 'Benefits';
      case TransactionCategory.governmentAssistance:
        return 'Government Assistance';
      case TransactionCategory.otherIncome:
        return 'Other Income';
      case TransactionCategory.housing:
        return 'Housing';
      case TransactionCategory.telecom:
        return 'Telecom';
      case TransactionCategory.transportation:
        return 'Transportation';
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.groceries:
        return 'Groceries';
      case TransactionCategory.healthWellness:
        return 'Health & Wellness';
      case TransactionCategory.insurance:
        return 'Insurance';
      case TransactionCategory.debtPayments:
        return 'Debt Payments';
      case TransactionCategory.personalLifestyle:
        return 'Personal & Lifestyle';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.familyDependents:
        return 'Family & Dependents';
      case TransactionCategory.savingsInvestments:
        return 'Savings & Investments';
      case TransactionCategory.giftsDonations:
        return 'Gifts & Donations';
      case TransactionCategory.miscellaneous:
        return 'Miscellaneous';
    }
  }

  IconData get icon {
    switch (this) {
      case TransactionCategory.salary:
        return Icons.work;
      case TransactionCategory.bonuses:
        return Icons.card_giftcard;
      case TransactionCategory.freelance:
        return Icons.laptop;
      case TransactionCategory.businessProfits:
        return Icons.store;
      case TransactionCategory.investmentIncome:
        return Icons.trending_up;
      case TransactionCategory.benefits:
        return Icons.health_and_safety;
      case TransactionCategory.governmentAssistance:
        return Icons.account_balance;
      case TransactionCategory.otherIncome:
        return Icons.attach_money;
      case TransactionCategory.housing:
        return Icons.home;
      case TransactionCategory.telecom:
        return Icons.phone;
      case TransactionCategory.transportation:
        return Icons.directions_car;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.groceries:
        return Icons.shopping_cart;
      case TransactionCategory.healthWellness:
        return Icons.favorite;
      case TransactionCategory.insurance:
        return Icons.shield;
      case TransactionCategory.debtPayments:
        return Icons.credit_card;
      case TransactionCategory.personalLifestyle:
        return Icons.person;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.familyDependents:
        return Icons.family_restroom;
      case TransactionCategory.savingsInvestments:
        return Icons.savings;
      case TransactionCategory.giftsDonations:
        return Icons.card_giftcard;
      case TransactionCategory.miscellaneous:
        return Icons.more_horiz;
    }
  }

  Color get color {
    switch (this) {
      case TransactionCategory.salary:
        return const Color(0xFF4CAF50);
      case TransactionCategory.bonuses:
        return const Color(0xFF66BB6A);
      case TransactionCategory.freelance:
        return const Color(0xFF2196F3);
      case TransactionCategory.businessProfits:
        return const Color(0xFF1565C0);
      case TransactionCategory.investmentIncome:
        return const Color(0xFF9C27B0);
      case TransactionCategory.benefits:
        return const Color(0xFF26A69A);
      case TransactionCategory.governmentAssistance:
        return const Color(0xFF5C6BC0);
      case TransactionCategory.otherIncome:
        return const Color(0xFF78909C);
      case TransactionCategory.housing:
        return const Color(0xFF8D6E63);
      case TransactionCategory.telecom:
        return const Color(0xFF00ACC1);
      case TransactionCategory.transportation:
        return const Color(0xFF00BCD4);
      case TransactionCategory.food:
        return const Color(0xFFFF9800);
      case TransactionCategory.groceries:
        return const Color(0xFFFFA726);
      case TransactionCategory.healthWellness:
        return const Color(0xFF66BB6A);
      case TransactionCategory.insurance:
        return const Color(0xFF42A5F5);
      case TransactionCategory.debtPayments:
        return const Color(0xFFEF5350);
      case TransactionCategory.personalLifestyle:
        return const Color(0xFFEC407A);
      case TransactionCategory.entertainment:
        return const Color(0xFFFF7043);
      case TransactionCategory.familyDependents:
        return const Color(0xFFAB47BC);
      case TransactionCategory.savingsInvestments:
        return const Color(0xFF26A69A);
      case TransactionCategory.giftsDonations:
        return const Color(0xFF8D6E63);
      case TransactionCategory.miscellaneous:
        return const Color(0xFF607D8B);
    }
  }

  static TransactionCategory fromString(String value) {
    return TransactionCategory.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionCategory.miscellaneous,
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
