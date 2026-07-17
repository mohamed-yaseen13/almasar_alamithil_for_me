import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';

class StationModel extends StationEntity {
  StationModel({
    required super.name,
    required super.id,
    required super.type,
    required super.lat,
    required super.lng,
  });

  factory StationModel.fromJson(Map json) {
    return StationModel(
      name: json['name'],
      id: json['id'],
      type: json['type'],
      lat: convertDataToDouble(json['lat']),
      lng: convertDataToDouble(json['lng']),
    );
  }
}
