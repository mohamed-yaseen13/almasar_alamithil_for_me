import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/filter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FiltersListWidget extends StatelessWidget {
  const FiltersListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final stationFilterProvider = context.watch<StationFilterProvider>();

    return Container(
      width: double.infinity,
      height: 52.h,
      decoration: BoxDecoration(
        color: Color(0xFFF3F3F6),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 6.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(stationFilterProvider.filters.length, (
            index,
          ) {
            return FilterWidget(filter: stationFilterProvider.filters[index]);
          }),
        ),
      ),
    );
  }
}
