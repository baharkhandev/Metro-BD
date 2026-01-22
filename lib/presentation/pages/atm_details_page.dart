import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class ATMDetailsPage extends StatelessWidget {
  final String stationName;
  final List<String> atms;

  const ATMDetailsPage({
    super.key,
    required this.stationName,
    required this.atms,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$stationName ATMs"),
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
      ),
      body: atms.isEmpty
          ? const Center(child: Text("No ATMs found for this station."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: atms.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const Icon(Icons.account_balance,
                        color: AppColors.primaryGreen, size: 30),
                    title: Text(
                      atms[index],
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
