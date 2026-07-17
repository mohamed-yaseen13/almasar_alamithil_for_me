import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/car_repo.dart';
import '../datasource/car_data_source.dart';
import '../models/car_model.dart';

class CarRepoImp implements CarRepo {
  final CarDataSource carDataSource;

  CarRepoImp(this.carDataSource);

  @override
  Future<Either<DioException, List<CarModel>>> getCars(
    Map<String, dynamic> data,
  ) async {
    return carDataSource.getCars(data);
  }

  @override
  Future<Either<DioException, CarModel>> getCarDetails(
    Map<String, dynamic> data,
  ) {
    return carDataSource.getCarDetails(data);
  }
}
