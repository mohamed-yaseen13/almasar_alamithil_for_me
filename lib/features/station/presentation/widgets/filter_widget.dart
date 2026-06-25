import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/widgets/svg_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:almasar_alamithil/features/station/domain/entities/filter_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class FilterWidget extends StatelessWidget {
  final FilterEntity filter;

  const FilterWidget({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    final stationFilterProvider = context.read<StationFilterProvider>();
    final isSelected = stationFilterProvider.isSelected(filter);

    return GestureDetector(
      onTap: () {
        stationFilterProvider.onSelect(filter);
        context.read<StationProvider>().rebuild();
      },
      child: Container(
        width: 162.w,
        height: 40.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: isSelected ? context.colors.primary : Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            SvgWidget(
              svg: filter.icon,
              color: isSelected ? Colors.white : context.colors.secondary,
            ),
            SizedBox(width: 8.w),
            Text(
              LanguageProvider.translate('home', filter.name),
              style: context.text.bodyMedium!.copyWith(
                color: isSelected ? Colors.white : context.colors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
