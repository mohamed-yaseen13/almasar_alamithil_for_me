import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/faq_category_model.dart';

class FaqCategoryDataSource {
  Future<Either<DioException, List<FaqCategoryModel>>>
  getFaqCategories() async {
    var response = await ApiHandel.getInstance.get('faq_categories');

    return response.fold((l) => Left(l), (r) {
      List<FaqCategoryModel> list = [];
      for (var i in r.data['data']) {
        list.add(FaqCategoryModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
