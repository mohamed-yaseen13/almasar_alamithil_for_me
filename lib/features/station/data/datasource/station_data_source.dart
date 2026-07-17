import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/features/station/data/models/station_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class StationDataSource {
  Future<Either<DioException, List<StationModel>>> getStations() async {
    var response = await ApiHandel.getInstance.get('get_stations');

    return response.fold((l) => Left(l), (r) {
      List<StationModel> list = [];
      for (var i in r.data['data']) {
        list.add(StationModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
