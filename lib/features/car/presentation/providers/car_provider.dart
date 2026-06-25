import 'package:almasar_alamithil/core/constants/app_images.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/models/text_field_model.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/car/domain/entities/car_entity.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/search/presentation/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarProvider extends ChangeNotifier {
  List<CarEntity> list1 = [
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: 'بي إم دبليو الفئة 7',
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car1,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
  ];

  List<CarEntity> list2 = [
    CarEntity(
      image: AppImages.car3,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car4,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car5,
      isFavorited: false,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
    CarEntity(
      image: AppImages.car6,
      isFavorited: true,
      oldPrice: 800,
      newPrice: 750,
      name: "مرسيدس S-Class",
      rate: 4.9,
      passengers: 5,
      engineType: 'بنزين',
    ),
  ];

  List<TextFieldModel> search = [];

  void goToSearchPage() {
    search = [
      TextFieldModel(
        key: 'search',
        controller: TextEditingController(),
        hint: LanguageProvider.translate('home', 'search'),
        next: false,
        validator: (value) {
          return null;
        },
        prefix: SvgWidget(svg: AppImages.searchIcon),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
      ),
    ];
    navP(SearchPage());
  }
}
