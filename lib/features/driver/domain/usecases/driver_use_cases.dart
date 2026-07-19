import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/driver_entity.dart';
import '../repositories/driver_repo.dart';

class DriverUseCases {
  DriverRepo repo;

  DriverUseCases(this.repo);

  Future<Either<DioException, DriverEntity>> login(
    Map<String, dynamic> data,
  ) async {
    return repo.login(data);
  }

  Future<Either<DioException, DriverEntity>> getProfile() async {
    return repo.getProfile();
  }

  Future<Either<DioException, dynamic>> logout(
    Map<String, dynamic> data,
  ) async {
    return repo.logout(data);
  }
}
