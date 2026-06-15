// lib/widgets/points_progress.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class PointsProgress extends StatelessWidget {
  final int currentPoints;
  final int totalPoints;
  final String label;

  const PointsProgress({
    super.key,
    required this.currentPoints,
    required this.totalPoints,
    this.label = 'points',
  });

  double get progress => currentPoints / totalPoints;
  bool get isComplete => currentPoints >= totalPoints;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progression',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: isComplete
                    ? Colors.green.shade50
                    : AppTheme.primaryOrange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$currentPoints / $totalPoints $label',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isComplete ? Colors.green : AppTheme.primaryOrange,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(
              isComplete ? Colors.green : AppTheme.primaryOrange,
            ),
          ),
        ),
        if (isComplete) ...[
          const SizedBox(height: 8),
          const Row(
            children: [
              Icon(Icons.celebration, color: Colors.green, size: 18),
              SizedBox(width: 6),
              Text(
                'Récompense disponible !',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}