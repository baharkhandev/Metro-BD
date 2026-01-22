import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/station_model.dart';
import '../models/fare_model.dart';
import '../models/card_model.dart';
import '../models/schedule_model.dart';

class MetroRepository {
  Future<List<StationModel>> getStations() async {
    final String response =
        await rootBundle.loadString('assets/data/stations.json');
    final List<dynamic> data = json.decode(response);
    return data.map((e) => StationModel(name: e)).toList();
  }

  Future<List<FareModel>> getFares() async {
    final String response =
        await rootBundle.loadString('assets/data/fares.json');
    final Map<String, dynamic> data = json.decode(response);
    List<FareModel> fares = [];
    data.forEach((key, value) {
      final parts = key.split('-');
      if (parts.length == 2) {
        fares.add(FareModel(
          fromStation: parts[0],
          toStation: parts[1],
          amount: (value as num).toDouble(),
        ));
      }
    });
    return fares;
  }

  Future<CardModel?> getCardDetails() async {
    final String response =
        await rootBundle.loadString('assets/data/cards.json');
    final data = json.decode(response);

    List<TransactionModel> history = (data['history'] as List).map((e) {
      return TransactionModel(
        date: DateTime.parse(e['date']),
        station: e['station'],
        fare: (e['fare'] as num).toDouble(),
      );
    }).toList();

    return CardModel(
      cardNumber: data['cardNo'],
      balance: (data['balance'] as num).toDouble(),
      history: history,
    );
  }

  Future<List<RouteScheduleModel>> getTrainSchedule() async {
    final String response =
        await rootBundle.loadString('assets/data/train_schedule.json');
    final Map<String, dynamic> data = json.decode(response);

    List<RouteScheduleModel> routes = [];

    if (data.containsKey('uttara_to_motijheel')) {
      final list = (data['uttara_to_motijheel'] as List)
          .map((e) => StationScheduleModel.fromJson(e))
          .toList();
      routes.add(
          RouteScheduleModel(direction: "Uttara ➝ Motijheel", stations: list));
    }

    if (data.containsKey('motijheel_to_uttara')) {
      final list = (data['motijheel_to_uttara'] as List)
          .map((e) => StationScheduleModel.fromJson(e))
          .toList();
      routes.add(
          RouteScheduleModel(direction: "Motijheel ➝ Uttara", stations: list));
    }

    return routes;
  }

  Future<List<String>> getATMs(String stationName) async {
    final String response =
        await rootBundle.loadString('assets/data/atms.json');
    final Map<String, dynamic> data = json.decode(response);

    if (data.containsKey(stationName)) {
      return List<String>.from(data[stationName]);
    } else {
      return [];
    }
  }
}
