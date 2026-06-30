import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/material.dart';

class StationProvider extends ChangeNotifier {
  List<StationEntity> stationsList = [
    StationEntity(name: 'station1', id: 0),
    StationEntity(name: 'station2', id: 1),
    StationEntity(name: 'station3', id: 2),
    StationEntity(name: 'station4', id: 3),
  ];

  List<StationEntity> planesList = [
    StationEntity(name: 'plane1', id: 4),
    StationEntity(name: 'plane2', id: 5),
    StationEntity(name: 'plane3', id: 6),
    StationEntity(name: 'plane4', id: 7),
  ];

  bool isAirport = false;

  void rebuild() {
    notifyListeners();
  }
}
