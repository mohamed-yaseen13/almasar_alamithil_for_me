import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_filter_provider.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_provider.dart';
import 'package:provider/provider.dart';

extension BranchOperations on BranchProvider {
  void initFilters() {
    Constants.globalContext().read<BranchFilterProvider>().selectedEntity =
        Constants.globalContext().read<BranchFilterProvider>().filters[0];
  }
}
