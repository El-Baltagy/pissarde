import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:newf/core/constants/app_assets.dart';
import 'package:newf/core/extension/context.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/features/screens/profile/data/model/app_upgrade/app_upgrade.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUpgradeHelper {
  static bool _isDialogShown = false;

  /// Compares the running app version/build against [upgrade] and shows
  /// [UpgraderAppWidget] when a newer version is available.
  static Future<void> checkAndShowUpgradeDialog(
    BuildContext context,
    AppUpgrade? upgrade,
  ) async {
    if (upgrade == null || _isDialogShown) return;
    if (!Platform.isAndroid && !Platform.isIOS) return;

    final packageInfo = await PackageInfo.fromPlatform();
    if (!context.mounted) return;

    final currentVersion = packageInfo.version;

    final String serverVersion ;
    final bool forceUpdate  ;
    final String? storeUrl;

    if (Platform.isAndroid) {
      serverVersion = upgrade.android_version;
      forceUpdate = upgrade.android_force_update;
      storeUrl = upgrade.android_store_url;
    } else {
      serverVersion = upgrade.ios_version;
      forceUpdate = upgrade.ios_force_update;
      storeUrl = upgrade.ios_store_url;
    }

    if (!_shouldUpdate(
      currentVersion: currentVersion,
      serverVersion: serverVersion,
    )) {
      return;
    }

    _isDialogShown = true;
    final canIgnore = !forceUpdate;
    await showDialog<void>(
      context: context,
      barrierDismissible: canIgnore,
      builder: (_) => PopScope(
        canPop: canIgnore,
        child: UpgraderAppWidget(
          canIgnore: canIgnore,
          storeUrl: storeUrl,
          packageName: packageInfo.packageName,
        ),
      ),
    );
    _isDialogShown = false;
  }

  static bool _shouldUpdate({
    required String currentVersion,
    required String serverVersion,
  }) {
    final currentParts = currentVersion.split('.').map(int.parse).toList();
    final serverParts = serverVersion.split('.').map(int.parse).toList();

    for (var i = 0; i < currentParts.length; i++) {
      if (i >= serverParts.length) return false;
      if (currentParts[i] < serverParts[i]) return true;
      if (currentParts[i] > serverParts[i]) return false;
    }

    return serverParts.length > currentParts.length;
  }


}

class UpgraderAppWidget extends StatelessWidget {
  const UpgraderAppWidget({
    super.key,
    required this.canIgnore,
    this.storeUrl,
    required this.packageName,
  });

  final bool canIgnore;
  final String? storeUrl;
  final String  packageName;

  Future<void> _redirectToStore() async {
    final trimmed = storeUrl?.trim();
    final String? targetUrl;
    if (trimmed != null && trimmed.isNotEmpty) {
      targetUrl = trimmed;
    } else if   (Platform.isAndroid)  {
      targetUrl = 'https://play.google.com/store/apps/details?id=$packageName';
    } else if   (Platform.isIOS)  {
      targetUrl = 'https://apps.apple.com/us/app/pissarde-team/id6841560988';
    } else {
      targetUrl = null;
    }

    if (targetUrl == null) return;
    final uri = Uri.tryParse(targetUrl);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = context.theme.primaryColor;
    return AlertDialog(
      backgroundColor: AppColors.cardBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.r16),
      ),
      content: SizedBox(
        width: context.width,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (canIgnore)
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Padding(
                        padding: EdgeInsets.all(AppPadding.p4),
                        child: Icon(
                          Icons.close,
                          color: AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              Padding(
                padding: const EdgeInsets.only(top: AppPadding.p8),
                child: Image.asset(
                  AppAssets.imagesLogoPng,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: AppPadding.p16),
                child: Text(
                  'update_available_message'.tr(),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.font14Medium.copyWith(
                    color: primary,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.s16),
              SizedBox(
                width: 160,
                height: 45,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: AppColors.roleSwitchSelectedBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.r12),
                    ),
                  ),
                  onPressed: _redirectToStore,
                  child: Text(
                    'update_now'.tr(),
                    style: AppTextStyles.font14Bold.copyWith(
                      color: AppColors.roleSwitchSelectedBg,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
