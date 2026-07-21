import 'package:almasar_alamithil/features/language/domain/entities/language_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';

class LanguageSelectorProvider extends ChangeNotifier {
  LanguageEntity? selectedEntity;

  bool isSelected(LanguageEntity entity) => entity.id == selectedEntity?.id;

  Future<dynamic> onSelect(LanguageEntity entity) async {
    selectedEntity = entity;
    notifyListeners();
  }

  void init() {
    selectedEntity = Constants.globalContext()
        .read<LanguageProvider>()
        .langs[LanguageProvider.isAr() ? 0 : 1];
  }
}
