class DriverEntity {
  int id;
  String phone;
  String name;
  bool active;
  String? image;
  double lat;
  double lng;
  String? token;

  DriverEntity({
    required this.id,
    required this.phone,
    required this.name,
    required this.active,
    required this.image,
    required this.lat,
    required this.lng,
    required this.token,
  });
}
