import 'package:almasar_alamithil/core/models/user_info_class.dart';

class UserEntity implements UserInfoClass {
  @override
  int id;
  @override
  String? name;
  @override
  String phone;
  @override
  String? image;
  String? email;
  num wallet;
  String? idCard;
  String? token;

  UserEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.image,
    required this.email,
    required this.wallet,
    required this.idCard,
    required this.token,
  });
  @override
  bool isUser = true;

  @override
  double? lat;

  @override
  double? lng;
}
