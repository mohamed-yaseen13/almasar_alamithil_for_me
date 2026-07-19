import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/area_entity.dart';
import '../entities/city_entity.dart';

abstract class ZoneRepo {
  Future<Either<DioException, List<AreaEntity>>> getAreas(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, List<CityEntity>>> getCities();
}
