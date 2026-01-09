import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../features/providers.dart';
import '../../core/utils/formatters.dart';
import 'settings_page.dart';

class ScanPage extends ConsumerStatefulWidget {
  const ScanPage({super.key});

  @override
  ConsumerState<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends ConsumerState<ScanPage> {
  bool _showData = false;

  void _onScanTap() async {
    // Determine logic: Simulate scan by showing the mock data after a delay
    // In a real app we would start NFC session.
    // Provider already has the mock data mostly ready.
    setState(() {
      _showData = false; // Reset to simulate new scan
    });

    // Simulate loading
    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()));

    await Future.delayed(const Duration(seconds: 1, milliseconds: 500));
    if (mounted) {
      Navigator.pop(context); // Close dialog
      setState(() {
        _showData = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardAsync = ref.watch(cardProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Card"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SettingsPage()));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 4, // Top/Center Area
            child: Center(
              child: GestureDetector(
                onTap: _onScanTap,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: AppColors.primaryGreen.withOpacity(0.4),
                          blurRadius: 25,
                          spreadRadius: 8)
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.nfc, size: 80, color: Colors.white),
                      SizedBox(height: 10),
                      Text("TAP TO SCAN",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_showData)
            Expanded(
              flex: 5, // Bottom Area
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                  boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                ),
                child: cardAsync.when(
                  data: (card) {
                    if (card == null) return const Text("Read Error");
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Card Balance",
                                    style: TextStyle(fontSize: 14)),
                                Text("৳${card.balance.toInt()}",
                                    style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryGreen)),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20)),
                              child: Text(card.cardNumber,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Text("Transaction History",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            itemCount: card.history.length,
                            itemBuilder: (context, index) {
                              final txn = card.history[index];
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const CircleAvatar(
                                  backgroundColor: AppColors.primaryGreen,
                                  child: Icon(Icons.train,
                                      color: Colors.white, size: 20),
                                ),
                                title: Text(txn.station,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                subtitle: Text(Formatters.formatDate(txn.date)),
                                trailing: Text("- ৳${txn.fare.toInt()}",
                                    style: const TextStyle(
                                        color: AppColors.accentRed,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16)),
                              );
                            },
                          ),
                        )
                      ],
                    );
                  },
                  error: (e, s) => Text("Error: $e"),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
