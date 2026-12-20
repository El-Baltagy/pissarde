part of '../AddEditEmloyee_screen.dart';

/// Extracted mini widget: [TypeSelector]
class TypeSelector extends StatelessWidget {
  const TypeSelector({
    super.key,
    required this.selectedNotifier,
    this.field,
    this.preselectValue,
  });
  final ValueNotifier<List<int>> selectedNotifier;
  final (GlobalKey<FormFieldState<dynamic>>, FocusNode?)? field;
  final String? preselectValue;
 static List<UIApiKeys<String>> list = [
    UIApiKeys('sales'.tr(), 'sales', secUiTxt: ''.tr()),
    UIApiKeys('administrative'.tr(), 'administrative'),

   UIApiKeys('warehouse'.tr(), 'warehouse' ),
   UIApiKeys('laboratory'.tr(), 'laboratory' ),
   UIApiKeys('driver'.tr(), 'driver' ),

  ];
  @override
  Widget build(BuildContext context) {


    if (preselectValue != null &&
        selectedNotifier.value.isEmpty &&
        list.isNotEmpty) {
      final idx = list.indexWhere((e) => e.apiValue == preselectValue);
      if (idx != -1) {
        selectedNotifier.value = [idx];
      }
    }

    return BottomSheetSelector(
      listChoices: list,
      selectedNotifier: selectedNotifier,
      isMultiSelect: false,

      title: 'employee_type'.tr(),
      field: field,
    );
  }
}
