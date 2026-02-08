import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double total;

  const SummaryCard({
    super.key,
    required this.subtotal,
    required this.tax,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          SummaryRow(
            label: 'Subtotal',
            value: '\$${subtotal.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 8),
          const SummaryRow(label: 'Shipping', value: 'FREE', highlight: true),
          const SizedBox(height: 8),
          SummaryRow(
            label: 'Estimated Tax',
            value: '\$${tax.toStringAsFixed(2)}',
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: const Color.fromARGB(255, 99, 102, 102)),
          const SizedBox(height: 14),
          SummaryRow(
            label: 'Total',
            value: '\$${total.toStringAsFixed(2)}',
            strong: true,
          ),
        ],
      ),
    );
  }
}

class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.strong = false,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool strong;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final valueColor = highlight
        ? const Color.fromARGB(255, 0, 0, 0)
        : const Color.fromARGB(255, 103, 96, 96);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: const Color.fromARGB(255, 103, 96, 96),
            fontSize: strong ? 14 : 12,
            fontWeight: strong ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: strong ? const Color.fromARGB(255, 103, 96, 96) : valueColor,
            fontSize: strong ? 16 : 12,
            fontWeight: strong ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
