import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/car_model.dart';

class CarDataSource {
  Future<Either<DioException, List<CarModel>>> getCars(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('get_cars', data);

    return response.fold((l) => Left(l), (r) {
      List<CarModel> list = [];
      for (var i in r.data['data']) {
        list.add(CarModel.fromJson(i));
      }
      return Right(list);
    });
  }

  Future<Either<DioException, CarModel>> getCarDetails(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('get_car_details', data);
    return response.fold((l) => Left(l), (r) {
      return Right(CarModel.fromJson(r.data['data']));
    });
  }
}
