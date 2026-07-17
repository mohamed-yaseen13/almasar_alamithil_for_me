import 'package:almasar_alamithil/features/sections/data/datasource/section_data_source.dart';
import 'package:almasar_alamithil/features/sections/data/models/section_model.dart';
import 'package:almasar_alamithil/features/sections/domain/repositories/section_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SectionRepoImp implements SectionRepo {
  final SectionDataSource dataSource;

  SectionRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<SectionModel>>> getSections() async {
    return dataSource.getSections();
  }
}
