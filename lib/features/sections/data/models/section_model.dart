import 'package:almasar_alamithil/features/car/data/models/car_model.dart';
import 'package:almasar_alamithil/features/sections/domain/entities/section_entity.dart';

class SectionModel extends SectionEntity {
  SectionModel({required super.id, required super.name, required super.cars});

  factory SectionModel.fromJson(Map json) {
    List<CarModel> cars = [];

    if (json.containsKey('cars') && json['cars'] != null) {
      for (var i in json['cars']) {
        cars.add(CarModel.fromJson(i));
      }
    }

    return SectionModel(id: json['id'], name: json['name'], cars: cars);
  }
}
