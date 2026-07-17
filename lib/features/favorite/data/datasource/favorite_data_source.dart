import 'package:almasar_alamithil/features/car/data/models/car_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';

class FavoriteDataSource {
  Future<Either<DioException, List<CarModel>>> getFavoriteCars(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.get(
      'user/get_favorite_cars',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      List<CarModel> list = [];
      for (var i in r.data['data']) {
        list.add(CarModel.fromJson(i));
      }
      return Right(list);
    });
  }

  Future<Either<DioException, dynamic>> updateFavorite(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/update_favorite',
      data,
    );
    return response.fold((l) => Left(l), (r) {
      return Right(r.data['data']);
    });
  }
}
