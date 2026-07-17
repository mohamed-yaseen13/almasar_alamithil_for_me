import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/branch_model.dart';

class BranchDataSource {
  Future<Either<DioException, List<BranchModel>>> getBranches() async {
    var response = await ApiHandel.getInstance.get('get_branches');

    return response.fold((l) => Left(l), (r) {
      List<BranchModel> list = [];
      for (var i in r.data['data']) {
        list.add(BranchModel.fromJson(i));
      }
      return Right(list);
    });
  }
}
