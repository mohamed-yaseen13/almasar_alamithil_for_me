import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/driver_entity.dart';

abstract class DriverRepo {
  Future<Either<DioException, DriverEntity>> login(Map<String, dynamic> data);
  Future<Either<DioException, DriverEntity>> getProfile();
  Future<Either<DioException, dynamic>> logout(Map<String, dynamic> data);
}
