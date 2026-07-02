import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/features/branch/domain/entities/branch_entity.dart';
import 'package:almasar_alamithil/features/branch/presentation/pages/branches_page.dart';
import 'package:almasar_alamithil/features/branch/presentation/providers/branch_operations.dart';
import 'package:flutter/material.dart';

class BranchProvider extends ChangeNotifier {
  List<BranchEntity> branches = [
    BranchEntity(
      id: 0,
      name: 'فرع مطار الملك خالد',
      location: 'الرياض، الصالة الدولية',
      address: 'طريق المطار، الرياض، السعودية',
      workHours: '08:00 AM - 11:00 PM',
      phone: '+966 11 123 4567',
      status: StatusEntity(name: 'opened_now', color: Color(0xFF10B981)),
    ),
    BranchEntity(
      id: 1,
      name: 'فرع السليمانية',
      location: 'الرياض، شارع الأمير سلطان',
      address: 'شارع الأمير سلطان، السليمانية',
      workHours: '09:00 AM - 10:00 PM',
      phone: '+966 11 123 4567',
      status: StatusEntity(name: 'crowded', color: Color(0xFFF59E0B)),
    ),
  ];
  void goTo() {
    initFilters();
    navP(BranchesPage());
  }
}
