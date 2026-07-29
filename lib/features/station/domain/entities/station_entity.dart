import 'package:almasar_alamithil/core/models/location_class.dart';

class StationEntity implements LocationClass {
  @override
  String name;
  String type;
  @override
  int id;
  @override
  double lat, lng;

  StationEntity({
    required this.name,
    required this.id,
    required this.type,
    required this.lat,
    required this.lng,
  });
}
