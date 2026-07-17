import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../repositories/favorite_repo.dart';

class FavoriteUseCases {
  FavoriteRepo repo;

  FavoriteUseCases(this.repo);

  Future<Either<DioException, List<CarEntity>>> getFavoriteCars(
    Map<String, dynamic> data,
  ) async {
    return repo.getFavoriteCars(data);
  }

  Future<Either<DioException, dynamic>> updateFavorite(
    Map<String, dynamic> data,
  ) async {
    return repo.updateFavorite(data);
  }
}
