import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../features/providers.dart';

class SchedulePage extends ConsumerWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheduleAsync = ref.watch(scheduleProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Train Schedule")),
      body: scheduleAsync.when(
        data: (routes) {
          if (routes.isEmpty)
            return const Center(child: Text("No schedule available"));

          return DefaultTabController(
            length: routes.length,
            child: Column(
              children: [
                Container(
                  color: AppColors.primaryGreen,
                  child: TabBar(
                    indicatorColor: Colors.white,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white70,
                    tabs: routes.map((e) => Tab(text: e.direction)).toList(),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: routes.map((route) {
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: route.stations.length,
                        itemBuilder: (context, index) {
                          final item = route.stations[index];
                          final isEven = index % 2 == 0;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            decoration: BoxDecoration(
                              color: isEven ? Colors.white : Colors.grey[50],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 4),
                              leading: CircleAvatar(
                                backgroundColor:
                                    AppColors.primaryGreen.withOpacity(0.1),
                                child: Text("${index + 1}",
                                    style: const TextStyle(
                                        color: AppColors.primaryGreen,
                                        fontWeight: FontWeight.bold)),
                              ),
                              title: Text(item.station,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.accentRed.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(item.lastTrain,
                                    style: const TextStyle(
                                        color: AppColors.accentRed,
                                        fontWeight: FontWeight.bold)),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          );
        },
        error: (e, s) => Center(child: Text("Error: $e")),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
