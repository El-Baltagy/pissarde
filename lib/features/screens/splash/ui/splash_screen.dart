import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/app/route.dart';
import 'package:newf/core/constants/app_assets.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/storage/storage_helper.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/splash/ui/widgets/loading_dots.dart';
import 'package:package_info_plus/package_info_plus.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim, _scaleAnim;
  Timer? _navigationTimer;
  String _versionText = '';

  @override
  void initState() {
    super.initState();
    _loadAppVersion();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();

    // Navigate based on onboarding and auth status
    _navigationTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) {
        context.replace(MainNavigationRoute(args: MainNavigationRouteArgs.noArgs()));
      }
    });
  }

  /// Loads the app version and build number from the native platform.
  Future<void> _loadAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (!mounted) return;
    // final build = info.buildNumber.isNotEmpty ? '+${info.buildNumber}' : '';
    setState(() {
      _versionText = 'V ${info.version}';
    });
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFF0FAFA),
                  Colors.white,
                  Color(0xFFFFF8F6),
                ],
              ),
            ),
          ),

          // Subtle top arc decoration
          Positioned(
            top: -80,
            left: -80,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).primaryColor.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -60,
            right: -60,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGoldStart.withValues(alpha: 0.07),
              ),
            ),
          ),

          // Center content
          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: AppSizes.s32,
                  children: [
                    // Logo
                    Image.asset(
                      AppAssets.imagesLogoPng,
                      width: 200,
                      height: 200,
                    ),
                    // Animated loading dots
                    const LoadingDots(),
                  ],
                ),
              ),
            ),
          ),

          // Bottom version tag
          Positioned(
            bottom: AppSizes.s32,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Text(
                _versionText,
                textAlign: TextAlign.center,
                style: AppTextStyles.font12Regular.copyWith(
                  color: AppColors.contractorGreyText,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ]
      ),
    );
  }
}
