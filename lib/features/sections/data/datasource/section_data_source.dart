import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/features/sections/data/models/section_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SectionDataSource {
  Future<Either<DioException, List<SectionModel>>> getSections() async {
    var response = await ApiHandel.getInstance.get('get_sections');

    return response.fold((l) => Left(l), (r) {
      List<SectionModel> list = [];
      for (var i in r.data['data']) {
        list.add(SectionModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
