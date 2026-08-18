import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../models/service_item.dart';
import '../../theme/app_colors.dart';
import '../../widgets/transaction_tile.dart';
import '../send/send_parcel_page.dart';
import 'widgets/balance_card.dart';
import 'widgets/home_header.dart';
import 'widgets/promo_carousel.dart';
import 'widgets/services_grid.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _handleServiceTap(BuildContext context, ServiceItem service) {
    if (service.label == 'Send') {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SendParcelPage()));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${service.label} — coming soon')),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _NotificationSheet(),
    );
  }

  void _showMoreActions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const _MoreActionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
          children: [
            HomeHeader(
              userName: 'DailyFlutterUI',
              onNotificationTap: () => _showNotifications(context),
              onAvatarTap: () {},
            ),
            const SizedBox(height: 22),
            TextField(
              readOnly: true,
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search — coming soon')),
              ),
              decoration: InputDecoration(
                hintText: 'Find Local Services',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 22),
            PromoCarousel(
              onCta: (promo) => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(promo.cta)),
              ),
            ),
            const SizedBox(height: 22),
            BalanceCard(
              balance: 1280.87,
              income: 3420.00,
              spending: 2139.13,
              growthPercent: 12.4,
              onPay: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SendParcelPage())),
              onTopUp: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Top Up — coming soon')),
              ),
              onMore: () => _showMoreActions(context),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Services', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                TextButton(onPressed: () {}, child: const Text('See all')),
              ],
            ),
            const SizedBox(height: 4),
            ServicesGrid(services: MockData.services, onTap: (service) => _handleServiceTap(context, service)),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Activity', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                TextButton(onPressed: () {}, child: const Text('See all')),
              ],
            ),
            const SizedBox(height: 8),
            ...MockData.transactions.take(3).map((t) => TransactionTile(transaction: t)),
          ],
        ),
      ),
    );
  }
}

class _SheetContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const _SheetContainer({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(4)),
              ),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _NotificationInfo {
  final String title;
  final String message;
  final IconData icon;
  const _NotificationInfo(this.title, this.message, this.icon);
}

class _NotificationSheet extends StatelessWidget {
  const _NotificationSheet();

  static const List<_NotificationInfo> _items = [
    _NotificationInfo('Parcel picked up', 'Your document envelope is on its way.', Icons.local_shipping_rounded),
    _NotificationInfo('Payment received', 'Top up of \$500.00 completed.', Icons.check_circle_rounded),
    _NotificationInfo('Special offer', 'Get 25% off your next truck booking.', Icons.local_offer_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      title: 'Notifications',
      child: Column(
        children: _items
            .map(
              (n) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                      child: Icon(n.icon, color: AppColors.primary, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(n.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                          const SizedBox(height: 2),
                          Text(n.message, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _MoreActionsSheet extends StatelessWidget {
  const _MoreActionsSheet();

  static const List<MapEntry<IconData, String>> _actions = [
    MapEntry(Icons.request_quote_rounded, 'Statement'),
    MapEntry(Icons.savings_rounded, 'Savings'),
    MapEntry(Icons.credit_card_rounded, 'Cards'),
    MapEntry(Icons.settings_rounded, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return _SheetContainer(
      title: 'More Actions',
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        children: _actions
            .map(
              (a) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(color: AppColors.peach, borderRadius: BorderRadius.circular(16)),
                    child: Icon(a.key, color: AppColors.primary),
                  ),
                  const SizedBox(height: 6),
                  Text(a.value, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}
