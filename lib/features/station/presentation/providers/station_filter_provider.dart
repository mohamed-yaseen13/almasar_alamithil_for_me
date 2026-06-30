import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/station/domain/entities/filter_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StationFilterProvider extends ChangeNotifier {
  List<FilterEntity> filters = [
    FilterEntity(id: 1, name: 'stations', icon: AppImages.filterStationIcon),
    FilterEntity(id: 2, name: 'airports', icon: AppImages.filterPlaneIcon),
  ];

  FilterEntity? selectedEntity;

  bool isSelected(FilterEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(FilterEntity entity) async {
    selectedEntity = entity;

    Constants.globalContext().read<StationProvider>().isAirport =
        selectedEntity!.id == 2;
    Constants.globalContext().read<StationProvider>().rebuild();

    notifyListeners();
  }
}
