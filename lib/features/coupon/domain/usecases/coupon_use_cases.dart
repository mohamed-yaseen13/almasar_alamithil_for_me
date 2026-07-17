import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/coupon_entity.dart';
import '../repositories/coupon_repo.dart';

class CouponUseCases {
  CouponRepo repo;

  CouponUseCases(this.repo);

  Future<Either<DioException, CouponEntity>> getCoupon(
    Map<String, dynamic> data,
  ) async {
    return repo.getCoupon(data);
  }
}
