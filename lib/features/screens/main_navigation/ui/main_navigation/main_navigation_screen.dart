import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/base/base_cubit.dart';
import 'package:newf/core/base/base_state.dart';
import 'package:newf/core/constants/app_locator.dart';
import 'package:newf/core/shared/widgets/entrance_fader.dart';
import 'package:newf/core/shared/widgets/upgrader_app_widget.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/login/controller/login_state.dart';
import 'package:newf/features/screens/main_navigation/controller/main_navigation_cubit.dart';
import 'package:newf/features/screens/notifications/controller/notifications_cubit.dart';
import 'package:newf/features/screens/profile/controller/profile_cubit.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import '../../../login/controller/login_cubit.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/main.dart';
import 'package:newf/features/screens/home/ui/home/home_screen.dart';
import 'package:newf/features/screens/notifications/ui/notifications/notifications_screen.dart';
import 'package:newf/features/screens/profile/ui/profile/profile_screen.dart';
import 'package:newf/features/screens/requests/ui/requests/requests_screen.dart';
part 'main_navigation_base_state.dart';
part 'widgets/custom_bottom_nav_bar.dart';


@RoutePage()
class MainNavigationPage extends StatefulWidget implements AutoRouteWrapper {
  const MainNavigationPage({super.key, required this.args});
  final MainNavigationRouteArgs args;

  @override
  Widget wrappedRoute(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<MainNavigationCubit>(
          lazy: false,
          create: (context) => AppLocator()()(),
        ),
        BlocProvider<LoginCubit>(
          lazy: false,
          create: (context) => AppLocator()()(),
        ),
        BlocProvider<NotificationsCubit>(
          lazy: false,
          create: (context) => AppLocator()()(),
        ),
        BlocProvider<ProfileCubit>(
          lazy: false,
          create: (context) => AppLocator()()(),
        ),
      ],
      child: this,
    );
  }

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends MainNavigationPageBaseState {
  // Pages are created lazily: only the initially selected tab is built up front,
  // the rest are created (and their init runs) the first time their icon is pressed.
  late final List<Widget?> _pages;

  @override
  void initState() {
    super.initState();
    final initialIndex = widget.args.initialIndex ?? 0;
    _pages = List<Widget?>.filled(CustomBottomNavBar.listBottom(loginCubit ).length, null);
    _pages[initialIndex] = _createPage(initialIndex);
  }
  Widget _createPage(int index)=>CustomBottomNavBar.listBottom(loginCubit  )[index].widget;

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listenWhen: (previous, current) =>
          current is ProfileLoaded &&
          (previous is! ProfileLoaded ||
              previous.appVersionState != current.appVersionState),
      listener: (context, state) {
        if (state is ProfileLoaded &&
            state.appVersionState is Success<AppUpgrade>) {
          final data = (state.appVersionState as Success<AppUpgrade>).data;
          AppUpgradeHelper.checkAndShowUpgradeDialog(context, data);
        }
      },
      child: BlocListener<MainNavigationCubit, MainNavigationState>(
      listenWhen: (previous, current) =>
          current is MainNavigationLoaded &&
          (previous is! MainNavigationLoaded ||
              previous.selectedIndex != current.selectedIndex),
      listener: (context, state) {
        if (state is! MainNavigationLoaded) return;
        final index = state.selectedIndex;
        final isNew = _pages[index] == null;
        if (isNew) {
          setState(() {
            _pages[index] = _createPage(index);
          });
        } else if (index == 1) {
          notificationsCubit.getNotificationFunc(Reload());
        }
      },
      child: BlocBuilder<LoginCubit, LoginState>(
        buildWhen: (previous, current) => current is GetProfileState,
        builder: (context, loginState) {
          if (loginState is GetProfileState) {
            if (loginState.baseEmit is Loading) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            if (loginState.baseEmit is ErrorState) {
              final failure = (loginState.baseEmit as ErrorState).failure;
              return Scaffold(

                body: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppPadding.p24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: AppSizes.s16,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          color: AppColors.notificationRed,
                          size: AppSizes.s48,
                        ),
                        Text(
                          failure.message,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.font14Regular,
                        ),
                        ElevatedButton(
                          onPressed: () => loginCubit.getProfileFunc(Reload()),
                          child: const Text('إعادة المحاولة'),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }
          }

          return BlocBuilder<MainNavigationCubit, MainNavigationState>(
            builder: (context, state) {
              final selectedIndex = state is MainNavigationLoaded ? state.selectedIndex : 0;

              return Scaffold(
                extendBody: true,
                body: IndexedStack(
                  index: selectedIndex,
                  children: _pages
                      .map((p) => p ?? const SizedBox.shrink())
                      .toList(),
                ),
                // floatingActionButton: FloatingActionButton(heroTag: null, onPressed: () {
                //   context.push(OnBoardingRoute(args: .new()));
                // },),
                bottomNavigationBar: EntranceFader(
                  dx: 0,
                  dy:  32,
                  child: CustomBottomNavBar(
                    currentIndex: selectedIndex,
                    onTap: (index) {
                      mainNavigationCubit.changeTab(index);
                    }, loginCubit: loginCubit
                  ),
                ),
              );
            },
          );
        },
      ),
    ),
    );
  }
}
