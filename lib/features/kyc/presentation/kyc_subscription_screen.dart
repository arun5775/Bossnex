import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';

class KycSubscriptionScreen extends StatefulWidget {
  const KycSubscriptionScreen({super.key});

  @override
  State<KycSubscriptionScreen> createState() => _KycSubscriptionScreenState();
}

class _KycSubscriptionScreenState extends State<KycSubscriptionScreen> {
  String _selectedRole = 'dealer'; // 'customer' or 'dealer'
  String _kycStatus = 'pending_review'; // 'not_submitted', 'pending_review', 'verified'
  int _selectedPlanIndex = 1; // 0: ₹199, 1: ₹299, 2: ₹599

  final List<_PlanOption> _plans = const [
    _PlanOption(
      name: 'Starter Dealer',
      priceLabel: '₹199 / mo',
      dailyLimit: 10,
      badge: '10 Posts/Day',
    ),
    _PlanOption(
      name: 'Growth Dealer',
      priceLabel: '₹299 / mo',
      dailyLimit: 10,
      badge: 'Priority + 10/Day',
    ),
    _PlanOption(
      name: 'Pro Boss Dealer',
      priceLabel: '₹599 / mo',
      dailyLimit: 10,
      badge: 'Featured + 10/Day',
    ),
  ];

  bool get _canPublishListing {
    if (_kycStatus != 'verified') return false;
    if (_selectedRole == 'dealer') return true;
    // Customer gets 1 listing/day only with ₹299 plan; free customer is browse/buy only
    return _selectedPlanIndex == 1;
  }

  @override
  Widget build(BuildContext context) {
    final activePlan = _plans[_selectedPlanIndex];

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: AppBar(
        backgroundColor: AppColors.bgSecondary,
        title: const Text(
          'KYC & SUBSCRIPTION GATE',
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
          // Role Switcher
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Account Mode',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _RoleButton(
                          label: 'Customer',
                          subtitle: 'Browse & Buy',
                          selected: _selectedRole == 'customer',
                          onTap: () => setState(() => _selectedRole = 'customer'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _RoleButton(
                          label: 'Dealer',
                          subtitle: 'Sell Up to 10/Day',
                          selected: _selectedRole == 'dealer',
                          onTap: () => setState(() => _selectedRole = 'dealer'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // KYC Status Card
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
                        'KYC Verification (ID + Selfie)',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      _KycBadge(status: _kycStatus),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Government ID photo + live selfie is required before publishing any Free Fire, YouTube, or Instagram listing.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() => _kycStatus = 'pending_review');
                        },
                        icon: const Icon(Icons.badge_outlined, color: AppColors.goldPrimary),
                        label: const Text('Upload ID + Selfie'),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _kycStatus = _kycStatus == 'verified'
                                ? 'pending_review'
                                : 'verified';
                          });
                        },
                        child: Text(
                          _kycStatus == 'verified'
                              ? 'Set Pending (Preview)'
                              : 'Mark Verified (Preview)',
                          style: const TextStyle(color: AppColors.goldLight),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Subscription Plans
          const Text(
            'Subscription Plans',
            style: TextStyle(
              color: AppColors.goldPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),
          ...List.generate(_plans.length, (index) {
            final plan = _plans[index];
            final isSelected = _selectedPlanIndex == index;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => setState(() => _selectedPlanIndex = index),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.cardSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.goldPrimary
                          : AppColors.borderSubtle,
                      width: isSelected ? 1.6 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            plan.name,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            plan.badge,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        plan.priceLabel,
                        style: const TextStyle(
                          color: AppColors.goldPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 8),

          // Publish Gate Status Box
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.bgSecondary,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: _canPublishListing
                    ? AppColors.success.withOpacity(0.6)
                    : AppColors.warning.withOpacity(0.6),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _canPublishListing
                      ? 'Publishing Unlocked (${_selectedRole == 'dealer' ? '${activePlan.dailyLimit} listings/day' : '1 listing/day'})'
                      : 'Publishing Locked — Complete Verified KYC & Eligible Plan',
                  style: TextStyle(
                    color: _canPublishListing
                        ? AppColors.success
                        : AppColors.warning,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _canPublishListing
                          ? AppColors.goldPrimary
                          : AppColors.borderSubtle,
                      foregroundColor: AppColors.bgPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: _canPublishListing
                        ? () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Listing composer ready!'),
                              ),
                            );
                          }
                        : null,
                    child: const Text(
                      'Continue to Create Listing',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleButton extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _RoleButton({
    required this.label,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.goldPrimary.withOpacity(0.16)
              : AppColors.bgSecondary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.goldPrimary : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? AppColors.goldLight : AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KycBadge extends StatelessWidget {
  final String status;

  const _KycBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final isVerified = status == 'verified';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: (isVerified ? AppColors.success : AppColors.warning)
            .withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isVerified ? 'VERIFIED' : 'PENDING REVIEW',
        style: TextStyle(
          color: isVerified ? AppColors.success : AppColors.warning,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _PlanOption {
  final String name;
  final String priceLabel;
  final int dailyLimit;
  final String badge;

  const _PlanOption({
    required this.name,
    required this.priceLabel,
    required this.dailyLimit,
    required this.badge,
  });
}
