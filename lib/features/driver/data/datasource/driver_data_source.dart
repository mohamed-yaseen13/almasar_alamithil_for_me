import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/driver_model.dart';

class DriverDataSource {
  Future<Either<DioException, DriverModel>> login(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('driver/login', data);

    return response.fold((l) => Left(l), (r) {
      return Right(DriverModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, DriverModel>> getProfile() async {
    var response = await ApiHandel.getInstance.get('driver/get_profile');

    return response.fold((l) => Left(l), (r) {
      return Right(DriverModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, dynamic>> logout(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('driver/logout', data);

    return response.fold((l) => Left(l), (r) {
      return Right(r.data['data']);
    });
  }
}
