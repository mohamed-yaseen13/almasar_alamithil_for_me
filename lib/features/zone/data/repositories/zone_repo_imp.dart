import 'package:almasar_alamithil/features/zone/data/models/area_model.dart';
import 'package:almasar_alamithil/features/zone/data/models/city_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/zone_repo.dart';
import '../datasource/zone_data_source.dart';

class ZoneRepoImp implements ZoneRepo {
  final ZoneDataSource dataSource;

  ZoneRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<AreaModel>>> getAreas(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getAreas(data);
  }

  @override
  Future<Either<DioException, List<CityModel>>> getCities() async {
    return dataSource.getCities();
  }
}
