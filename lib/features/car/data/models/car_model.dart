import 'package:almasar_alamithil/core/helper_function/convert.dart';
import 'package:almasar_alamithil/core/models/image_model.dart';
import 'package:almasar_alamithil/features/car/data/models/brand_model_model.dart';
import 'package:almasar_alamithil/features/car/data/models/feature_model.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/favorite/presentation/providers/favorite_provider.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/constants.dart';

class CarModel extends CarEntity {
  CarModel({
    required super.id,
    required super.year,
    required super.km,
    required super.type,
    required super.price,
    required super.offerPrice,
    // required super.rate,
    required super.isFavorited,
    required super.finalPrice,
    required super.image,
    required super.name,
    required super.images,
    required super.features,
    required super.brandModel,
    required super.active,
    required super.notActiveReason,
  });

  factory CarModel.fromJson(Map json) {
    ImageModel? image;

    if (json.containsKey('image') && json['image'] != null) {
      image = ImageModel.fromJson(json['image']);
    }

    BrandModelModel? brandModel;

    if (json.containsKey('brand_model') && json['brand_model'] != null) {
      brandModel = BrandModelModel.fromJson(json['brand_model']);
    }

    List<ImageModel> images = [];

    if (json.containsKey('images') && json['images'] != null) {
      for (var i in json['images']) {
        images.add(ImageModel.fromJson(i));
      }
    }

    List<FeatureModel> features = [];

    if (json.containsKey('features') && json['features'] != null) {
      for (var i in json['features']) {
        features.add(FeatureModel.fromJson(i));
      }
    }

    bool isFavorite = convertDataToBool(json['is_favorite']);
    if (isFavorite) {
      Constants.globalContext().read<FavoriteProvider>().favoriteIds.add(
        json['id'],
      );
    } else {
      Constants.globalContext().read<FavoriteProvider>().favoriteIds.remove(
        json['id'],
      );
    }

    return CarModel(
      id: json['id'],
      year: json['year'],
      km: convertStringToInt(json['km']),
      type: json['type'],
      price: convertDataToNum(json['price']),
      offerPrice: convertDataToNumNull(json['offer_price']),
      // rate: convertDataToNum(json['rate']),
      isFavorited: isFavorite,
      finalPrice: convertDataToNum(json['final_price']),
      image: image,
      name: json['name'],
      images: images,
      features: features,
      brandModel: brandModel,
      active: convertDataToBool(json['active']),
      notActiveReason: json['not_active_reason'],
    );
  }
}
