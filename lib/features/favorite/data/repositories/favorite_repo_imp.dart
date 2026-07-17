import 'package:almasar_alamithil/features/car/data/models/car_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/favorite_repo.dart';
import '../datasource/favorite_data_source.dart';

class FavoriteRepoImp implements FavoriteRepo {
  final FavoriteDataSource dataSource;

  FavoriteRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<CarModel>>> getFavoriteCars(
    Map<String, dynamic> data,
  ) async {
    return dataSource.getFavoriteCars(data);
  }

  @override
  Future<Either<DioException, dynamic>> updateFavorite(
    Map<String, dynamic> data,
  ) {
    return dataSource.updateFavorite(data);
  }
}
