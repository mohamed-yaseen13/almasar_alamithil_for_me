import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_filter_provider.dart';
import 'package:almasar_alamithil/features/station/presentation/providers/station_provider.dart';
import 'package:provider/provider.dart';

extension StationOperations on StationProvider {
  void selectAirPort() {
    Constants.globalContext().read<StationFilterProvider>().selectedEntity =
        Constants.globalContext().read<StationFilterProvider>().filters[1];
    isAirport = true;
    rebuild();
  }
}
