import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/branch_repo.dart';
import '../datasource/branch_data_source.dart';
import '../models/branch_model.dart';

class BranchRepoImp implements BranchRepo {
  final BranchDataSource dataSource;

  BranchRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<BranchModel>>> getBranches() async {
    return dataSource.getBranches();
  }
}
