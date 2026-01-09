class StationModel {
  final String name;
  final String? lastTrainTime;

  StationModel({required this.name, this.lastTrainTime});

  factory StationModel.fromJson(Map<String, dynamic> json) {
    return StationModel(
      name: json['station'] as String,
      lastTrainTime: json['lastTrain'] as String?,
    );
  }
}
