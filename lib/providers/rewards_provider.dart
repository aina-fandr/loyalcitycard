// lib/providers/rewards_provider.dart
import 'package:flutter/material.dart';
import '../models/reward.dart';
import '../services/database_service.dart';

class RewardsProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  List<Reward> _rewards = [];
  bool _isLoading = false;

  List<Reward> get rewards => _rewards.where((r) => r.isValid).toList();
  bool get isLoading => _isLoading;

  // Écouter les récompenses
  void listenToStoreRewards(String storeId) {
    _databaseService.getStoreRewards(storeId).listen((rewards) {
      _rewards = rewards;
      notifyListeners();
    });
  }

  // Créer une récompense
  Future<void> addReward(Reward reward) async {
    _isLoading = true;
    notifyListeners();

    await _databaseService.addReward(reward);

    _isLoading = false;
    notifyListeners();
  }

  List<Reward> getRewardsForStore(String storeId) {
    return _rewards.where((r) => r.storeId == storeId && r.isValid).toList();
  }
}