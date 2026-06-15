// lib/models/transaction.dart
class Transaction {
  final String id;
  final String cardId;
  final String storeId;
  final String storeName;
  final int pointsEarned;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.cardId,
    required this.storeId,
    required this.storeName,
    required this.pointsEarned,
    required this.timestamp,
  });

  factory Transaction.fromMap(Map<String, dynamic> map, String id) {
    return Transaction(
      id: id,
      cardId: map['cardId'] ?? '',
      storeId: map['storeId'] ?? '',
      storeName: map['storeName'] ?? '',
      pointsEarned: map['pointsEarned'] ?? 0,
      timestamp: DateTime.parse(map['timestamp']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cardId': cardId,
      'storeId': storeId,
      'storeName': storeName,
      'pointsEarned': pointsEarned,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}