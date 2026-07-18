import 'package:almasar_alamithil/core/helper_function/api.dart';
import 'package:almasar_alamithil/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'dart:developer';

class AuthRemoteDataSource {
  final ApiHandel apiHandel;

  AuthRemoteDataSource(this.apiHandel);

  Future<Either<DioException, dynamic>> sendOtpCode(
    Map<String, dynamic> data,
  ) async {
    var response = await apiHandel.post('user/send_otp_code', data);
    log('send code api From AuthRemoteDataSourde File: ${response.toString()}');
    return response.fold((l) => Left(l), (r) => Right(r.data['data']));
  }

  Future<Either<DioException, UserModel>> checkCode(
    Map<String, dynamic> data,
  ) async {
    var response = await apiHandel.post('user/check_code', data);
    log(
      'check code api From AuthRemoteDataSourde File: ${response.toString()}',
    );
    return response.fold((l) => Left(l), (r) {
      return Right(UserModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, UserModel>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    var response = await apiHandel.post('user/update_profile', data);
    log(
      'update profile api From AuthRemoteDataSourde File: ${response.toString()}',
    );
    return response.fold((l) => Left(l), (r) {
      return Right(UserModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, UserModel>> getProfile() async {
    var response = await apiHandel.get('user/get_profile');
    log(
      'get Profile api From AuthRemoteDataSourde File: ${response.toString()}',
    );
    return response.fold((l) => Left(l), (r) {
      return Right(UserModel.fromJson(r.data['data']));
    });
  }

  Future<Either<DioException, String>> refreshToken(
    Map<String, dynamic> data,
  ) async {
    var response = await apiHandel.post('refresh_token', data);
    log(
      'refresh token api From AuthRemoteDataSourde File: ${response.toString()}',
    );
    return response.fold((l) => Left(l), (r) => Right(r.data['data']));
  }

  Future<Either<DioException, String>> logout(Map<String, dynamic> data) async {
    var response = await apiHandel.post('user/logout', data);
    log(
      'refresh token api From AuthRemoteDataSourde File: ${response.toString()}',
    );
    return response.fold((l) => Left(l), (r) => Right(r.data['data']));
  }
}
