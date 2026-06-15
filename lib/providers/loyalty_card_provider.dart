// lib/providers/loyalty_card_provider.dart
import 'package:flutter/material.dart';
import '../models/loyalty_card.dart';
import '../services/database_service.dart';

class LoyaltyCardProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<LoyaltyCard> _cards = [];
  bool _isLoading = false;

  List<LoyaltyCard> get cards => _cards;
  bool get isLoading => _isLoading;

  // Écouter les cartes en temps réel
  void listenToCards(String userId) {
    _databaseService.getCustomerCards(userId).listen((cards) {
      _cards = cards;
      notifyListeners();
    });
  }

  // Ajouter une carte
  Future<void> addCard(LoyaltyCard card) async {
    _isLoading = true;
    notifyListeners();

    await _databaseService.addCard(card);

    _isLoading = false;
    notifyListeners();
  }

  // Ajouter des points
  Future<void> addPoints(String cardId, int points) async {
    await _databaseService.addPointsToCard(cardId, points);
  }

  // Supprimer une carte
  Future<void> removeCard(String cardId) async {
    await _databaseService.deleteCard(cardId);
  }

  // Trouver une carte par ID
  LoyaltyCard? getCardById(String cardId) {
    try {
      return _cards.firstWhere((card) => card.id == cardId);
    } catch (e) {
      return null;
    }
  }
}