import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.image,
    required super.email,
    required super.wallet,
    required super.idCard,
    required super.token,
  });

  factory UserModel.fromJson(Map json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      image: json['image'],
      email: json['email'],
      wallet: convertDataToNum(json['wallet']),
      idCard: json['id_card'],
      token: json['token'],
    );
  }
}
