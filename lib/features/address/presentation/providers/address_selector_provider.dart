import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddressSelectorProvider extends ChangeNotifier {
  AddressEntity? selectedEntity;

  bool isSelected(AddressEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(AddressEntity entity) async {
    selectedEntity = entity;
    Constants.globalContext().read<DeliveryProvider>().selectedEntity =
        Constants.globalContext().read<DeliveryProvider>().list[0];
    notifyListeners();
  }

  void reset() {
    selectedEntity = null;
  }
}
