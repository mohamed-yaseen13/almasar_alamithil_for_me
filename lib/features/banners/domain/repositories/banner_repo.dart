import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/banner_entity.dart';

abstract class BannerRepo {
  Future<Either<DioException, List<BannerEntity>>> getBanners();
}
