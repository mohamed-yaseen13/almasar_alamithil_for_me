import '../../../../core/models/image_entity.dart';
import '../../../language/presentation/provider/language_provider.dart';
import 'brand_model_entity.dart';
import 'feature_entity.dart';

class CarEntity {
  int id;
  String year;
  int km;
  String type;
  num price;
  num? offerPrice;
  bool isFavorited;
  num finalPrice;
  ImageEntity? image;
  String name;
  List<ImageEntity> images;
  List<FeatureEntity> features;
  BrandModelEntity? brandModel;
  bool active;
  String? notActiveReason;

  CarEntity({
    required this.id,
    required this.year,
    required this.km,
    required this.type,
    required this.price,
    required this.offerPrice,
    required this.isFavorited,
    required this.finalPrice,
    required this.image,
    required this.name,
    required this.images,
    required this.features,
    required this.brandModel,
    required this.active,
    required this.notActiveReason,
  });

  String get perText => LanguageProvider.translate('home', 'per_$type');

  String get modelString {
    return "${LanguageProvider.translate('car', 'model')} $year";
  }
}
