import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/material.dart';

class StationProvider extends ChangeNotifier {
  List<StationEntity> stationsList = [
    StationEntity(icon: AppImages.stationIcon, name: 'station1', id: 0),
    StationEntity(icon: AppImages.stationIcon, name: 'station2', id: 1),
    StationEntity(icon: AppImages.stationIcon, name: 'station3', id: 2),
    StationEntity(icon: AppImages.stationIcon, name: 'station4', id: 3),
  ];

  List<StationEntity> planesList = [
    StationEntity(icon: AppImages.planeIcon, name: 'plane1', id: 4),
    StationEntity(icon: AppImages.planeIcon, name: 'plane2', id: 5),
    StationEntity(icon: AppImages.planeIcon, name: 'plane3', id: 6),
    StationEntity(icon: AppImages.planeIcon, name: 'plane4', id: 7),
  ];

  bool isAirport = false;

  StationEntity? selectedEntity;

  bool isSelected(StationEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(StationEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }

  void rebuild() {
    notifyListeners();
  }
}
