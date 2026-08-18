import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class TransactionItem {
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final IconData icon;
  final DateTime date;

  const TransactionItem({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.icon,
    required this.date,
  });
}
