import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/helper_function/api.dart';
import '../models/settings_model.dart';

class SettingsDataSource {
  Future<Either<DioException, SettingsModel>> getSettings() async {
    var response = await ApiHandel.getInstance.get('get_settings');

    return response.fold((l) => Left(l), (r) {
      return Right(SettingsModel.fromJson(r.data['data']));
    });
  }
}
