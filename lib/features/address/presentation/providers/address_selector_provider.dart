import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:flutter/material.dart';

class AddressSelectorProvider extends ChangeNotifier {
  AddressEntity? selectedEntity;

  bool isSelected(AddressEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(AddressEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }
}
