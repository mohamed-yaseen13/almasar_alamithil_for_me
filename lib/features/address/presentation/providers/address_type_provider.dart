import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_type_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_operations.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
      // await bottomSheetDialog(AddressTypeBottomSheetWidget());
      Constants.globalContext().read<AddressProvider>().initInputs2();
    }
  }

  void initAddressType() {
    selectedEntity = list[list.length - 1];
  }
}
