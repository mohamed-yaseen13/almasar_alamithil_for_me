import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class StationRepo {
  Future<Either<DioException, List<StationEntity>>> getStations();
}
