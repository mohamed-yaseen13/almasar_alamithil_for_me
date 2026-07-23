import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../domain/entities/driver_entity.dart';
import '../../../domain/usecases/driver_use_cases.dart';

class DriverProfileProvider extends ChangeNotifier {
  final DriverUseCases useCase;
  DriverProfileProvider(this.useCase);

  List<TextFieldModel> driverInputs = [];
  final formKey = GlobalKey<FormState>();
  XFile? image;

  DriverEntity? driverEntity;

  void rebuild() => notifyListeners();
}
