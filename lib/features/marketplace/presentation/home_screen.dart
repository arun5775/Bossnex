import 'package:flutter/material.dart';
import '../../../app/theme/app_colors.dart';
import '../../admin/presentation/admin_moderation_screen.dart';
import '../../escrow_orders/presentation/escrow_checkout_screen.dart';
import '../../kyc/presentation/kyc_subscription_screen.dart';
import 'create_listing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  int _selectedNavIndex = 0;

  final List<String> _categories = ['All', 'Free Fire', 'YouTube', 'Instagram'];

  final List<_SampleListing> _listings = const [
    _SampleListing(
      title: 'FF Level 74 • Rare Bundles & EVO',
      category: 'Free Fire',
      priceText: '₹4,500',
      priceValue: 4500,
      dealerName: 'Verified Dealer • KGF',
      proofTag: 'Video + ID Proof',
    ),
    _SampleListing(
      title: 'YT Gaming Channel • 28K Subs • Monetized',
      category: 'YouTube',
      priceText: '₹12,000',
      priceValue: 12000,
      dealerName: 'Pro Dealer • Chennai',
      proofTag: 'Analytics + Ownership Proof',
    ),
    _SampleListing(
      title: 'IG Meme / Reel Page • 65K Active Reach',
      category: 'Instagram',
      priceText: '₹6,800',
      priceValue: 6800,
      dealerName: 'Verified Seller • Madurai',
      proofTag: 'Insights Video Proof',
    ),
  ];

  List<_SampleListing> get _filteredListings {
    if (_selectedCategoryIndex == 0) return _listings;
    final selected = _categories[_selectedCategoryIndex];
    return _listings.where((item) => item.category == selected).toList();
  }

  Widget _buildMarketplaceTab() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.cardSurface, Color(0xFF261B3D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.goldPrimary.withOpacity(0.45)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BUY • SELL • GROW',
                style: TextStyle(
                  color: AppColors.goldPrimary,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Verified Digital Accounts Marketplace',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Tap any listing to test Escrow + 10–15% Commission flow',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final isSelected = _selectedCategoryIndex == index;
              return ChoiceChip(
                label: Text(_categories[index]),
                selected: isSelected,
                selectedColor: AppColors.goldPrimary,
                backgroundColor: AppColors.cardSurface,
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.bgPrimary : AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
                onSelected: (_) => setState(() => _selectedCategoryIndex = index),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        ..._filteredListings.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EscrowCheckoutScreen(
                      listingTitle: item.title,
                      category: item.category,
                      initialGrossAmount: item.priceValue,
                    ),
                  ),
                );
              },
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.violetAccent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.category,
                              style: const TextStyle(
                                color: AppColors.goldLight,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            item.priceText,
                            style: const TextStyle(
                              color: AppColors.goldPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.verified, color: AppColors.success, size: 15),
                          const SizedBox(width: 5),
                          Text(
                            item.dealerName,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
                          ),
                          const Spacer(),
                          Text(
                            item.proofTag,
                            style: const TextStyle(
                              color: AppColors.warning,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      Scaffold(
        backgroundColor: AppColors.bgPrimary,
        appBar: AppBar(
          backgroundColor: AppColors.bgSecondary,
          title: const Row(
            children: [
              Icon(Icons.workspace_premium, color: AppColors.goldPrimary),
              SizedBox(width: 8),
              Text(
                'BOSSNEX',
                style: TextStyle(
                  color: AppColors.goldLight,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Admin Moderation',
              icon: const Icon(Icons.admin_panel_settings, color: AppColors.goldPrimary),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminModerationScreen()),
                );
              },
            ),
          ],
        ),
        body: _buildMarketplaceTab(),
      ),
      const CreateListingScreen(),
      const EscrowCheckoutScreen(),
      const KycSubscriptionScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedNavIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedNavIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.bgSecondary,
        selectedItemColor: AppColors.goldPrimary,
        unselectedItemColor: AppColors.textSecondary,
        onTap: (index) => setState(() => _selectedNavIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Sell'),
          BottomNavigationBarItem(icon: Icon(Icons.shield_outlined), label: 'Escrow'),
          BottomNavigationBarItem(icon: Icon(Icons.verified_user_outlined), label: 'KYC / Plan'),
        ],
      ),
    );
  }
}

class _SampleListing {
  final String title;
  final String category;
  final String priceText;
  final double priceValue;
  final String dealerName;
  final String proofTag;

  const _SampleListing({
    required this.title,
    required this.category,
    required this.priceText,
    required this.priceValue,
    required this.dealerName,
    required this.proofTag,
  });
}
