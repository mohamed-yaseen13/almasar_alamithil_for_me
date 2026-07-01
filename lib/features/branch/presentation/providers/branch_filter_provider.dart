import 'package:almasar_alamithil/features/branch/domain/entities/branch_filter_entity.dart';
import 'package:flutter/material.dart';

class BranchFilterProvider extends ChangeNotifier {
  List<BranchFilterEntity> filters = [
    BranchFilterEntity(id: 0, name: 'all'),
    BranchFilterEntity(id: 1, name: 'riyadh'),
    BranchFilterEntity(id: 2, name: 'jeddah'),
    BranchFilterEntity(id: 3, name: 'dammam'),
  ];

  BranchFilterEntity? selectedEntity;

  bool isSelected(BranchFilterEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(BranchFilterEntity entity) async {
    selectedEntity = entity;
    // update the branches list
    notifyListeners();
  }
}
