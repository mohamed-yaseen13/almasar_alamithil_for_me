import 'package:almasar_alamithil/core/constants/app_images.dart';
// import 'package:almasar_alamithil/core/models/provider_structure_model.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:flutter/material.dart';

class CarProvider extends ChangeNotifier
// implements ProviderStructureModel<List<CarEntity>>
{
  List<CarEntity> list1 = [
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: 'BMW_7_Series',
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "Mercedes_S_Class",
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
  ];

  List<CarEntity> list2 = [
    CarEntity(
      image: AppImages.car3,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "Mercedes_S_Class",
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
    CarEntity(
      image: AppImages.car4,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "Mercedes_S_Class",
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
    CarEntity(
      image: AppImages.car5,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "Mercedes_S_Class",
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
    CarEntity(
      image: AppImages.car6,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "Mercedes_S_Class",
      rate: 4.9,
      rateCounter: 124,
      model: '2024',
      transmissionType: "automatic",
      color: 'white',
      passengers: 5,
      engineType: 'gasoline',
      features: [
        CarFeatureEntity(icon: AppImages.insuranceIcon, name: 'insurance'),
        CarFeatureEntity(icon: AppImages.counterIcon, name: 'counter'),
        CarFeatureEntity(icon: AppImages.screenIcon, name: 'screen'),
        CarFeatureEntity(icon: AppImages.cameraIcon, name: 'camera'),
      ],
    ),
  ];

  List<TextFieldModel> search = [];

  // @override
  // List<CarEntity>? data;

  // @override
  // Map<dynamic, dynamic>? inputs;

  // @override
  // bool isError;

  // @override
  // void clear() {
  // }

  // @override
  // Future<dynamic> getData() {
  //   throw UnimplementedError();
  // }

  // @override
  // void goToPage([Map<String, dynamic>? inputs]) {
  // }

  // @override
  // Future<dynamic> refresh() {
  //   throw UnimplementedError();
  // }
}
