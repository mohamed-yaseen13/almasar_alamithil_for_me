import 'package:almasar_alamithil/features/car/data/models/brand_model.dart';
import 'package:almasar_alamithil/features/car/domain/entities/brand_model_entity.dart';

class BrandModelModel extends BrandModelEntity {
  BrandModelModel({
    required super.id,
    required super.name,
    required super.brand,
  });

  factory BrandModelModel.fromJson(Map json) {
    BrandModel brand = BrandModel.fromJson(json['brand']);

    return BrandModelModel(id: json['id'], name: json['name'], brand: brand);
  }
}
