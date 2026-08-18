import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../models/transaction_item.dart';
import '../../theme/app_colors.dart';
import '../../widgets/transaction_tile.dart';
import '../home/widgets/balance_card.dart';

class WalletPage extends StatefulWidget {
  const WalletPage({super.key});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  String _filter = 'All';
  static const List<String> _filters = ['All', 'Income', 'Spending'];

  @override
  Widget build(BuildContext context) {
    final transactions = MockData.transactions.where((t) {
      if (_filter == 'All') return true;
      if (_filter == 'Income') return t.type == TransactionType.income;
      return t.type == TransactionType.expense;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Wallet')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            BalanceCard(
              balance: 1280.87,
              income: 3420.00,
              spending: 2139.13,
              growthPercent: 12.4,
              onPay: () {},
              onTopUp: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Top Up — coming soon')),
              ),
              onMore: () {},
            ),
            const SizedBox(height: 24),
            Row(
              children: _filters.map((f) {
                final selected = f == _filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: selected,
                    onSelected: (_) => setState(() => _filter = f),
                    selectedColor: AppColors.primary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(color: AppColors.border),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            if (transactions.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Center(
                  child: Text('No transactions here yet', style: TextStyle(color: AppColors.textSecondary)),
                ),
              )
            else
              ...transactions.map((t) => TransactionTile(transaction: t)),
          ],
        ),
      ),
    );
  }
}
