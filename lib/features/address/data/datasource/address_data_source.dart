import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../../core/helper_function/api.dart';
import '../models/address_model.dart';

class AddressDataSource {
  Future<Either<DioException, List<AddressModel>>> getAddresses() async {
    var response = await ApiHandel.getInstance.get('user/get_address');

    return response.fold((l) => Left(l), (r) {
      List<AddressModel> list = [];
      for (var i in r.data['data']) {
        list.add(AddressModel.fromJson(i));
      }
      return Right(list);
    });
  }

  Future<Either<DioException, AddressModel>> createAddress(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/create_address',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return Right(AddressModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, AddressModel>> editAddress(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post('user/edit_address', data);

    return response.fold((l) => Left(l), (r) {
      return Right(AddressModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, bool>> deleteAddress(
    Map<String, dynamic> data,
  ) async {
    var response = await ApiHandel.getInstance.post(
      'user/delete_address',
      data,
    );

    return response.fold((l) => Left(l), (r) {
      return const Right(true);
    });
  }
}
