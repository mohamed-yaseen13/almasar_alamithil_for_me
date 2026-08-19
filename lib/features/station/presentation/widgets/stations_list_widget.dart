import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/car/presentation/providers/cars_provider.dart';
import 'package:almasar_alamithil/features/station/domain/entities/station_entity.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_selector_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/widgets/station_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class StationsListWidget extends StatefulWidget {
  const StationsListWidget({super.key});

  @override
  State<StationsListWidget> createState() => _StationsListWidgetState();
}

class _StationsListWidgetState extends State<StationsListWidget> {
  StationEntity? _stationEntity;
  @override
  void initState() {
    super.initState();
    _stationEntity = Constants.globalContext()
        .read<StationSelectorProvider>()
        .selectedEntity;
  }

  @override
  Widget build(BuildContext context) {
    final stationProvider = context.watch<StationProvider>();
    final stationSelectorProvider = context.watch<StationSelectorProvider>();
    final list = stationProvider.isAirport
        ? stationProvider.planesList
        : stationProvider.stationsList;
    return Expanded(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(list.length, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    child: StationWidget(
                      entity: list[index],
                      onTap: () {
                        setState(() {
                          _stationEntity = list[index];
                        });
                      },
                      isSelected: _stationEntity?.id == list[index].id,
                    ),
                  );
                }),
              ),
            ),
          ),
          SizedBox(height: 24.h),
          ButtonWidget(
            onTap: () {
              if (_stationEntity != null) {
                stationSelectorProvider.onSelect(_stationEntity!);
                navPop();
                context.read<CarsProvider>().goToPage({
                  'type': 'day',
                  "station": _stationEntity,
                });
              }
            },
            text: 'confirm',
          ),
        ],
      ),
    );
  }
}
