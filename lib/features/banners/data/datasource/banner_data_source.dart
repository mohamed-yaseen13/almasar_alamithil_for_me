import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/banner_model.dart';

class BannerDataSource {
  Future<Either<DioException, List<BannerModel>>> getBanners() async {
    var response = await ApiHandel.getInstance.get('get_banners');

    return response.fold((l) => Left(l), (r) {
      List<BannerModel> list = [];
      for (var i in r.data['data']) {
        list.add(BannerModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
