import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/branch_entity.dart';

abstract class BranchRepo {
  Future<Either<DioException, List<BranchEntity>>> getBranches();
}
