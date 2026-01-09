import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class FarePanel extends StatelessWidget {
  const FarePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      // color: AppColors.lightSurface, // Removed as it conflicts with potential manual card setting vs theme
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.directions_subway, color: AppColors.primaryGreen),
                const SizedBox(width: 8),
                Text(
                  "Metro Fare",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Mock Display
            _buildFareRow("Uttara North", "Motijheel", "100"),
            _buildFareRow("Agargaon", "Motijheel", "40"),
          ],
        ),
      ),
    );
  }

  Widget _buildFareRow(String from, String to, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              "$from ➝ $to",
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "৳$price",
              style: const TextStyle(
                color: AppColors.primaryGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
