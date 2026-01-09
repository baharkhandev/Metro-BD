class StationScheduleModel {
  final String station;
  final String lastTrain;

  StationScheduleModel({required this.station, required this.lastTrain});

  factory StationScheduleModel.fromJson(Map<String, dynamic> json) {
    return StationScheduleModel(
      station: json['station'],
      lastTrain: json['last_train'],
    );
  }
}

class RouteScheduleModel {
  final String direction;
  final List<StationScheduleModel> stations;

  RouteScheduleModel({required this.direction, required this.stations});
}
