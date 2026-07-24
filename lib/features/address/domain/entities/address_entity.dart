import '../../../../core/models/location_class.dart';
import '../../../zone/domain/entities/area_entity.dart';

class AddressEntity implements LocationClass{
  @override
  int id;
  int userId;
  @override
  double lat;
  @override
  double lng;
  String addressName;
  String streetName;
  int areaId;
  int? buildingNumber;
  int? floorNumber;
  int? apartmentNumber;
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
    required this.floorNumber,
    required this.apartmentNumber,
    required this.googleMapLocation,
    required this.area,
  });

  @override
  String get name => streetName;

  @override
  set name(String value) {

  }
}
