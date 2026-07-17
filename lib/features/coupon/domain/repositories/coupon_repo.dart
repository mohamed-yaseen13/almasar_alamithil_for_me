import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/coupon_entity.dart';

abstract class CouponRepo {
  Future<Either<DioException, CouponEntity>> getCoupon(
    Map<String, dynamic> data,
  );
}
