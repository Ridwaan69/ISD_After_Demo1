import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScanScreen extends StatefulWidget {
  const QRScanScreen({super.key});

  @override
  State<QRScanScreen> createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen> {
  bool _handled = false;

  String? _extractTableCode(String raw) {
    // Expected: "table_1" (case-insensitive)
    final v = raw.trim();
    final lower = v.toLowerCase();
    if (lower.startsWith('table_') && lower.length > 'table_'.length) {
      return lower; // store as "table_1"
    }
    return null;
  }

  void _showInvalid(BuildContext context, String raw) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Invalid QR: "$raw" (expected like table_1)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Table QR')),
      body: MobileScanner(
        onDetect: (capture) {
          if (_handled) return;
          final barcodes = capture.barcodes;
          if (barcodes.isEmpty) return;

          final raw = barcodes.first.rawValue;
          if (raw == null || raw.trim().isEmpty) return;

          final tableCode = _extractTableCode(raw);
          if (tableCode == null) {
            _showInvalid(context, raw);
            return;
          }

          _handled = true;

          // Return scanned tableCode to previous screen
          Navigator.pop(context, tableCode);
        },
      ),
    );
  }
}
