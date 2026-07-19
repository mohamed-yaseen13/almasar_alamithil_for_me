import 'package:almasar_alamithil/core/helper_function/convert.dart';
import '../../domain/entities/address_entity.dart';
import '../../../zone/data/models/area_model.dart';

class AddressModel extends AddressEntity {
  AddressModel({
    required super.id,
    required super.userId,
    required super.lat,
    required super.lng,
    required super.addressName,
    required super.streetName,
    required super.areaId,
    required super.buildingNumber,
    required super.floorNumber,
    required super.apartmentNumber,
    required super.googleMapLocation,
    required super.area,
  });

  factory AddressModel.fromJson(Map json) {
    AreaModel? area;

    if (json.containsKey('area') && json['area'] != null) {
      area = AreaModel.fromJson(json['area']);
    }

    return AddressModel(
      id: json['id'],
      userId: json['user_id'],
      lat: convertDataToDouble(json['lat']),
      lng: convertDataToDouble(json['lng']),
      addressName: json['address_name'],
      streetName: json['street_name'],
      areaId: json['area_id'],
      buildingNumber: convertStringToIntNull(json['building_number']),
      floorNumber: convertStringToIntNull(json['floor_number']),
      apartmentNumber: convertStringToIntNull(json['apartment_number']),
      googleMapLocation: json['google_map_location'],
      area: area,
    );
  }
}
