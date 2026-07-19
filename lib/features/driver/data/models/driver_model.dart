import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/driver/domain/entities/driver_entity.dart';

class DriverModel extends DriverEntity {
  DriverModel({
    required super.id,
    required super.phone,
    required super.name,
    required super.active,
    required super.image,
    required super.lat,
    required super.lng,
    required super.token,
  });

  factory DriverModel.fromJson(Map json) {
    return DriverModel(
      id: json['id'],
      phone: json['phone'],
      name: json['name'],
      active: convertDataToBool(json['active']),
      image: json['image'],
      lat: convertDataToDouble(json['lat']),
      lng: convertDataToDouble(json['lng']),
      token: json['token'],
    );
  }
}
