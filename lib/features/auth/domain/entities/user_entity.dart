class UserEntity {
  int? id;
  String? name;
  String phone;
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
}
