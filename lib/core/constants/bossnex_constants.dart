class BossnexConstants {
  BossnexConstants._();

  static const String appName = 'BOSSNEX';
  static const String tagline = 'BUY • SELL • GROW — DIGITAL ASSET ESCROW';

  // Commission bounds: 10% to 15%
  static const double minCommissionRate = 0.10;
  static const double maxCommissionRate = 0.15;
  static const double defaultCommissionRate = 0.12;

  // Daily listing quotas
  static const int dealerDailyListingLimit = 10;
  static const int customerPaidDailyListingLimit = 1;
  static const int freeCustomerDailyListingLimit = 0;
}
