import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class NFCConnectPanel extends StatelessWidget {
  const NFCConnectPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      color: AppColors.primaryGreen,
      child: InkWell(
        onTap: () {
          // Navigate or Scan action
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: const [
              Icon(Icons.nfc, size: 64, color: Colors.white),
              SizedBox(height: 12),
              Text(
                "Tap to Scan Card",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Check Balance & History",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
