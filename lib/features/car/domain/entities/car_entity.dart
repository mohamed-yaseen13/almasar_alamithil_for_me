import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';

class CarEntity {
  double oldPrice;
  double newPrice;
  String name;
  double rate;
  int passengers;
  String engineType;
  bool isFavorited;
  String image;
  int rateCounter;
  String model;
  String transmissionType;
  String color;
  List<CarFeatureEntity> features;

  CarEntity({
    required this.image,
    required this.isFavorited,
    required this.oldPrice,
    required this.newPrice,
    required this.name,
    required this.rate,
    required this.passengers,
    required this.engineType,
    required this.rateCounter,
    required this.model,
    required this.transmissionType,
    required this.color,
    required this.features,
  });

  String get passengersString {
    return '$passengers ${LanguageProvider.translate('car', 'passengers')}';
  }

  String get newPriceString {
    return '${newPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ${LanguageProvider.translate('home', 'per_day')}';
  }

  String get oldPriceString1 {
    return '${oldPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ';
  }

  String get oldPriceString2 {
    return '${oldPrice.toStringAsFixed(0)} ${LanguageProvider.translate('home', 'riyal')} ${LanguageProvider.translate('home', 'per_day')}';
  }

  String get rateAndModelString {
    return "($rateCounter ${LanguageProvider.translate('car', 'rate')}) ${LanguageProvider.translate('car', 'model')} $model";
  }

  String get modelString {
    return "${LanguageProvider.translate('car', 'model')} $model";
  }

  List<Map<String, String>> get specs {
    return [
      {'text': passengersString, 'icon': AppImages.personIcon},
      {
        'text': LanguageProvider.translate('car', engineType),
        'icon': AppImages.engineIcon,
      },
    ];
  }

  List<Map<String, String>> get allSpecs {
    return [
      {
        'text': LanguageProvider.translate('car', transmissionType),
        'icon': AppImages.transmissiomIcon,
      },
      {'text': passengersString, 'icon': AppImages.personIcon},
      {
        'text': LanguageProvider.translate('car', engineType),
        'icon': AppImages.engineIcon,
      },
      {
        'text': LanguageProvider.translate('car', color),
        'icon': AppImages.colorIcon,
      },
    ];
  }

  List<Map<String, String>> get specs2 {
    return [
      {
        'text': LanguageProvider.translate('car', transmissionType),
        'icon': AppImages.transmissiomIcon,
      },
      {'text': passengersString, 'icon': AppImages.personIcon},
    ];
  }
}

class CarFeatureEntity {
  String icon;
  String name;

  CarFeatureEntity({required this.icon, required this.name});
}
