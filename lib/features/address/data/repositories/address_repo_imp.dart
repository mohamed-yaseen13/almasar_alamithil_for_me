import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../domain/repositories/address_repo.dart';
import '../datasource/address_data_source.dart';
import '../models/address_model.dart';

class AddressRepoImp implements AddressRepo {
  final AddressDataSource dataSource;

  AddressRepoImp(this.dataSource);

  @override
  Future<Either<DioException, List<AddressModel>>> getAddresses() async {
    return dataSource.getAddresses();
  }

  @override
  Future<Either<DioException, AddressModel>> createAddress(
    Map<String, dynamic> data,
  ) async {
    return dataSource.createAddress(data);
  }

  @override
  Future<Either<DioException, AddressModel>> editAddress(
    Map<String, dynamic> data,
  ) async {
    return dataSource.editAddress(data);
  }

  @override
  Future<Either<DioException, bool>> deleteAddress(
    Map<String, dynamic> data,
  ) async {
    return dataSource.deleteAddress(data);
  }
}
