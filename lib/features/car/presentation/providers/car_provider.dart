import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';

class CarProvider extends ChangeNotifier {
  List<CarEntity> list1 = [
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: 'بي إم دبليو الفئة 7',
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
  ];

  List<CarEntity> list2 = [
    CarEntity(
      image: AppImages.car3,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car4,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car5,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car6,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
  ];
}
