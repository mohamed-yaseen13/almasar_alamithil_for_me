import 'package:almasar_alamithil/features/car/domain/entities/brand_entity.dart';

class BrandModel extends BrandEntity {
  BrandModel({required super.id, required super.name});

  factory BrandModel.fromJson(Map json) {
    return BrandModel(id: json['id'], name: json['name']);
  }
}
