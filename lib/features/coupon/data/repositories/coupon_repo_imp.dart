import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/coupon_repo.dart';
import '../datasource/coupon_data_source.dart';
import '../models/coupon_model.dart';

class CouponRepoImp implements CouponRepo {
  final CouponDataSource dataSource;

  CouponRepoImp(this.dataSource);

  @override
  Future<Either<DioException, CouponModel>> getCoupon(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getCoupon(data);
  }
}
