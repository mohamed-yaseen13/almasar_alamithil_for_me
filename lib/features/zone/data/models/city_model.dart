import '../../domain/entities/city_entity.dart';

class CityModel extends CityEntity {
  CityModel({required super.id, required super.name});

  factory CityModel.fromJson(Map json) {
    return CityModel(id: json['id'], name: json['name']);
  }
}
