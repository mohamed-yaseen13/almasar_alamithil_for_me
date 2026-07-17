import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/features/coupon/domain/entities/coupon_entity.dart';

class CouponModel extends CouponEntity {
  CouponModel({
    required super.id,
    required super.name,
    required super.coupon,
    required super.value,
    required super.min,
    required super.max,
    required super.count,
    required super.type,
    required super.discount,
    required super.typeName,
  });

  factory CouponModel.fromJson(Map json) {
    return CouponModel(
      id: json['id'],
      name: json['name'],
      coupon: json['coupon'],
      value: convertDataToNum(json['value']),
      min: convertDataToNum(json['min']),
      max: convertDataToNumNull(json['max']),
      count: convertStringToInt(json['count']),
      type: json['type'],
      discount: convertDataToNum(json['discount']),
      typeName: json['type_name'],
    );
  }
}
