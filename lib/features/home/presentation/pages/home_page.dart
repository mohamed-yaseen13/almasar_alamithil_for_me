import 'package:almasar_alamithil/features/car/presentation/widgets/default/cars_list_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/economy/economy_cars_list_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/ad_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/banner_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/home_header_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/home_search_bar_widget.dart';
import 'package:almasar_alamithil/features/home/presentation/widgets/order_categories_list_widget.dart';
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
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),
                    HomeHeaderWidget(),
                    SizedBox(height: 24.h),
                    HomeSearchBarWidget(),
                    SizedBox(height: 24.h),
                    BannerWidget(),
                    SizedBox(height: 24.h),
                    OrderCategoriesListWidget(),
                    SizedBox(height: 24.h),
                    EconomyCarsListWidget(),
                    SizedBox(height: 24.h),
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
