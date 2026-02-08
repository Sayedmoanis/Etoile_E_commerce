import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theming/colors.dart';
import '../../../cart/ui/widgets/summary_card.dart';
import '../../models/checkout_model.dart';

class PaymentScreen extends StatelessWidget {
  final PaymentMethod? initialPayment;
  final OrderSummary orderSummary;
  final Function(PaymentMethod) onPaymentSubmit;

  late final TextEditingController _cardNumberController;
  late final TextEditingController _cardHolderController;
  late final TextEditingController _expiryDateController;
  late final TextEditingController _cvvController;

  PaymentScreen({
    super.key,
    required this.orderSummary,
    required this.onPaymentSubmit,
    this.initialPayment,
  }) {
    _cardNumberController = TextEditingController(
      text: initialPayment?.cardNumber ?? '',
    );
    _cardHolderController = TextEditingController(
      text: initialPayment?.cardHolder ?? '',
    );
    _expiryDateController = TextEditingController(
      text: initialPayment?.expiryDate ?? '',
    );
    _cvvController = TextEditingController(text: initialPayment?.cvv ?? '');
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
              'Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            _buildTextField(
              label: 'Card Number',
              controller: _cardNumberController,
              hint: '1234 5678 9012 3456',
              onChanged: _formatCardNumber,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
              ],
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Cardholder Name',
              controller: _cardHolderController,
              hint: 'John Doe',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    label: 'Expiry Date',
                    controller: _expiryDateController,
                    hint: 'MM/YY',
                    onChanged: _formatExpiryDate,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(4),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                SizedBox(
                  width: 100,
                  child: _buildTextField(
                    label: 'CVV',
                    controller: _cvvController,
                    hint: '123',
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(3),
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
                onPressed: _submitPayment,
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
                      'Continue to Review',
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
    Function(String)? onChanged,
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
          onChanged: onChanged,
          inputFormatters: inputFormatters,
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

  void _formatCardNumber(String value) {
    if (value.length == 4 || value.length == 9 || value.length == 14) {
      _cardNumberController.text = '$value ';
      _cardNumberController.selection = TextSelection.fromPosition(
        TextPosition(offset: value.length + 1),
      );
    }
  }

  void _formatExpiryDate(String value) {
    // Remove any slashes first
    String valueWithoutSlash = value.replaceAll('/', '');

    if (valueWithoutSlash.length > 4) {
      valueWithoutSlash = valueWithoutSlash.substring(0, 4);
    }

    if (valueWithoutSlash.length >= 2) {
      // Format as MM/YY
      final month = valueWithoutSlash.substring(0, 2);
      final year = valueWithoutSlash.length > 2
          ? valueWithoutSlash.substring(2)
          : '';

      final formatted = year.isEmpty ? '$month/' : '$month/$year';
      _expiryDateController.text = formatted;

      // Set cursor position to end
      _expiryDateController.selection = TextSelection.fromPosition(
        TextPosition(offset: formatted.length),
      );
    }
  }

  void _submitPayment() {
    final cardNumber = _cardNumberController.text.replaceAll(' ', '');

    if (cardNumber.isEmpty ||
        _cardHolderController.text.isEmpty ||
        _expiryDateController.text.isEmpty ||
        _cvvController.text.isEmpty) {
      return;
    }

    final payment = PaymentMethod(
      cardNumber: cardNumber,
      cardHolder: _cardHolderController.text,
      expiryDate: _expiryDateController.text,
      cvv: _cvvController.text,
    );

    onPaymentSubmit(payment);
  }
}
