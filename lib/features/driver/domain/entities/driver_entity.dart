import 'package:almasar_alamithil/core/models/user_info_class.dart';

class DriverEntity implements UserInfoClass{
  @override
  int id;
  @override
  String phone;
  @override
  String? name;
  bool active;
  @override
  String? image;
  @override
  double? lat;
  @override
  double? lng;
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

  @override
  bool isUser = false;
}
