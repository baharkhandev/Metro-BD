import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../widgets/fare_panel.dart';
import '../widgets/nfc_connect_panel.dart';
import '../widgets/schedule_panel.dart';
import '../widgets/atm_panel.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Metro MRT & Rapid Pass"),
        backgroundColor: AppColors.primaryGreen,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SizedBox(height: 10),
              NFCConnectPanel(),
              SizedBox(height: 10),
              FarePanel(),
              SizedBox(height: 10),
              SchedulePanel(),
              SizedBox(height: 10),
              ATMPanel(),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
