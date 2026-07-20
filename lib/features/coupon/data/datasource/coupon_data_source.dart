import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/coupon_model.dart';

class CouponDataSource {
  Future<Either<DioException, CouponModel>> getCoupon(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('user/get_coupon', data);

    return response.fold((l) => Left(l), (r) {
      return Right(CouponModel.fromJson(r.data['data']));
    });
  }
}
