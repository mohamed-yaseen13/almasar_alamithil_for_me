import 'package:almasar_alamithil/core/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<dynamic> bottomSheetDialog(Widget child) async {
  return await showModalBottomSheet(
    context: Constants.globalContext(),
    isScrollControlled: true,
    builder: (bottomSheetContext) {
      return Container(
        constraints: BoxConstraints(
          minHeight: .30.sh,
          maxHeight: 0.80.sh,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom,
          ),
          child: child,
        ),
      );
    },
  );
}
