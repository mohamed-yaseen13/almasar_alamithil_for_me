import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/banner_entity.dart';
import '../repositories/banner_repo.dart';

class BannerUseCases {
  BannerRepo repo;

  BannerUseCases(this.repo);

  Future<Either<DioException, List<BannerEntity>>> getBanners() async {
    return repo.getBanners();
  }
}
