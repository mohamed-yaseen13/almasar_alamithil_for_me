import 'package:almasar_alamithil/features/sections/domain/entities/section_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class SectionRepo {
  Future<Either<DioException, List<SectionEntity>>> getSections();
}
