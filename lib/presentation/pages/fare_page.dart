import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../features/providers.dart';
import '../../core/utils/formatters.dart';

class FarePage extends ConsumerWidget {
  const FarePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stationsAsync = ref.watch(stationsProvider);
    final selectedFrom = ref.watch(selectedFromStationProvider);
    final selectedTo = ref.watch(selectedToStationProvider);
    final cardType = ref.watch(selectedCardTypeProvider);
    final fare = ref.watch(calculatedFareProvider);
    final remaining = ref.watch(remainingBalanceProvider);

    // For ticket type "Normal Ticket", maybe we don't show remaining balance or we show "Cash"?
    // But since the provider returns the remaining mock card balance, we will display it if it's not null.

    return Scaffold(
      appBar: AppBar(title: const Text("Fare Calculator")),
      body: stationsAsync.when(
        data: (stations) {
          final stationNames = stations.map((e) => e.name).toList();
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildDropdown(
                    context,
                    "From Station",
                    selectedFrom,
                    stationNames,
                    (val) => ref
                        .read(selectedFromStationProvider.notifier)
                        .state = val),
                const SizedBox(height: 16),
                _buildDropdown(
                    context,
                    "To Station",
                    selectedTo,
                    stationNames.where((s) => s != selectedFrom).toList(),
                    (val) => ref
                        .read(selectedToStationProvider.notifier)
                        .state = val),
                const SizedBox(height: 24),
                const Text("Select Ticket Type",
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  children:
                      ["Normal Ticket", "MRT Pass", "Rapid Pass"].map((type) {
                    final isSelected = cardType == type;
                    return ChoiceChip(
                      label: Text(type),
                      selected: isSelected,
                      onSelected: (val) {
                        ref.read(selectedCardTypeProvider.notifier).state =
                            type;
                      },
                      selectedColor: AppColors.primaryGreen,
                      labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),

                // Result Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Text("Total Fare",
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        Text("৳${fare.toInt()}",
                            style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryGreen)),
                        const Divider(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Current Balance:"),
                            // We can fetch the mock balance directly or via a provider if we assume the user is "logged in" with that card
                            // mocking 520 as per prompt example history start or 480 as per new data
                            // The provider uses the mock data which is 480.
                            Consumer(builder: (context, ref, _) {
                              return ref.watch(cardProvider).maybeWhen(
                                    data: (c) => Text(
                                        "৳${c?.balance.toInt() ?? 0}",
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    orElse: () => const Text("৳--"),
                                  );
                            })
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Remaining Balance:"),
                            Text("৳${remaining?.toInt() ?? '--'}",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: (remaining ?? 0) < 0
                                        ? Colors.red
                                        : Colors.black)),
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          );
        },
        error: (err, stack) => Center(child: Text("Error: $err")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildDropdown(BuildContext context, String label, String? value,
      List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: value,
              hint: Text("Select $label"),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
