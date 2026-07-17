import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../entities/branch_entity.dart';
import '../repositories/branch_repo.dart';

class BranchUseCases {
  BranchRepo repo;

  BranchUseCases(this.repo);

  Future<Either<DioException, List<BranchEntity>>> getBranches() async {
    return repo.getBranches();
  }
}
