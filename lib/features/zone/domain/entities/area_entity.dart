import 'city_entity.dart';

class AreaEntity {
  int id;
  int cityId;
  String name;
  CityEntity? city;

  AreaEntity({
    required this.id,
    required this.cityId,
    required this.name,
    required this.city,
  });
}
