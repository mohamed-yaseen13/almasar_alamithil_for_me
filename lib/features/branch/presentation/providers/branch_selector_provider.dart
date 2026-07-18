import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';

class BranchSelectorProvider extends ChangeNotifier {
  BranchEntity? selectedEntity;

  bool isSelected(BranchEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(BranchEntity entity) async {
    selectedEntity = entity;
    Constants.globalContext().read<AddressSelectorProvider>().reset();
    Constants.globalContext().read<DeliveryProvider>().selectedEntity =
        Constants.globalContext().read<DeliveryProvider>().list[1];
    Constants.globalContext().read<CreateOrderProvider>().rebuild();
    notifyListeners();
  }

  void reset() {
    selectedEntity = null;
  }
}
