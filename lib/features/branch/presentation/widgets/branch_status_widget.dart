// import 'package:almasar_alamithil/core/Theme/app_theme.dart';
// import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
// import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class BranchStatusWidget extends StatelessWidget {
//   final BranchEntity branch;

//   const BranchStatusWidget({super.key, required this.branch});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 30.h,
//       decoration: BoxDecoration(
//         color: branch.status.color.withAlpha(20),
//         borderRadius: BorderRadius.circular(9999.r),
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 12.w),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               width: 8.w,
//               height: 8.h,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: branch.status.color,
//               ),
//             ),
//             SizedBox(width: 8.w),
//             Text(
//               LanguageProvider.translate('branch', branch.status.name),
//               style: context.text.bodyMedium!.copyWith(
//                 color: branch.status.color,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
