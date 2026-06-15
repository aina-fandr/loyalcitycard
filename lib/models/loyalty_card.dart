// lib/models/loyalty_card.dart
class LoyaltyCard {
  final String id;
  final String storeId;
  final String storeName;
  final String storeLogo;
  final String customerId;
  final int currentPoints;
  final int totalPointsNeeded;
  final CardType cardType;
  final DateTime createdAt;
  final DateTime updatedAt;

  LoyaltyCard({
    required this.id,
    required this.storeId,
    required this.storeName,
    required this.storeLogo,
    required this.customerId,
    required this.currentPoints,
    required this.totalPointsNeeded,
    required this.cardType,
    required this.createdAt,
    required this.updatedAt,
  });

  // Calcul du pourcentage de progression
  double get progress => currentPoints / totalPointsNeeded;

  // Vérifie si la carte est complète
  bool get isComplete => currentPoints >= totalPointsNeeded;

  factory LoyaltyCard.fromMap(Map<String, dynamic> map, String id) {
    return LoyaltyCard(
      id: id,
      storeId: map['storeId'] ?? '',
      storeName: map['storeName'] ?? '',
      storeLogo: map['storeLogo'] ?? '',
      customerId: map['customerId'] ?? '',
      currentPoints: map['currentPoints'] ?? 0,
      totalPointsNeeded: map['totalPointsNeeded'] ?? 10,
      cardType: _parseCardType(map['cardType']),
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'storeId': storeId,
      'storeName': storeName,
      'storeLogo': storeLogo,
      'customerId': customerId,
      'currentPoints': currentPoints,
      'totalPointsNeeded': totalPointsNeeded,
      'cardType': cardType.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  static CardType _parseCardType(String? type) {
    switch (type) {
      case 'stamp':
        return CardType.stamp;
      case 'points':
        return CardType.points;
      default:
        return CardType.stamp;
    }
  }
}

enum CardType {
  stamp,  // Carte à tampons (10 tampons = 1 café gratuit)
  points, // Carte à points (100 points = 10€ de réduction)
}