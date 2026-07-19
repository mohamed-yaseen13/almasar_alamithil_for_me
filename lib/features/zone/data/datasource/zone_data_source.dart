import 'package:almasar_alamithil/features/zone/data/models/area_model.dart';
import 'package:almasar_alamithil/features/zone/data/models/city_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';

class ZoneDataSource {
  Future<Either<DioException, List<AreaModel>>> getAreas(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('get_areas', data);

    return response.fold((l) => Left(l), (r) {
      List<AreaModel> list = [];
      for (var i in r.data['data']) {
        list.add(AreaModel.fromJson(i));
      }
      return Right(list);
    });
  }

  Future<Either<DioException, List<CityModel>>> getCities() async {
    var response = await ApiHandel.getInstance.get('get_cities');

    return response.fold((l) => Left(l), (r) {
      List<CityModel> list = [];
      for (var i in r.data['data']) {
        list.add(CityModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
