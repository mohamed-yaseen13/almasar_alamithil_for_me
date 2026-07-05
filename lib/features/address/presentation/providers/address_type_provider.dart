import 'package:almasar_alamithil/core/dialog/bottom_sheet_dialog.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_type_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_type_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';

class AddressTypeProvider extends ChangeNotifier {
  List<AddressTypeEntity> list = [
    AddressTypeEntity(id: 0, name: 'المنزل'),
    AddressTypeEntity(id: 1, name: 'العمل'),
    AddressTypeEntity(id: 2, name: 'النادي'),
    AddressTypeEntity(id: 3, name: 'add'),
  ];

  AddressTypeEntity? selectedEntity;

  bool isSelected(AddressTypeEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(AddressTypeEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
    if (entity.id == list.length - 1) {
      await bottomSheetDialog(AddressTypeBottomSheetWidget());
    }
  }

  void initAddressType() {
    selectedEntity = list[list.length - 1];
  }
}
