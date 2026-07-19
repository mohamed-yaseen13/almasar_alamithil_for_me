import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/area_entity.dart';
import '../entities/city_entity.dart';
import '../repositories/zone_repo.dart';

class ZoneUseCases {
  ZoneRepo repo;

  ZoneUseCases(this.repo);

  Future<Either<DioException, List<AreaEntity>>> getAreas(
    Map<String, dynamic> data,
  ) async {
    return repo.getAreas(data);
  }

  Future<Either<DioException, List<CityEntity>>> getCities() async {
    return repo.getCities();
  }
}
