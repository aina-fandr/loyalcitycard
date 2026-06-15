// lib/screens/loyalty/loyalty_card_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/loyalty_card_provider.dart';
import '../../providers/rewards_provider.dart';
import '../../models/loyalty_card.dart';
import '../../theme.dart';

class LoyaltyCardDetailScreen extends StatelessWidget {
  final String cardId;

  const LoyaltyCardDetailScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    return Consumer2<LoyaltyCardProvider, RewardsProvider>(
      builder: (context, cardProvider, rewardsProvider, _) {
        final card = cardProvider.getCardById(cardId);
        
        if (card == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Carte introuvable')),
            body: const Center(child: Text('Cette carte n\'existe plus')),
          );
        }

        final storeRewards = rewardsProvider.getRewardsForStore(card.storeId);

        return Scaffold(
          appBar: AppBar(
            title: Text(card.storeName),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _showDeleteDialog(context, card),
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // En-tête avec progression
                _buildHeader(card),
                
                // Points et progression
                _buildProgressSection(card, context),
                
                // Récompenses disponibles
                if (storeRewards.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Récompenses disponibles',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                      ),
                    ),
                  ),
                  ...storeRewards.map(
                    (reward) => _buildRewardCard(reward, card),
                  ),
                ],
                
                // Historique (placeholder)
                _buildHistorySection(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(LoyaltyCard card) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryOrange,
            AppTheme.primaryOrange.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                card.storeLogo,
                style: const TextStyle(fontSize: 36),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            card.storeName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              card.cardType == CardType.stamp
                  ? 'Carte à tampons'
                  : 'Carte à points',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressSection(LoyaltyCard card, BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Progression',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              Text(
                '${card.currentPoints} / ${card.totalPointsNeeded}',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: card.progress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                card.isComplete ? Colors.green : AppTheme.primaryOrange,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            card.isComplete
                ? '🎉 Félicitations ! Vous avez droit à une récompense !'
                : 'Plus que ${card.totalPointsNeeded - card.currentPoints} ${card.cardType == CardType.stamp ? 'tampons' : 'points'}',
            style: TextStyle(
              color: card.isComplete ? Colors.green : AppTheme.textLight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardCard(reward, LoyaltyCard card) {
    final canClaim = card.currentPoints >= reward.pointsCost;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: canClaim
                      ? Colors.green.shade50
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.card_giftcard,
                  color: canClaim ? Colors.green : Colors.grey,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reward.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reward.description,
                      style: const TextStyle(
                        color: AppTheme.textLight,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  Text(
                    '${reward.pointsCost}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: canClaim
                          ? AppTheme.primaryOrange
                          : Colors.grey,
                    ),
                  ),
                  Text(
                    'pts',
                    style: TextStyle(
                      fontSize: 12,
                      color: canClaim
                          ? AppTheme.primaryOrange
                          : Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistorySection() {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Historique',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Icon(Icons.shopping_bag, color: AppTheme.primaryOrange),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Achat du 15/05/2026',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '+1 tampon ajouté',
                          style: TextStyle(color: AppTheme.textLight),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '+1',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, LoyaltyCard card) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer la carte ?'),
        content: Text(
          'Voulez-vous vraiment supprimer la carte de ${card.storeName} ?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              context.read<LoyaltyCardProvider>().removeCard(card.id);
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}