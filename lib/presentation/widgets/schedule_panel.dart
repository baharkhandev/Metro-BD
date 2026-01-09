import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class SchedulePanel extends StatelessWidget {
  const SchedulePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.schedule, color: AppColors.accentRed),
                const SizedBox(width: 8),
                Text(
                  "Last Train",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTimeRow("Uttara North", "10:40 PM"),
            _buildTimeRow("Agargaon", "10:55 PM"),
            _buildTimeRow("Motijheel", "11:10 PM"),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeRow(String station, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(station, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(time, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
