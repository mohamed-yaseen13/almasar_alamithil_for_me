import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/delivery_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DeliveryProvider extends ChangeNotifier {
  DeliveryEntity? selectedEntity;
  DeliveryProvider(){
    selectedEntity = list.first;
  }

  bool isSelected(DeliveryEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(DeliveryEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }

  List<DeliveryEntity> list = [
    DeliveryEntity(id: 0, icon: AppImages.deliveryIcon, name: 'delivery'),
    DeliveryEntity(id: 1, icon: AppImages.branchIcon, name: 'branch'),
  ];

  List<DeliveryEntity> list2 = [
    DeliveryEntity(id: 0, icon: AppImages.deliveryIcon, name: 'delivery'),
  ];

  static bool get isStationSelected =>
      Constants.globalContext()
          .read<StationSelectorProvider>()
          .selectedEntity !=
      null;
}
