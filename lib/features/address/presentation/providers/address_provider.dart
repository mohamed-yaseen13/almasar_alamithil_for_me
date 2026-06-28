import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:flutter/material.dart';

class AddressProvider extends ChangeNotifier {
  List<AddressEntity> list = [
    AddressEntity(
      id: 0,
      title: 'home',
      subTitle: 'address',
      icon: AppImages.homeIcon,
    ),
    AddressEntity(
      id: 1,
      title: 'work',
      subTitle: 'address',
      icon: AppImages.workIcon,
    ),
    AddressEntity(
      id: 2,
      title: 'club',
      subTitle: 'address',
      icon: AppImages.clubIcon,
    ),
  ];
}
