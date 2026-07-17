import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class FavoriteRepo {
  Future<Either<DioException, List<CarEntity>>> getFavoriteCars(
    Map<String, dynamic> data,
  );
  Future<Either<DioException, dynamic>> updateFavorite(
    Map<String, dynamic> data,
  );
}
