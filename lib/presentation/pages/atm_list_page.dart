import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../features/providers.dart';
import 'atm_details_page.dart';

class ATMListPage extends ConsumerWidget {
  const ATMListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stationsAsync = ref.watch(stationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("ATM Services"),
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
      ),
      body: stationsAsync.when(
        data: (stations) {
          return ListView.builder(
            itemCount: stations.length,
            padding: const EdgeInsets.all(16),
            itemBuilder: (context, index) {
              final station = stations[index];
              return Card(
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
                    child: Icon(
                      Icons.account_balance,
                      color: AppColors.primaryGreen,
                    ),
                  ),
                  title: Text(
                    station.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => _showATMsDialog(context, ref, station.name),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
      ),
    );
  }

  void _showATMsDialog(
      BuildContext context, WidgetRef ref, String stationName) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final atms = await ref.read(metroRepositoryProvider).getATMs(stationName);
      if (context.mounted) {
        Navigator.pop(context); // Dismiss loading
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ATMDetailsPage(
              stationName: stationName,
              atms: atms,
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Dismiss loading
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error fetching ATMs: $e")),
        );
      }
    }
  }
}
