import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/rental_condition_entity.dart';

abstract class RentalConditionRepo {
  Future<Either<DioException, List<RentalConditionEntity>>>
  getRentalConditions();
}
