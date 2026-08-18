import 'dart:async';

import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class PromoData {
  final String title;
  final String subtitle;
  final String cta;
  final IconData icon;
  final Gradient gradient;

  const PromoData({
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.icon,
    required this.gradient,
  });
}

class PromoCarousel extends StatefulWidget {
  final ValueChanged<PromoData>? onCta;

  const PromoCarousel({super.key, this.onCta});

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final _controller = PageController(viewportFraction: 0.92);
  Timer? _timer;
  int _page = 0;

  static const List<PromoData> _promos = [
    PromoData(
      title: 'Moving day,\nmade simple',
      subtitle: 'Book a truck and a hand to load it.',
      cta: 'Book now',
      icon: Icons.local_shipping_rounded,
      gradient: LinearGradient(
        colors: [Color(0xFFFFD8B8), Color(0xFFFFEFE0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    PromoData(
      title: 'Same-day\nparcel delivery',
      subtitle: 'Fast, tracked, and fully insured.',
      cta: 'Send now',
      icon: Icons.bolt_rounded,
      gradient: LinearGradient(
        colors: [Color(0xFFB9E4FF), Color(0xFFE3F5FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    PromoData(
      title: 'Refer a friend,\nearn ฿50',
      subtitle: 'Share your code and both of you get credit.',
      cta: 'Invite friends',
      icon: Icons.card_giftcard_rounded,
      gradient: LinearGradient(
        colors: [Color(0xFFD6C8FF), Color(0xFFEFE8FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      final next = (_page + 1) % _promos.length;
      _controller.animateToPage(next, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 152,
          child: PageView.builder(
            controller: _controller,
            itemCount: _promos.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, index) {
              final promo = _promos[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(gradient: promo.gradient, borderRadius: BorderRadius.circular(24)),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              promo.title,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary, height: 1.2),
                            ),
                            const SizedBox(height: 6),
                            Text(promo.subtitle, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                            const SizedBox(height: 14),
                            GestureDetector(
                              onTap: () => widget.onCta?.call(promo),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(30)),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(promo.cta, style: const TextStyle(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.w700)),
                                    const SizedBox(width: 4),
                                    const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 14),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(promo.icon, size: 56, color: AppColors.primary.withOpacity(0.55)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_promos.length, (index) {
            final selected = index == _page;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: selected ? 18 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.border,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }
}
