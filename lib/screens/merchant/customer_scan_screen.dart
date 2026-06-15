// lib/screens/merchant/customer_scan_screen.dart
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../theme.dart';

class CustomerScanScreen extends StatefulWidget {
  const CustomerScanScreen({super.key});

  @override
  State<CustomerScanScreen> createState() => _CustomerScanScreenState();
}

class _CustomerScanScreenState extends State<CustomerScanScreen> {
  final MobileScannerController _controller = MobileScannerController();
  bool _hasScanned = false;
  String _customerName = '';
  int _pointsToAdd = 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_hasScanned) return;

    final barcode = capture.barcodes.firstOrNull;
    if (barcode != null && barcode.rawValue != null) {
      setState(() {
        _hasScanned = true;
        _customerName = 'Client ${barcode.rawValue!.substring(0, 6)}';
      });
      _controller.stop();
    }
  }

  void _addPoints() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ $_pointsToAdd points ajoutés pour $_customerName'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.pop(context);
  }

  void _rescan() {
    setState(() {
      _hasScanned = false;
      _customerName = '';
      _pointsToAdd = 1;
    });
    _controller.start();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scanner un client'),
        actions: [
          if (_hasScanned)
            TextButton(
              onPressed: _rescan,
              child: const Text('Rescanner', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: _hasScanned ? _buildPointsView() : _buildScannerView(),
    );
  }

  Widget _buildScannerView() {
    return Stack(
      children: [
        MobileScanner(
          controller: _controller,
          onDetect: _onDetect,
        ),
        Center(
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.primaryOrange, width: 3),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        const Positioned(
          bottom: 40,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              'Scannez le QR code du client',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPointsView() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, size: 80, color: Colors.green),
          const SizedBox(height: 16),
          const Text(
            'Client trouvé !',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _customerName,
            style: const TextStyle(fontSize: 18, color: AppTheme.textLight),
          ),
          const SizedBox(height: 32),

          // Sélecteur de points
          const Text('Nombre de points à ajouter',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _pointButton(-1),
              const SizedBox(width: 20),
              Text('$_pointsToAdd',
                  style: const TextStyle(
                      fontSize: 36, fontWeight: FontWeight.bold,
                      color: AppTheme.primaryOrange)),
              const SizedBox(width: 20),
              _pointButton(1),
            ],
          ),
          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _addPoints,
              child: Text('Valider +$_pointsToAdd points'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pointButton(int delta) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _pointsToAdd = (_pointsToAdd + delta).clamp(1, 10);
        });
      },
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: AppTheme.primaryOrange,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(delta > 0 ? Icons.add : Icons.remove,
            color: Colors.white, size: 28),
      ),
    );
  }
}