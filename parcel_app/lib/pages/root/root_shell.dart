import 'package:flutter/material.dart';

import '../../widgets/app_bottom_nav.dart';
import '../account/account_page.dart';
import '../home/home_page.dart';
import '../orders/orders_page.dart';
import '../wallet/wallet_page.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  final List<Widget> _pages = const [
    HomePage(),
    OrdersPage(),
    WalletPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
      ),
    );
  }
}
