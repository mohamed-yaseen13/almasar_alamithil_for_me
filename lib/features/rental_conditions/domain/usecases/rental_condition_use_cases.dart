import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/rental_condition_entity.dart';
import '../repositories/rental_condition_repo.dart';

class RentalConditionUseCases {
  final RentalConditionRepo repo;
  RentalConditionUseCases(this.repo);

  Future<Either<DioException, List<RentalConditionEntity>>>
  getRentalConditions() => repo.getRentalConditions();
}
