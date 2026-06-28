import 'package:almasar_alamithil/core/constants/app_images.dart';

class OrderCategoryEntity {
  String icon;
  String name;

  OrderCategoryEntity({required this.icon, required this.name});
}

List<OrderCategoryEntity> orderCategoriesList = [
  OrderCategoryEntity(icon: AppImages.dayIcon, name: 'day'),
  OrderCategoryEntity(icon: AppImages.monthIcon, name: 'month'),
  OrderCategoryEntity(icon: AppImages.airportIcon, name: 'airport'),
];
