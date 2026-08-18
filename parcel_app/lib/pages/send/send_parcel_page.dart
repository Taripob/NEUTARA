import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../widgets/primary_button.dart';
import '../orders/order_tracking_page.dart';

class SendParcelPage extends StatefulWidget {
  const SendParcelPage({super.key});

  @override
  State<SendParcelPage> createState() => _SendParcelPageState();
}

class _SendParcelPageState extends State<SendParcelPage> {
  final _pickupController = TextEditingController(text: '123 Sukhumvit Rd, Bangkok');
  final _dropoffController = TextEditingController();
  String _selectedSize = 'Medium';
  bool _loading = false;

  static const List<String> _sizes = ['Small', 'Medium', 'Large', 'Truck Load'];
  static const Map<String, double> _sizePrices = {
    'Small': 49,
    'Medium': 89,
    'Large': 159,
    'Truck Load': 590,
  };

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    if (_dropoffController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a drop-off address')),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _loading = false);
    final orderId = 'PCL-${100000 + (DateTime.now().millisecondsSinceEpoch % 900000)}';
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => OrderTrackingPage(
          orderId: orderId,
          title: '$_selectedSize Package',
          address: '${_pickupController.text} → ${_dropoffController.text}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final price = _sizePrices[_selectedSize] ?? 0;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Send a Parcel')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            _AddressField(
              icon: Icons.my_location_rounded,
              iconColor: AppColors.primary,
              label: 'Pickup',
              controller: _pickupController,
            ),
            const SizedBox(height: 12),
            _AddressField(
              icon: Icons.location_on_rounded,
              iconColor: AppColors.danger,
              label: 'Drop-off',
              controller: _dropoffController,
              hint: 'Enter destination address',
            ),
            const SizedBox(height: 24),
            const Text('Package size', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _sizes.map((size) {
                final selected = size == _selectedSize;
                return ChoiceChip(
                  label: Text(size),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedSize = size),
                  selectedColor: AppColors.primary,
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(color: selected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.w600),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side: const BorderSide(color: AppColors.border),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: AppColors.peach, borderRadius: BorderRadius.circular(18)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Estimated price', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                  Text(
                    '\$${price.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            PrimaryButton(label: 'Confirm & Pay', loading: _loading, onPressed: _confirm, icon: Icons.check_circle_rounded),
          ],
        ),
      ),
    );
  }
}

class _AddressField extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String? hint;
  final TextEditingController controller;

  const _AddressField({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.controller,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
