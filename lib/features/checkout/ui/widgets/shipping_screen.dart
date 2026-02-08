import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theming/colors.dart';
import '../../../cart/ui/widgets/summary_card.dart';
import '../../models/checkout_model.dart';

class ShippingScreen extends StatelessWidget {
  final ShippingAddress? initialAddress;
  final OrderSummary orderSummary;
  final Function(ShippingAddress) onAddressSubmit;

  late final TextEditingController _fullNameController;
  late final TextEditingController _streetAddressController;
  late final TextEditingController _cityController;
  late final TextEditingController _zipCodeController;
  late final TextEditingController _stateController;

  ShippingScreen({
    super.key,
    required this.orderSummary,
    required this.onAddressSubmit,
    this.initialAddress,
  }) {
    _fullNameController = TextEditingController(
      text: initialAddress?.fullName ?? '',
    );
    _streetAddressController = TextEditingController(
      text: initialAddress?.streetAddress ?? '',
    );
    _cityController = TextEditingController(text: initialAddress?.city ?? '');
    _zipCodeController = TextEditingController(
      text: initialAddress?.zipCode ?? '',
    );
    _stateController = TextEditingController(text: initialAddress?.state ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            const Text(
              'Shipping Address',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            _buildTextField(
              label: 'Full Name',
              controller: _fullNameController,
              hint: 'John Doe',
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Street Address',
              controller: _streetAddressController,
              hint: '123 Main Street',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    label: 'City',
                    controller: _cityController,
                    hint: 'New York',
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 100,
                  child: _buildTextField(
                    label: 'Zip Code',
                    controller: _zipCodeController,
                    hint: '10001',
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(5),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),
            SummaryCard(
              subtotal: orderSummary.subtotal,
              tax: orderSummary.tax,
              total: orderSummary.total,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _submitAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.accentColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Continue to Payment',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: ColorManager.accentColor),
            ),
          ),
        ),
      ],
    );
  }

  void _submitAddress() {
    if (_fullNameController.text.isEmpty ||
        _streetAddressController.text.isEmpty ||
        _cityController.text.isEmpty ||
        _zipCodeController.text.isEmpty) {
      return;
    }

    final address = ShippingAddress(
      fullName: _fullNameController.text,
      streetAddress: _streetAddressController.text,
      city: _cityController.text,
      zipCode: _zipCodeController.text,
      state: _stateController.text,
    );

    onAddressSubmit(address);
  }
}
