class PaymentMethodEntity {
  int id;
  String icon;
  String name,key;
  double width;

  PaymentMethodEntity({
    required this.id,
    required this.icon,
    required this.name,
    required this.key,
    required this.width,
  });
}
