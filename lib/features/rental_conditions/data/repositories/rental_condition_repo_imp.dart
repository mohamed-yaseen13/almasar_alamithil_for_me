import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/entities/rental_condition_entity.dart';
import '../../domain/repositories/rental_condition_repo.dart';
import '../datasource/rental_condition_data_source.dart';

class RentalConditionRepoImp implements RentalConditionRepo {
  final RentalConditionDataSource dataSource;
  RentalConditionRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<RentalConditionEntity>>>
  getRentalConditions() => dataSource.getRentalConditions();
}
