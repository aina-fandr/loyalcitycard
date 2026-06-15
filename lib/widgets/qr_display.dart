// lib/widgets/qr_display.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class QrDisplay extends StatelessWidget {
  final String cardId;
  final String storeName;

  const QrDisplay({
    super.key,
    required this.cardId,
    required this.storeName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            storeName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Présentez ce code au commerçant',
            style: TextStyle(color: AppTheme.textLight, fontSize: 14),
          ),
          const SizedBox(height: 20),
          // QR code simulé
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(16),
            ),
            child: CustomPaint(
              painter: _QrCodePainter(cardId: cardId),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'ID: ${cardId.substring(0, 8)}...',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontFamily: 'monospace',
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QrCodePainter extends CustomPainter {
  final String cardId;

  _QrCodePainter({required this.cardId});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final random = cardId.hashCode;
    
    // Dessiner un motif QR code simulé
    for (int i = 0; i < 12; i++) {
      for (int j = 0; j < 12; j++) {
        if ((i * j + random) % 3 != 0) {
          final rect = Rect.fromLTWH(
            i * size.width / 12 + 4,
            j * size.height / 12 + 4,
            size.width / 12 - 8,
            size.height / 12 - 8,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, const Radius.circular(2)),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}