import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';
import '../../../utils/formatters.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final double income;
  final double spending;
  final double growthPercent;
  final VoidCallback onPay;
  final VoidCallback onTopUp;
  final VoidCallback onMore;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.income,
    required this.spending,
    required this.growthPercent,
    required this.onPay,
    required this.onTopUp,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.darkGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: AppColors.secondary.withOpacity(0.35), blurRadius: 24, offset: const Offset(0, 14)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 13)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.14), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.trending_up_rounded, size: 14, color: Color(0xFF7CF29A)),
                    const SizedBox(width: 3),
                    Text(
                      '+${growthPercent.toStringAsFixed(1)}%',
                      style: const TextStyle(color: Color(0xFF7CF29A), fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            Formatters.money(balance),
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800),
          ),
          const Text('USD', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _ActionButton(icon: Icons.send_rounded, label: 'Pay', onTap: onPay)),
              const SizedBox(width: 10),
              Expanded(child: _ActionButton(icon: Icons.add_rounded, label: 'Top Up', onTap: onTopUp)),
              const SizedBox(width: 10),
              Expanded(child: _ActionButton(icon: Icons.more_horiz_rounded, label: 'More', onTap: onMore)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  icon: Icons.arrow_downward_rounded,
                  iconColor: const Color(0xFF7CF29A),
                  label: 'Income',
                  value: Formatters.money(income),
                ),
              ),
              Container(width: 1, height: 32, color: Colors.white.withOpacity(0.14)),
              Expanded(
                child: _StatTile(
                  icon: Icons.arrow_upward_rounded,
                  iconColor: const Color(0xFFFF9A9A),
                  label: 'Spending',
                  value: Formatters.money(spending),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatTile({required this.icon, required this.iconColor, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(color: iconColor.withOpacity(0.18), shape: BoxShape.circle),
          child: Icon(icon, color: iconColor, size: 16),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.w700)),
          ],
        ),
      ],
    );
  }
}
