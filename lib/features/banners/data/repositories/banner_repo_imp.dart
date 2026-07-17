import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/banner_repo.dart';
import '../datasource/banner_data_source.dart';
import '../models/banner_model.dart';

class BannerRepoImp implements BannerRepo {
  final BannerDataSource dataSource;

  BannerRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<BannerModel>>> getBanners() async {
    return dataSource.getBanners();
  }
}
