import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:almasar_alamithil/features/station/domain/repositories/station_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class StationUseCases {
  StationRepo repo;

  StationUseCases(this.repo);

  Future<Either<DioException, List<StationEntity>>> getStations() async {
    return repo.getStations();
  }
}
