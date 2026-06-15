// lib/services/database_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/loyalty_card.dart';
import '../models/reward.dart';
import '../models/transaction.dart' as app_models;

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========== CARTES DE FIDÉLITÉ ==========

  Stream<List<LoyaltyCard>> getCustomerCards(String userId) {
    return _firestore
        .collection('loyalty_cards')
        .where('customerId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return LoyaltyCard.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> addCard(LoyaltyCard card) async {
    await _firestore.collection('loyalty_cards').doc(card.id).set(card.toMap());
  }

  Future<void> updatePoints(String cardId, int newPoints) async {
    await _firestore.collection('loyalty_cards').doc(cardId).update({
      'currentPoints': newPoints,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> deleteCard(String cardId) async {
    await _firestore.collection('loyalty_cards').doc(cardId).delete();
  }

  Future<void> addPointsToCard(String cardId, int points) async {
    DocumentSnapshot doc = await _firestore
        .collection('loyalty_cards')
        .doc(cardId)
        .get();

    if (doc.exists) {
      int currentPoints = doc['currentPoints'] ?? 0;
      await _firestore.collection('loyalty_cards').doc(cardId).update({
        'currentPoints': currentPoints + points,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }
  }

  // ========== RÉCOMPENSES ==========

  Stream<List<Reward>> getStoreRewards(String storeId) {
    return _firestore
        .collection('rewards')
        .where('storeId', isEqualTo: storeId)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Reward.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> addReward(Reward reward) async {
    await _firestore.collection('rewards').doc(reward.id).set(reward.toMap());
  }

  Future<void> deactivateReward(String rewardId) async {
    await _firestore.collection('rewards').doc(rewardId).update({
      'isActive': false,
    });
  }

  // ========== TRANSACTIONS ==========

  Stream<List<app_models.Transaction>> getCardTransactions(String cardId) {
    return _firestore
        .collection('transactions')
        .where('cardId', isEqualTo: cardId)
        .orderBy('timestamp', descending: true)
        .limit(20)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return app_models.Transaction.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  Future<void> addTransaction(app_models.Transaction transaction) async {
    await _firestore
        .collection('transactions')
        .doc(transaction.id)
        .set(transaction.toMap());
  }

  // ========== STATS COMMERÇANT ==========

  Future<int> getCustomerCount(String storeId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('loyalty_cards')
        .where('storeId', isEqualTo: storeId)
        .get();
    return snapshot.docs.length;
  }

  Future<int> getTodayScans(String storeId) async {
    DateTime today = DateTime.now();
    DateTime startOfDay = DateTime(today.year, today.month, today.day);

    QuerySnapshot snapshot = await _firestore
        .collection('transactions')
        .where('storeId', isEqualTo: storeId)
        .where('timestamp', isGreaterThanOrEqualTo: startOfDay.toIso8601String())
        .get();
    return snapshot.docs.length;
  }

  Future<int> getTotalPointsDistributed(String storeId) async {
    QuerySnapshot snapshot = await _firestore
        .collection('transactions')
        .where('storeId', isEqualTo: storeId)
        .get();
    
    int total = 0;
    for (var doc in snapshot.docs) {
      total += (doc['pointsEarned'] ?? 0) as int;
    }
    return total;
  }
}