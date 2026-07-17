import 'area_entity.dart';

class AddressEntity {
  int id;
  int userId;
  num lat;
  num lng;
  String addressName;
  String streetName;
  int areaId;
  String? buildingNumber;
  String googleMapLocation;
  AreaEntity? area;

  AddressEntity({
    required this.id,
    required this.userId,
    required this.lat,
    required this.lng,
    required this.addressName,
    required this.streetName,
    required this.areaId,
    required this.buildingNumber,
    required this.googleMapLocation,
    required this.area,
  });
}
