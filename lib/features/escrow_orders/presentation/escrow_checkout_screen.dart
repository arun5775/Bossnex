import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../domain/escrow_order_model.dart';

class EscrowCheckoutScreen extends StatefulWidget {
  final String listingTitle;
  final String category;
  final double initialGrossAmount;

  const EscrowCheckoutScreen({
    super.key,
    this.listingTitle = 'FF Level 74 • Rare Bundles & EVO',
    this.category = 'Free Fire',
    this.initialGrossAmount = 4500,
  });

  @override
  State<EscrowCheckoutScreen> createState() => _EscrowCheckoutScreenState();
}

class _EscrowCheckoutScreenState extends State<EscrowCheckoutScreen> {
  double _commissionRate = 0.12; // 10% to 15%
  double _discountAmount = 0;
  EscrowOrderStatus _status = EscrowOrderStatus.created;

  CommissionBreakdown get _breakdown => CommissionBreakdown.calculate(
        grossAmount: widget.initialGrossAmount,
        discountAmount: _discountAmount,
        commissionRate: _commissionRate,
      );

  String _statusLabel(EscrowOrderStatus status) {
    switch (status) {
      case EscrowOrderStatus.created:
        return 'Order Created';
      case EscrowOrderStatus.paymentHeldInEscrow:
        return 'Payment Held in Escrow';
      case EscrowOrderStatus.credentialsDelivered:
        return 'Credentials Delivered';
      case EscrowOrderStatus.buyerVerifying:
        return 'Buyer Verifying';
      case EscrowOrderStatus.completed:
        return 'Completed & Settled';
      case EscrowOrderStatus.disputed:
        return 'Under Dispute Review';
      case EscrowOrderStatus.refunded:
        return 'Refunded';
    }
  }

  void _advanceStatus(EscrowOrderStatus next) {
    setState(() {
      _status = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final b = _breakdown;
    final commissionPercent = (b.commissionRate * 100).round();

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgSecondary,
        title: const Text(
          'ESCROW CHECKOUT',
          style: TextStyle(
            color: AppColors.goldLight,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.goldPrimary,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.listingTitle,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Escrow Status',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.violetAccent.withOpacity(0.22),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _statusLabel(_status),
                          style: const TextStyle(
                            color: AppColors.goldLight,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Commission Rate (10% - 15%)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Platform Commission Rate',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$commissionPercent%',
                        style: const TextStyle(
                          color: AppColors.goldPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: _commissionRate,
                    min: 0.10,
                    max: 0.15,
                    divisions: 5,
                    activeColor: AppColors.goldPrimary,
                    inactiveColor: AppColors.borderSubtle,
                    label: '$commissionPercent%',
                    onChanged: (val) {
                      setState(() {
                        _commissionRate = double.parse(val.toStringAsFixed(2));
                      });
                    },
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Sample Buyer Discount',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      Row(
                        children: [0.0, 200.0, 500.0].map((disc) {
                          final active = _discountAmount == disc;
                          return Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: ChoiceChip(
                              label: Text('₹${disc.toInt()}'),
                              selected: active,
                              selectedColor: AppColors.goldPrimary,
                              backgroundColor: AppColors.bgSecondary,
                              labelStyle: TextStyle(
                                color: active
                                    ? AppColors.bgPrimary
                                    : AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                              onSelected: (_) {
                                setState(() => _discountAmount = disc);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Breakdown Summary
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _BreakdownRow(
                    label: 'Listing Gross Price',
                    value: '₹${b.grossAmount.toStringAsFixed(2)}',
                  ),
                  const SizedBox(height: 8),
                  _BreakdownRow(
                    label: 'Discount Applied',
                    value: '-₹${b.discountAmount.toStringAsFixed(2)}',
                    valueColor: AppColors.success,
                  ),
                  const SizedBox(height: 8),
                  _BreakdownRow(
                    label: 'BOSSNEX Commission ($commissionPercent%)',
                    value: '₹${b.commissionAmount.toStringAsFixed(2)}',
                    valueColor: AppColors.goldPrimary,
                  ),
                  const Divider(color: AppColors.borderSubtle, height: 20),
                  _BreakdownRow(
                    label: 'Seller Net Payout (After Escrow)',
                    value: '₹${b.sellerNetPayout.toStringAsFixed(2)}',
                    valueColor: AppColors.goldLight,
                    bold: true,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Escrow Action Buttons
          if (_status == EscrowOrderStatus.created)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.goldPrimary,
                  foregroundColor: AppColors.bgPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () =>
                    _advanceStatus(EscrowOrderStatus.paymentHeldInEscrow),
                child: const Text(
                  'Lock Payment in Escrow',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          if (_status == EscrowOrderStatus.paymentHeldInEscrow) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.goldPrimary,
                  foregroundColor: AppColors.bgPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () =>
                    _advanceStatus(EscrowOrderStatus.credentialsDelivered),
                child: const Text(
                  'Mark Credentials Delivered',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _advanceStatus(EscrowOrderStatus.disputed),
              child: const Text('Raise Dispute'),
            ),
          ],
          if (_status == EscrowOrderStatus.credentialsDelivered) ...[
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: AppColors.bgPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                onPressed: () => _advanceStatus(EscrowOrderStatus.completed),
                child: const Text(
                  'Confirm Handover & Release Payout',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _advanceStatus(EscrowOrderStatus.disputed),
              child: const Text('Report Issue / Dispute'),
            ),
          ],
          if (_status == EscrowOrderStatus.completed ||
              _status == EscrowOrderStatus.disputed ||
              _status == EscrowOrderStatus.refunded)
            TextButton(
              onPressed: () => _advanceStatus(EscrowOrderStatus.created),
              child: const Text(
                'Reset Preview Order',
                style: TextStyle(color: AppColors.goldLight),
              ),
            ),
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const _BreakdownRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: bold ? AppColors.textPrimary : AppColors.textSecondary,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            fontSize: bold ? 14 : 13,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? AppColors.textPrimary,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
            fontSize: bold ? 15 : 13.5,
          ),
        ),
      ],
    );
  }
}
