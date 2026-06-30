import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/order/domain/entities/create_order_page/delivery_entity.dart';
import 'package:flutter/material.dart';

class DeliveryProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  DeliveryEntity? selectedEntity;

  bool isSelected(DeliveryEntity entity) => selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(DeliveryEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }

  List<DeliveryEntity> list = [
    DeliveryEntity(id: 0, icon: AppImages.deliveryIcon, name: 'delivery'),
    DeliveryEntity(id: 1, icon: AppImages.branchIcon, name: 'branch'),
  ];
}
