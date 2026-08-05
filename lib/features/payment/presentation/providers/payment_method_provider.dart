import 'dart:io';

import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/payment/domain/entities/payment_method_entity.dart';
import 'package:almasar_alamithil/features/settings/domain/entities/settings_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentMethodProvider extends ChangeNotifier{

  PaymentMethodProvider(){
    selectedEntity = PaymentMethodEntity(id: 0, icon: AppImages.apple, name: 'apple_pay',key: 'apple',width: 35.w);
  }



  bool get isApplePay => selectedEntity?.key=='apple';

  List<PaymentMethodEntity> list(bool isWallet,SettingsEntity settings) {

    return [
      if(Platform.isIOS&&settings.activeApplePay)PaymentMethodEntity(id: 0, icon: AppImages.apple, name: 'apple_pay',key: 'apple',width: 35.w),
      // if(Platform.isAndroid)PaymentMethodEntity(id: 1, icon: AppImages.samsungPayIcon, name: 'samsung_pay', key: 'samsung'),
      PaymentMethodEntity(id: 2, icon: AppImages.mada, name: 'mada',key: 'mada',width: 35.w),
      if(settings.activeStc)PaymentMethodEntity(id: 3, icon: AppImages.stc, name: 'stc',key: 'stc',width: 30.w),
      PaymentMethodEntity(id: 4, icon: AppImages.visa, name: 'visa',key: 'card',width: 40.w),
      if(!isWallet&&settings.activeTabby)PaymentMethodEntity(id: 5, icon: AppImages.tabby, name: 'tabby',key: 'tabby',width: 40.w),
      if(!isWallet&&settings.activeTamara)PaymentMethodEntity(id: 6, icon: AppImages.tamara, name: 'tamara',key: 'tamara',width: 40.w),
      if(!isWallet)PaymentMethodEntity(id: 7, icon: AppImages.wallet, name: 'wallet',key: 'wallet',width: 25.w),
    ];
  }


  PaymentMethodEntity? selectedEntity;


  bool isSelected(PaymentMethodEntity entity) =>
      selectedEntity?.name == entity.name;


  Future<dynamic> onSelect(PaymentMethodEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }




}
