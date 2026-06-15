// lib/models/reward.dart
class Reward {
  final String id;
  final String storeId;
  final String title;
  final String description;
  final int pointsCost;
  final DateTime validUntil;
  final bool isActive;

  Reward({
    required this.id,
    required this.storeId,
    required this.title,
    required this.description,
    required this.pointsCost,
    required this.validUntil,
    required this.isActive,
  });

  // Vérifie si la récompense est encore valide
  bool get isValid => DateTime.now().isBefore(validUntil) && isActive;

  factory Reward.fromMap(Map<String, dynamic> map, String id) {
    return Reward(
      id: id,
      storeId: map['storeId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      pointsCost: map['pointsCost'] ?? 0,
      validUntil: DateTime.parse(map['validUntil']),
      isActive: map['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'storeId': storeId,
      'title': title,
      'description': description,
      'pointsCost': pointsCost,
      'validUntil': validUntil.toIso8601String(),
      'isActive': isActive,
    };
  }
}