import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/faq_category_repo.dart';
import '../datasource/faq_category_data_source.dart';
import '../models/faq_category_model.dart';

class FaqCategoryRepoImp implements FaqCategoryRepo {
  final FaqCategoryDataSource dataSource;

  FaqCategoryRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<FaqCategoryModel>>> getFaqCategories() async {
    return dataSource.getFaqCategories();
  }
}
