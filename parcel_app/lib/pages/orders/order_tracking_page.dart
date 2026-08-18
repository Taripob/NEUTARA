import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class OrderTrackingPage extends StatelessWidget {
  final String orderId;
  final String title;
  final String address;

  const OrderTrackingPage({
    super.key,
    required this.orderId,
    required this.title,
    required this.address,
  });

  static const List<String> _steps = [
    'Order Placed',
    'Picked Up',
    'In Transit',
    'Out for Delivery',
    'Delivered',
  ];

  @override
  Widget build(BuildContext context) {
    const currentStep = 1;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(orderId)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Icon(Icons.map_rounded, color: Colors.white, size: 56),
              ),
            ),
            const SizedBox(height: 20),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 6),
            Text(address, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 6)),
                ],
              ),
              child: Column(
                children: List.generate(_steps.length, (index) {
                  final isDone = index <= currentStep;
                  final isLast = index == _steps.length - 1;
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                color: isDone ? AppColors.primary : Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: isDone ? AppColors.primary : AppColors.border, width: 2),
                              ),
                              child: isDone ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
                            ),
                            if (!isLast)
                              Expanded(
                                child: Container(width: 2, color: isDone ? AppColors.primary : AppColors.border),
                              ),
                          ],
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: Text(
                              _steps[index],
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isDone ? FontWeight.w700 : FontWeight.w500,
                                color: isDone ? AppColors.textPrimary : AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 6)),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(radius: 24, backgroundColor: AppColors.peach, child: Icon(Icons.person_rounded, color: AppColors.primary)),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Somchai P.', style: TextStyle(fontWeight: FontWeight.w700)),
                        Text('Your courier', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  _RoundIconButton(icon: Icons.call_rounded, onTap: () {}),
                  const SizedBox(width: 8),
                  _RoundIconButton(icon: Icons.chat_bubble_rounded, onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _RoundIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(color: AppColors.peach, shape: BoxShape.circle),
        child: Icon(icon, color: AppColors.primary, size: 18),
      ),
    );
  }
}
