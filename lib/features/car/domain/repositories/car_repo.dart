import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/car_entity.dart';

abstract class CarRepo {
  Future<Either<DioException, List<CarEntity>>> getCars(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, CarEntity>> getCarDetails(
    Map<String, dynamic> data,
  );
}
