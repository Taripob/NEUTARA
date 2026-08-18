import 'package:flutter/material.dart';

import '../models/order_item.dart';
import '../models/service_item.dart';
import '../models/transaction_item.dart';

class MockData {
  MockData._();

  static const List<ServiceItem> services = [
    ServiceItem(label: 'Ride', icon: Icons.two_wheeler_rounded, color: Color(0xFF3B82F6)),
    ServiceItem(label: 'Transit', icon: Icons.directions_bus_filled_rounded, color: Color(0xFF8B5CF6)),
    ServiceItem(label: 'Car', icon: Icons.directions_car_filled_rounded, color: Color(0xFF06B6D4)),
    ServiceItem(label: 'Truck', icon: Icons.local_shipping_rounded, color: Color(0xFFF59E0B)),
    ServiceItem(label: 'Send', icon: Icons.inventory_2_rounded, color: Color(0xFFFF7A3D)),
    ServiceItem(label: 'More', icon: Icons.grid_view_rounded, color: Color(0xFF64748B)),
  ];

  static final List<TransactionItem> transactions = [
    TransactionItem(
      title: 'Top Up',
      subtitle: 'Via Credit Card',
      amount: 500,
      type: TransactionType.income,
      icon: Icons.add_card_rounded,
      date: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    TransactionItem(
      title: 'Send Parcel',
      subtitle: 'To Nonthaburi',
      amount: 89.5,
      type: TransactionType.expense,
      icon: Icons.inventory_2_rounded,
      date: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    TransactionItem(
      title: 'Ride Payment',
      subtitle: 'Trip to Airport',
      amount: 240,
      type: TransactionType.expense,
      icon: Icons.two_wheeler_rounded,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TransactionItem(
      title: 'Referral Bonus',
      subtitle: 'Friend joined Parcel',
      amount: 50,
      type: TransactionType.income,
      icon: Icons.card_giftcard_rounded,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TransactionItem(
      title: 'Truck Booking',
      subtitle: 'Moving service',
      amount: 1200,
      type: TransactionType.expense,
      icon: Icons.local_shipping_rounded,
      date: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  static final List<OrderItem> orders = [
    OrderItem(
      id: 'PCL-10234',
      title: 'Document Envelope',
      address: '123 Sukhumvit Rd → Nonthaburi',
      date: DateTime.now().subtract(const Duration(minutes: 40)),
      status: OrderStatus.outForDelivery,
      icon: Icons.description_rounded,
    ),
    OrderItem(
      id: 'PCL-10229',
      title: 'Electronics Box',
      address: 'Bangkok → Chiang Mai',
      date: DateTime.now().subtract(const Duration(hours: 5)),
      status: OrderStatus.inTransit,
      icon: Icons.devices_other_rounded,
    ),
    OrderItem(
      id: 'PCL-10218',
      title: 'Moving Boxes (x6)',
      address: 'Home → New Apartment',
      date: DateTime.now().subtract(const Duration(days: 1)),
      status: OrderStatus.delivered,
      icon: Icons.inventory_2_rounded,
    ),
    OrderItem(
      id: 'PCL-10201',
      title: 'Gift Package',
      address: 'Bangkok → Phuket',
      date: DateTime.now().subtract(const Duration(days: 2)),
      status: OrderStatus.delivered,
      icon: Icons.card_giftcard_rounded,
    ),
    OrderItem(
      id: 'PCL-10190',
      title: 'Fragile Item',
      address: 'Bangkok → Pattaya',
      date: DateTime.now().subtract(const Duration(days: 4)),
      status: OrderStatus.cancelled,
      icon: Icons.warning_amber_rounded,
    ),
  ];
}
