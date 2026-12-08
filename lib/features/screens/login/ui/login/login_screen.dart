import 'package:auto_route/auto_route.dart';
import 'package:device_unique_id/device_unique_id.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_assets.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/extension/form_auto_scroll.dart';
import 'package:newf/core/mock/mock_data_manager.dart';
import 'package:newf/core/shared/widgets/entrance_fader.dart';
import 'package:newf/core/shared/widgets/loading_widget_app.dart';
import 'package:newf/core/shared/widgets/text_inputs/email_text_input_data.dart';
import 'package:newf/core/shared/widgets/text_inputs/password_text_input_data.dart';
import 'package:newf/core/shared/widgets/text_inputs/text_input_widget.dart';
 import 'package:newf/core/theming/app_colors.dart';
 import 'package:newf/core/theming/app_text_styles.dart';
 import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/login/controller/login_cubit.dart';
import 'package:newf/features/screens/login/controller/login_state.dart';
import 'package:newf/features/screens/login/data/model/login_res/login_res.dart';
 import '../../../../../core/shared/widgets/text_inputs/phone_text_input_data.dart';
import '../../data/model/login_req_param.dart';
 part 'login_base_state.dart';

@RoutePage()
class LoginPage extends StatefulWidget implements AutoRouteWrapper {
  const LoginPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (context) => LoginCubit(AppLocator()()()),
      child: this,
    );
  }

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends LoginPageBaseState {
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: loginCubitListener,
      child: Form(
        key: formKey,
        child: Scaffold(
          backgroundColor: context.theme.scaffoldBackgroundColor,
          body: EntranceFader(
            dx: context.locale.languageCode=='ar'?32:-32,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
                  child: Column(
                    spacing: AppSizes.s16,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      Image.asset(AppAssets.imagesLogoPng, height: 120),
                      Text(
                        'Pissarde Team',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.font20Bold.copyWith(
                          color: context.theme.primaryColor,
                        ),
                      ),
                      const SizedBox(height: AppSizes.s10),

                      // Toggle tab: Email or Phone
                      ValueListenableBuilder<int>(
                        valueListenable: selectedTabNotifier,
                        builder: (context, selectedTab, _) {
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.roleSwitchBg,
                              borderRadius: BorderRadius.circular(AppSizes.r12),
                            ),
                            child: Row(
                              children: ['email', 'phone'].asMap().entries.map((entry) {
                                final index = entry.key;
                                final label = entry.value;

                                return _TabButton(
                                  label: label.tr(),
                                  isSelected: selectedTab == index,
                                  onTap: () => selectedTabNotifier.value = index,
                                );
                              }).toList()
                            ),
                          );
                        },
                      ),
                      SizedBox.shrink(),

                      ValueListenableBuilder<int>(
                        valueListenable: selectedTabNotifier,
                        builder: (context, selectedTab, _) {
                          if (selectedTab == 0) {
                            return TextInputWidget(
                              data: EmailInputData(
                                controller: emailController,
                                field: field1,
                              ),
                            );
                          }
                          //phoneControllerNotifier
                          return ValueListenableBuilder(valueListenable: phoneControllerNotifier, builder: (context, phoneControllerValue, child) {
                            return TextInputWidget(
                              data: PhoneInputData(
                                 hint:phoneControllerValue .trim().isEmpty ? null : 'phone'.tr(),
                                isLabel: phoneControllerValue .trim().isNotEmpty ,
                                controller: phoneController,
                                field: field3,
                              ),
                            );
                          },);
                        },
                      ),

                      TextInputWidget(
                        data: PasswordInputData(
                          controller: passwordController,
                          field: field2,
                        ),
                      ),


                      // Login Button
                      BlocBuilder<LoginCubit, LoginState>(
                        builder: (context, state) {
                          final isLoading =
                              state is LoginResState && state.baseEmit is Loading;
                          return ElevatedButton(
                            onPressed: () async {
                              if (isLoading) return;
                              if (await formKey.validateAndScroll(
                                context,
                                listRecorder: [field1,field3, field2],
                              )) {

                                await argData.login(
                                  parameter: LoginReqParam(
                                    email: (selectedTabNotifier.value == 0 ? emailController.text.trim() : phoneController.text.trim()),
                                    password: passwordController.text.trim(),
                                    device_id: await DeviceUniqueId.getDeviceId(),
                                  ),
                                );

                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                vertical: AppPadding.p16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppSizes.r12),
                              ),
                              backgroundColor: context.theme.primaryColor,
                            ),
                            child: isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: LoadingWidgetApp(),
                                  )
                                : Text(
                                    'login'.tr(),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }


}
class _TabButton extends StatelessWidget {
  const _TabButton({required this.label, required this.isSelected, required this.onTap});
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: AppPadding.p12),
          decoration: BoxDecoration(
            color: isSelected ? context.theme.primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(AppSizes.r12),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: AppTextStyles.font14SemiBold.copyWith(
              color: isSelected ? AppColors.roleSwitchSelectedBg : AppColors.lightTextSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
