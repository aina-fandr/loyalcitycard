// lib/screens/scanner/points_validation_screen.dart
import 'package:flutter/material.dart';
import '../../theme.dart';

class PointsValidationScreen extends StatefulWidget {
  const PointsValidationScreen({super.key});

  @override
  State<PointsValidationScreen> createState() =>
      _PointsValidationScreenState();
}

class _PointsValidationScreenState extends State<PointsValidationScreen> {
  bool _isValidating = false;
  bool _isSuccess = false;

  void _validate() {
    setState(() => _isValidating = true);
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _isValidating = false;
        _isSuccess = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validation de points')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isValidating) ...[
                const SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: AppTheme.primaryOrange,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Validation en cours...',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppTheme.textLight,
                  ),
                ),
              ] else if (_isSuccess) ...[
                const Icon(
                  Icons.check_circle,
                  size: 100,
                  color: Colors.green,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Points validés !',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '+1 point ajouté',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.textLight,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Terminer'),
                ),
              ] else ...[
                const Icon(
                  Icons.touch_app,
                  size: 100,
                  color: AppTheme.primaryOrange,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Appuyez pour valider',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _validate,
                  child: const Text('Valider les points'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}