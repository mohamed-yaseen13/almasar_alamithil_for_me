import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:flutter/material.dart';

Future<void> bottomSheetDialog(Widget child) async {
  await showModalBottomSheet(
    context: Constants.globalContext(),
    isScrollControlled: true,
    builder: (bottomSheetContext) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
        ),
        child: child,
      );
    },
  );
}
