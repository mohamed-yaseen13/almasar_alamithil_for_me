class CouponEntity {
  int id;
  String name;
  String coupon;
  num value;
  num min;
  num? max;
  int count;
  String type;
  num discount;
  String typeName;

  CouponEntity({
    required this.id,
    required this.name,
    required this.coupon,
    required this.value,
    required this.min,
    required this.max,
    required this.count,
    required this.type,
    required this.discount,
    required this.typeName,
  });
}
