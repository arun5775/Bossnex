import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';

class AdminModerationScreen extends StatefulWidget {
  const AdminModerationScreen({super.key});

  @override
  State<AdminModerationScreen> createState() => _AdminModerationScreenState();
}

class _AdminModerationScreenState extends State<AdminModerationScreen> {
  final List> _pendingKyc = [
    {'id': 'KYC-101', 'user': 'Arjun_FF (Dealer)', 'doc': 'Govt ID + Live Selfie'},
    {'id': 'KYC-102', 'user': 'TechYT_Seller', 'doc': 'Govt ID + Live Selfie'},
  ];

  final List> _pendingListings = [
    {'id': 'LST-204', 'title': 'FF Level 74 • Rare Bundles', 'price': '₹4,500'},
    {'id': 'LST-205', 'title': 'YT Gaming 28K Subs Monetized', 'price': '₹12,000'},
  ];

  final List> _disputes = [
    {'id': 'ESC-88', 'title': 'IG 65K Page • Login Recovery Check', 'amount': '₹6,800'},
  ];

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgSecondary,
        title: const Text(
          'ADMIN MODERATION',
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
          const Text(
            'Pending KYC Reviews',
            style: TextStyle(color: AppColors.goldPrimary, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (_pendingKyc.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('No pending KYC requests')))
          else
            ..._pendingKyc.map((item) => Card(
                  child: ListTile(
                    title: Text(item['user']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(item['doc']!, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.check_circle, color: AppColors.success),
                          onPressed: () {
                            setState(() => _pendingKyc.remove(item));
                            _toast('${item['user']} KYC Verified');
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel, color: AppColors.danger),
                          onPressed: () {
                            setState(() => _pendingKyc.remove(item));
                            _toast('${item['user']} KYC Rejected');
                          },
                        ),
                      ],
                    ),
                  ),
                )),
          const SizedBox(height: 14),
          const Text(
            'Pending Listing Approvals',
            style: TextStyle(color: AppColors.goldPrimary, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (_pendingListings.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('All listings reviewed')))
          else
            ..._pendingListings.map((item) => Card(
                  child: ListTile(
                    title: Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('Price: ${item['price']}', style: const TextStyle(color: AppColors.goldLight, fontSize: 12)),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.goldPrimary,
                        foregroundColor: AppColors.bgPrimary,
                      ),
                      onPressed: () {
                        setState(() => _pendingListings.remove(item));
                        _toast('${item['id']} Approved & Published');
                      },
                      child: const Text('Approve', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                  ),
                )),
          const SizedBox(height: 14),
          const Text(
            'Escrow Disputes',
            style: TextStyle(color: AppColors.goldPrimary, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          if (_disputes.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('No active disputes')))
          else
            ..._disputes.map((item) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['title']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text('Held Amount: ${item['amount']}', style: const TextStyle(color: AppColors.warning, fontSize: 12)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: AppColors.success, foregroundColor: AppColors.bgPrimary),
                                onPressed: () {
                                  setState(() => _disputes.remove(item));
                                  _toast('Released funds to Seller');
                                },
                                child: const Text('Release Seller', style: TextStyle(fontWeight: FontWeight.w800)),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  setState(() => _disputes.remove(item));
                                  _toast('Refunded Buyer');
                                },
                                child: const Text('Refund Buyer'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
        ],
      ),
    );
  }
}
