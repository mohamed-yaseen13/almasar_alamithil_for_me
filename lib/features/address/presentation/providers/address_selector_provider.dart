import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_selector_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/create_order_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/delivery_provider.dart';
import 'package:almasar_alamithil/features/order/presentation/providers/create_order/rent_period_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddressSelectorProvider extends ChangeNotifier {
  AddressEntity? selectedEntity;

  bool isSelected(AddressEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(AddressEntity entity) async {
    selectedEntity = entity;
    Constants.globalContext().read<BranchSelectorProvider>().reset();
    Constants.globalContext().read<DeliveryProvider>().selectedEntity =
        Constants.globalContext().read<DeliveryProvider>().list[0];
    Constants.globalContext().read<CreateOrderProvider>().rebuild();
    if (Constants.globalContext().read<RentPeriodProvider>().selectedPeriod !=
        null) {
      Constants.globalContext().read<CreateOrderProvider>().calculatePrices();
    }
    notifyListeners();
  }

  void reset() {
    selectedEntity = null;
  }
}
