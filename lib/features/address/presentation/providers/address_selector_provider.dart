import 'package:almasar_alamithil/core/models/provider_structure_model.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:flutter/material.dart';

class AddressSelectorProvider extends ChangeNotifier
    implements SelectedProviderModel<AddressEntity> {
  @override
  AddressEntity? selectedEntity;

  @override
  bool isSelected(AddressEntity entity) => selectedEntity?.id == entity.id;

  @override
  Future<dynamic> onSelect(AddressEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }
}
