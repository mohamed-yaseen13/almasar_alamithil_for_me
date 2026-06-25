import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class StationsListWidget extends StatelessWidget {
  const StationsListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final stationProvider = context.watch<StationProvider>();
    final list = stationProvider.isAirport
        ? stationProvider.planesList
        : stationProvider.stationsList;
    return Column(
      children: List.generate(list.length, (index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: StationWidget(entity: list[index]),
        );
      }),
    );
  }
}
