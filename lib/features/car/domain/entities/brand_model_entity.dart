import 'package:almasar_alamithil/features/car/domain/entities/brand_entity.dart';

class BrandModelEntity {
  int id;
  String name;
  BrandEntity brand;

  BrandModelEntity({required this.id, required this.name, required this.brand});
}
