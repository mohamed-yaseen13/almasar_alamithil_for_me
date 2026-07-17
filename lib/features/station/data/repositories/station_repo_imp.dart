import 'package:almasar_alamithil/features/station/data/datasource/station_data_source.dart';
import 'package:almasar_alamithil/features/station/data/models/station_model.dart';
import 'package:almasar_alamithil/features/station/domain/repositories/station_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class StationRepoImp implements StationRepo {
  final StationDataSource stationDataSource;

  StationRepoImp(this.stationDataSource);

  @override
  Future<Either<DioException, List<StationModel>>> getStations() async {
    return stationDataSource.getStations();
  }
}
