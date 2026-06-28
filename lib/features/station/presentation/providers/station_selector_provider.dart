import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/material.dart';

class StationSelectorProvider extends ChangeNotifier {
  StationEntity? selectedEntity;

  bool isSelected(StationEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(StationEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }
}
