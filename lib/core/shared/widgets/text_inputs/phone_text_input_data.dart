import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/Material.dart';
import 'package:flutter/services.dart';
import 'package:newf/core/shared/widgets/text_inputs/base_text_input_data.dart';

class PhoneInputData extends BaseTextInputData {
  PhoneInputData({
    super.controller,
    super.isLabel,
    IconData? icon,
    String? hint,
    super.field
  }) : super(
    icon: Icons.phone,
     keyboardType:  .phone,
     labelText: hint??'phone_hint'.tr(),
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
 LengthLimitingTextInputFormatter(11)
    ],

    validator: (value) {
      if (value?.isEmpty == true) {
        return "can't_be_empty".tr();
      }
      if ((value?.length??0)> 11) {
        return "max_allowed_is_11_characters".tr();
      }
      return null;
    },
  );
}