import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/driver_repo.dart';
import '../datasource/driver_data_source.dart';
import '../models/driver_model.dart';

class DriverRepoImp implements DriverRepo {
  final DriverDataSource dataSource;

  DriverRepoImp(this.dataSource);

  @override
  Future<Either<DioException, DriverModel>> login(
    Map<String, dynamic> data,
  ) async {
    return dataSource.login(data);
  }

  @override
  Future<Either<DioException, DriverModel>> getProfile() async {
    return dataSource.getProfile();
  }

  @override
  Future<Either<DioException, dynamic>> logout(
    Map<String, dynamic> data,
  ) async {
    return dataSource.logout(data);
  }
}
