import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../models/rental_condition_model.dart';

class RentalConditionDataSource {
  Future<Either<DioException, List<RentalConditionModel>>>
  getRentalConditions() async {
    final response = await ApiHandel.getInstance.get('rental_conditions');
    return response.fold((l) => Left(l), (r) {
      final conditions = <RentalConditionModel>[];
      for (final item in r.data['data']) {
        conditions.add(RentalConditionModel.fromJson(item));
      }
      return Right(conditions);
    });
  }
}
