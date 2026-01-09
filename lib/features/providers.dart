import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/metro_repository.dart';
import '../data/models/station_model.dart';
import '../data/models/fare_model.dart';
import '../data/models/card_model.dart';
import '../data/models/schedule_model.dart';

// Repository Provider
final metroRepositoryProvider =
    Provider<MetroRepository>((ref) => MetroRepository());

// Data Providers
final stationsProvider = FutureProvider<List<StationModel>>((ref) async {
  return ref.watch(metroRepositoryProvider).getStations();
});

final faresProvider = FutureProvider<List<FareModel>>((ref) async {
  return ref.watch(metroRepositoryProvider).getFares();
});

final cardProvider = FutureProvider<CardModel?>((ref) async {
  return ref.watch(metroRepositoryProvider).getCardDetails();
});

final scheduleProvider = FutureProvider<List<RouteScheduleModel>>((ref) async {
  return ref.watch(metroRepositoryProvider).getTrainSchedule();
});

// App State Providers
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);
final selectedFromStationProvider = StateProvider<String?>((ref) => null);
final selectedToStationProvider = StateProvider<String?>((ref) => null);
final selectedCardTypeProvider = StateProvider<String>(
    (ref) => 'Normal Ticket'); // Normal, MRT Pass, Rapid Pass

// Derived Logic
final calculatedFareProvider = Provider.autoDispose<double>((ref) {
  final from = ref.watch(selectedFromStationProvider);
  final to = ref.watch(selectedToStationProvider);
  final faresAsync = ref.watch(faresProvider);

  if (from == null || to == null) return 0.0;
  if (from == to) return 0.0;

  return faresAsync.maybeWhen(
    data: (fares) {
      final fare = fares.firstWhere(
        (f) =>
            (f.fromStation == from && f.toStation == to) ||
            (f.fromStation == to && f.toStation == from),
        orElse: () => FareModel(fromStation: '', toStation: '', amount: 0),
      );
      return fare.amount;
    },
    orElse: () => 0.0,
  );
});

final remainingBalanceProvider = Provider.autoDispose<double?>((ref) {
  final cardType = ref.watch(selectedCardTypeProvider);
  final fare = ref.watch(calculatedFareProvider);
  final cardAsync = ref.watch(cardProvider);

  return cardAsync.maybeWhen(
    data: (card) {
      if (card == null) return null;
      if (fare > 0) {
        return card.balance - fare;
      }
      return card.balance;
    },
    orElse: () => null,
  );
});
