import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/car_entity.dart';
import '../repositories/car_repo.dart';

class CarUseCases {
  CarRepo repo;

  CarUseCases(this.repo);

  Future<Either<DioException, List<CarEntity>>> getCars(
    Map<String, dynamic> data,
  ) async {
    return repo.getCars(data);
  }

  Future<Either<DioException, CarEntity>> getCarDetails(
    Map<String, dynamic> data,
  ) async {
    return repo.getCarDetails(data);
  }
}
