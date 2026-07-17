import 'package:almasar_alamithil/features/sections/domain/entities/section_entity.dart';
import 'package:almasar_alamithil/features/sections/domain/repositories/section_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SectionUseCases {
  SectionRepo repo;

  SectionUseCases(this.repo);

  Future<Either<DioException, List<SectionEntity>>> getSections() async {
    return repo.getSections();
  }
}
