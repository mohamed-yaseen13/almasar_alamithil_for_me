import 'package:almasar_alamithil/core/Theme/app_theme.dart';
import 'package:almasar_alamithil/core/helper_function/navigation.dart';
import 'package:almasar_alamithil/core/widgets/button_widget.dart';
import 'package:almasar_alamithil/features/address/domain/entities/address_entity.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/providers/address_selector_provider.dart';
import 'package:almasar_alamithil/features/address/presentation/widgets/address_widget.dart';
import 'package:almasar_alamithil/features/language/presentation/provider/language_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/app_lotties.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/widgets/loading_animation_widget.dart';

class AddressesListWidget extends StatefulWidget {
  const AddressesListWidget({super.key});

  @override
  State<AddressesListWidget> createState() => _AddressesListWidgetState();
}

class _AddressesListWidgetState extends State<AddressesListWidget> {
  AddressEntity? _addressEntity;

  @override
  void initState() {
    super.initState();
    _addressEntity = Constants.globalContext()
        .read<AddressSelectorProvider>()
        .selectedEntity;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AddressProvider>();
    final addressSelectorProvider = context.read<AddressSelectorProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
      child: Builder(
        builder: (context) {
          if (provider.data == null) {
            return Center(child: LoadingAnimationWidget(gif: AppLottie.loading));
          } else if (provider.data!.isEmpty) {
            return Center(
              child: Text(
                LanguageProvider.translate('address', 'no_addresses'),
                style: context.text.titleMedium!.copyWith(
                  color: context.colors.primary,
                ),
              ),
            );
          } else {
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    LanguageProvider.translate('address', 'select_address'),
                    style: context.text.titleMedium,
                  ),
                  SizedBox(height: 12.h),
                  ...List.generate(provider.data!.length, (index) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: AddressWidget(
                        entity: provider.data![index],
                        onTap: () {
                          setState(() {
                            _addressEntity = provider.data![index];
                          });
                        },
                        isSelected:
                            _addressEntity?.id == provider.data![index].id,
                        readOnly: false,
                      ),
                    );
                  }),
                  SizedBox(height: 24.h),
                  ButtonWidget(
                    onTap: () {
                      if (_addressEntity != null) {
                        addressSelectorProvider.onSelect(_addressEntity!);
                        navPop();
                      }
                    },
                    text: 'confirm_address',
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
