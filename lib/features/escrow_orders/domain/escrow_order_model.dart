enum EscrowOrderStatus {
  created,
  paymentHeldInEscrow,
  credentialsDelivered,
  buyerVerifying,
  completed,
  disputed,
  refunded,
}

class CommissionBreakdown {
  final double grossAmount;
  final double discountAmount;
  final double commissionRate; // e.g., 0.10 (10%) to 0.15 (15%)
  final double commissionAmount;
  final double sellerNetPayout;

  const CommissionBreakdown({
    required this.grossAmount,
    required this.discountAmount,
    required this.commissionRate,
    required this.commissionAmount,
    required this.sellerNetPayout,
  });

  static CommissionBreakdown calculate({
    required double grossAmount,
    double discountAmount = 0,
    double commissionRate = 0.12,
  }) {
    final safeGross = grossAmount < 0 ? 0.0 : grossAmount;
    final clampedRate = commissionRate.clamp(0.10, 0.15);
    final maxDiscount = safeGross * 0.5;
    final safeDiscount = discountAmount.clamp(0.0, maxDiscount);

    final netBase = (safeGross - safeDiscount).clamp(0.0, double.infinity);
    final commission = double.parse((netBase * clampedRate).toStringAsFixed(2));
    final sellerPayout = double.parse((netBase - commission).toStringAsFixed(2));

    return CommissionBreakdown(
      grossAmount: safeGross,
      discountAmount: safeDiscount,
      commissionRate: clampedRate,
      commissionAmount: commission,
      sellerNetPayout: sellerPayout,
    );
  }
}

class EscrowOrder {
  final String orderId;
  final String listingId;
  final String listingTitle;
  final String category; // Free Fire, YouTube, Instagram
  final String buyerId;
  final String sellerId;
  final EscrowOrderStatus status;
  final CommissionBreakdown breakdown;
  final DateTime createdAt;

  const EscrowOrder({
    required this.orderId,
    required this.listingId,
    required this.listingTitle,
    required this.category,
    required this.buyerId,
    required this.sellerId,
    required this.status,
    required this.breakdown,
    required this.createdAt,
  });

  bool canTransitionTo(EscrowOrderStatus next) {
    switch (status) {
      case EscrowOrderStatus.created:
        return next == EscrowOrderStatus.paymentHeldInEscrow ||
            next == EscrowOrderStatus.refunded;
      case EscrowOrderStatus.paymentHeldInEscrow:
        return next == EscrowOrderStatus.credentialsDelivered ||
            next == EscrowOrderStatus.disputed ||
            next == EscrowOrderStatus.refunded;
      case EscrowOrderStatus.credentialsDelivered:
        return next == EscrowOrderStatus.buyerVerifying ||
            next == EscrowOrderStatus.completed ||
            next == EscrowOrderStatus.disputed;
      case EscrowOrderStatus.buyerVerifying:
        return next == EscrowOrderStatus.completed ||
            next == EscrowOrderStatus.disputed;
      case EscrowOrderStatus.disputed:
        return next == EscrowOrderStatus.completed ||
            next == EscrowOrderStatus.refunded;
      case EscrowOrderStatus.completed:
      case EscrowOrderStatus.refunded:
        return false;
    }
  }

  EscrowOrder copyWith({
    EscrowOrderStatus? status,
    CommissionBreakdown? breakdown,
  }) {
    return EscrowOrder(
      orderId: orderId,
      listingId: listingId,
      listingTitle: listingTitle,
      category: category,
      buyerId: buyerId,
      sellerId: sellerId,
      status: status ?? this.status,
      breakdown: breakdown ?? this.breakdown,
      createdAt: createdAt,
    );
  }
}
