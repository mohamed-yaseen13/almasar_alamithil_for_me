import 'package:almasar_alamithil/core/widgets/app_bar_widget.dart';
import 'package:almasar_alamithil/core/widgets/list_text_field_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/car/presentation/widgets/search/searched_cars_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarsProvider>();
    return Scaffold(
      appBar: AppBarWidget(title: 'search'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTextFieldWidget(inputs: carProvider.search),
            SizedBox(height: 14.h),
            Expanded(
              child: SingleChildScrollView(
                controller: carProvider.controller,
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [SearchedCarsListWidget()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
