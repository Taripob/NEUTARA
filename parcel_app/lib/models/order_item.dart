import 'package:flutter/material.dart';

enum OrderStatus { pending, inTransit, outForDelivery, delivered, cancelled }

extension OrderStatusX on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.inTransit:
        return 'In Transit';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return const Color(0xFFF59E0B);
      case OrderStatus.inTransit:
        return const Color(0xFF3B82F6);
      case OrderStatus.outForDelivery:
        return const Color(0xFF8B5CF6);
      case OrderStatus.delivered:
        return const Color(0xFF16A34A);
      case OrderStatus.cancelled:
        return const Color(0xFFEF4444);
    }
  }
}

class OrderItem {
  final String id;
  final String title;
  final String address;
  final DateTime date;
  final OrderStatus status;
  final IconData icon;

  const OrderItem({
    required this.id,
    required this.title,
    required this.address,
    required this.date,
    required this.status,
    required this.icon,
  });
}
