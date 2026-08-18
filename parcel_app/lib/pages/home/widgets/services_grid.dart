import 'package:flutter/material.dart';

import '../../../models/service_item.dart';
import '../../../theme/app_colors.dart';

class ServicesGrid extends StatelessWidget {
  final List<ServiceItem> services;
  final ValueChanged<ServiceItem> onTap;

  const ServicesGrid({super.key, required this.services, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 16,
        crossAxisSpacing: 12,
        childAspectRatio: 0.92,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return GestureDetector(
          onTap: () => onTap(service),
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: service.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(service.icon, color: service.color, size: 26),
              ),
              const SizedBox(height: 8),
              Text(
                service.label,
                style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
            ],
          ),
        );
      },
    );
  }
}
