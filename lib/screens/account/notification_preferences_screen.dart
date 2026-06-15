// lib/screens/account/notification_preferences_screen.dart
import 'package:flutter/material.dart';
import '../../theme.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  bool _newRewards = true;
  bool _pointsAdded = true;
  bool _promotions = false;
  bool _expiryReminder = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Préférences de notification',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Gérez les notifications que vous souhaitez recevoir',
            style: TextStyle(color: AppTheme.textLight),
          ),
          const SizedBox(height: 24),
          _buildSwitchTile(
            'Nouvelles récompenses',
            'Soyez informé quand un commerçant ajoute une récompense',
            Icons.card_giftcard,
            _newRewards,
            (value) => setState(() => _newRewards = value),
          ),
          _buildSwitchTile(
            'Points ajoutés',
            'Recevez une notification quand vous gagnez des points',
            Icons.stars,
            _pointsAdded,
            (value) => setState(() => _pointsAdded = value),
          ),
          _buildSwitchTile(
            'Promotions',
            'Offres spéciales et promotions des commerçants',
            Icons.local_offer,
            _promotions,
            (value) => setState(() => _promotions = value),
          ),
          _buildSwitchTile(
            'Expiration des points',
            'Rappel avant l\'expiration de vos points',
            Icons.timer,
            _expiryReminder,
            (value) => setState(() => _expiryReminder = value),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: SwitchListTile(
        secondary: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTheme.primaryOrange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppTheme.primaryOrange),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppTheme.primaryOrange,
      ),
    );
  }
}