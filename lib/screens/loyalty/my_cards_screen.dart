// lib/screens/loyalty/my_cards_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/loyalty_card_provider.dart';
import '../../models/loyalty_card.dart';
import '../../theme.dart';

class MyCardsScreen extends StatelessWidget {
  const MyCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes cartes de fidélité'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () {
              Navigator.pushNamed(context, '/scanner');
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.pushNamed(context, '/account');
            },
          ),
        ],
      ),
      body: Consumer<LoyaltyCardProvider>(
        builder: (context, provider, _) {
          if (provider.cards.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.card_giftcard,
                    size: 80,
                    color: AppTheme.textLight,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Aucune carte de fidélité',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppTheme.textLight,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Scannez un QR code de commerçant\npour commencer !',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textLight),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.cards.length,
            itemBuilder: (context, index) {
              final card = provider.cards[index];
              return _LoyaltyCardWidget(card: card);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/scanner');
        },
        backgroundColor: AppTheme.primaryOrange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _LoyaltyCardWidget extends StatelessWidget {
  final LoyaltyCard card;

  const _LoyaltyCardWidget({required this.card});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/card-detail',
            arguments: card.id,
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête avec logo et nom du magasin
              Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        card.storeLogo,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card.storeName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          card.cardType == CardType.stamp
                              ? 'Carte à tampons'
                              : 'Carte à points',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Points
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: card.isComplete
                          ? Colors.green.shade50
                          : AppTheme.primaryOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${card.currentPoints}/${card.totalPointsNeeded}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: card.isComplete
                            ? Colors.green
                            : AppTheme.primaryOrange,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Barre de progression
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: card.progress,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    card.isComplete ? Colors.green : AppTheme.primaryOrange,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Texte de progression
              Text(
                card.isComplete
                    ? '🎉 Récompense disponible !'
                    : 'Encore ${card.totalPointsNeeded - card.currentPoints} ${card.cardType == CardType.stamp ? 'tampons' : 'points'}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: card.isComplete ? Colors.green : AppTheme.textLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}