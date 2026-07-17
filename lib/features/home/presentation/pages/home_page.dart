import 'package:almasar_alamithil/features/car/presentation/widgets/default/cars_list_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/ad_widget.dart';
import 'package:almasar_alamithil/features/banners/presentation/widgets/banner_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/home_header_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/home_search_bar_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_categories_list_widget.dart';
import 'package:almasar_alamithil/features/sections/presentation/widgets/sections_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              AdWidget(),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 18.w,
                ).add(EdgeInsets.only(top: 24.h)),
                child: Column(
                  spacing: 24.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeHeaderWidget(),
                    HomeSearchBarWidget(),
                    BannerWidget(),
                    OrderCategoriesListWidget(),
                    SectionsListWidget(),
                    CarsListWidget(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
