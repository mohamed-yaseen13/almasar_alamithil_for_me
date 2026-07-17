import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/faq_category_entity.dart';

abstract class FaqCategoryRepo {
  Future<Either<DioException, List<FaqCategoryEntity>>> getFaqCategories();
}
