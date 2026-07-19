import '../../domain/entities/area_entity.dart';
import 'city_model.dart';

class AreaModel extends AreaEntity {
  AreaModel({
    required super.id,
    required super.cityId,
    required super.name,
    required super.city,
  });

  factory AreaModel.fromJson(Map json) {
    CityModel? city;

    if (json.containsKey('city') && json['city'] != null) {
      city = CityModel.fromJson(json['city']);
    }

    return AreaModel(
      id: json['id'],
      cityId: json['city_id'],
      name: json['name'],
      city: city,
    );
  }
}
