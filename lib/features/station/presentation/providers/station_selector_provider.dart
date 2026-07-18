import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StationSelectorProvider extends ChangeNotifier {
  StationEntity? selectedEntity;

  bool isSelected(StationEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(StationEntity entity) async {
    selectedEntity = entity;
    Constants.globalContext().read<AddressSelectorProvider>().reset();
    Constants.globalContext().read<BranchSelectorProvider>().reset();
    notifyListeners();
  }
}
