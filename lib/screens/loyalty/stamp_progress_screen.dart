// lib/screens/loyalty/stamp_progress_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/loyalty_card_provider.dart';
import '../../widgets/stamp_card.dart';

class StampProgressScreen extends StatefulWidget {
  final String cardId;

  const StampProgressScreen({super.key, required this.cardId});

  @override
  State<StampProgressScreen> createState() => _StampProgressScreenState();
}

class _StampProgressScreenState extends State<StampProgressScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final card = context
        .watch<LoyaltyCardProvider>()
        .getCardById(widget.cardId);

    if (card == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Carte introuvable')),
        body: const Center(child: Text('Cette carte n\'existe plus')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(card.storeName),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: StampCard(
              currentStamps: card.currentPoints,
              totalStamps: card.totalPointsNeeded,
              storeName: card.storeName,
            ),
          ),
        ),
      ),
    );
  }
}