import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/faq_category_entity.dart';
import '../repositories/faq_category_repo.dart';

class FaqCategoryUseCases {
  FaqCategoryRepo repo;

  FaqCategoryUseCases(this.repo);

  Future<Either<DioException, List<FaqCategoryEntity>>> getFaqCategories() async {
    return repo.getFaqCategories();
  }
}
