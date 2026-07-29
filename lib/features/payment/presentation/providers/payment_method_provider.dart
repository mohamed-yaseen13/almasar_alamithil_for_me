import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';
import 'package:flutter/material.dart';

class PaymentMethodProvider extends ChangeNotifier {
  List<PaymentMethodEntity> list = [
    // PaymentMethodEntity(id: 0, icon: AppImages.applePayIcon, name: 'apple_pay'),
    // PaymentMethodEntity(
    //   id: 1,
    //   icon: AppImages.samsungPayIcon,
    //   name: 'samsung_pay',
    // ),
    PaymentMethodEntity(id: 2, icon: AppImages.creditPayIcon, name: 'online'),
    // PaymentMethodEntity(id: 3, icon: AppImages.tabiPayIcon, name: 'tabi_pay'),
    // PaymentMethodEntity(id: 4, icon: AppImages.tamaraPayIcon, name: 'tamara'),
    PaymentMethodEntity(id: 5, icon: AppImages.walletIcon, name: 'wallet'),
  ];

  PaymentMethodEntity? selectedEntity;

  bool isSelected(PaymentMethodEntity entity) =>
      selectedEntity?.id == entity.id;

  Future<dynamic> onSelect(PaymentMethodEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }
}
