import '../../../core/network/supabase_config.dart';

class MarketplaceListingItem {
  final String id;
  final String title;
  final String category;
  final double priceInr;
  final String sellerLabel;
  final String proofTag;

  const MarketplaceListingItem({
    required this.id,
    required this.title,
    required this.category,
    required this.priceInr,
    required this.sellerLabel,
    required this.proofTag,
  });

  factory MarketplaceListingItem.fromMap(Map<String, dynamic> map) {
    final rawCat = (map['category'] ?? 'other').toString();
    final formattedCat = switch (rawCat) {
      'free_fire' => 'Free Fire',
      'youtube' => 'YouTube',
      'instagram' => 'Instagram',
      _ => 'Other',
    };

    return MarketplaceListingItem(
      id: (map['id'] ?? '').toString(),
      title: (map['title'] ?? 'Untitled Asset').toString(),
      category: formattedCat,
      priceInr: (map['asking_price_inr'] as num?)?.toDouble() ?? 0,
      sellerLabel: 'KYC Verified Seller',
      proofTag: 'Escrow + Proof Verified',
    );
  }
}

class MarketplaceRepository {
  Future<List<MarketplaceListingItem>> fetchApprovedListings() async {
    final client = SupabaseConfig.clientOrNull;
    if (client == null) return [];

    final response = await client
        .from('listings')
        .select('id, category, title, asking_price_inr')
        .eq('status', 'approved')
        .order('created_at', ascending: false);

    return (response as List)
        .map((row) => MarketplaceListingItem.fromMap(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> createListing({
    required String sellerId,
    required String category,
    required String title,
    required String description,
    required double askingPriceInr,
  }) async {
    final client = SupabaseConfig.clientOrNull;
    if (client == null) return;

    final dbCategory = switch (category) {
      'Free Fire' => 'free_fire',
      'YouTube' => 'youtube',
      'Instagram' => 'instagram',
      _ => 'other',
    };

    await client.from('listings').insert({
      'seller_id': sellerId,
      'category': dbCategory,
      'title': title,
      'description': description,
      'asking_price_inr': askingPriceInr,
      'status': 'pending_approval',
    });
  }
}
