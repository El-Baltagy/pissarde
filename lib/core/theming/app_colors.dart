import 'package:flutter/material.dart';

import '../shared/methods/hex_color.dart';

abstract class AppColors {

   static const Color transparent = Colors.transparent;
   static const Color green = Colors.green;
   static const Color blue = Colors.blue;
   static const Color gold = Color(0xFFE2BE7F);
   static const Color red = Colors.red;
   static const Color primaryGoldStart = Color(0xFFB9808F);
   static const Color contractorGreen = Color(0xFF48BB78);

   static const Color contractorGreyText = Color(0xFF6B7075);

   // Brand Palette (from design_system.pdf)
   static const Color brandPrimary = Color(0xFF8E646F);
   static const Color brandSecondary = Color(0xFFB9808F);
   static const Color brandCharcoal = Color(0xFF494C50);
   static const Color brandDeep = Color(0xFF6E4B54);
   static const Color brandSoftTint = Color(0xFFF5EBEF);

   static const LinearGradient brandGradient = LinearGradient(
     colors: [brandPrimary, brandSecondary],
     begin: Alignment.topLeft,
     end: Alignment.bottomRight,
   );

   static const LinearGradient brandHeaderGradient = LinearGradient(
     colors: [brandPrimary, brandCharcoal],
     begin: Alignment.topLeft,
     end: Alignment.bottomRight,
   );

   // Light Mode Colors
   static const Color primaryLightColor = brandPrimary;
   static const Color secondryLightColor = brandSecondary;
   static const Color lightBackground = Color(0xFFFFFFFF);
   static const Color lightSurface = Color(0xFFFAF7F8);
   static const Color lightTextPrimary = brandCharcoal;
   static const Color lightTextSecondary = Color(0xFF6B7075);
   static const Color lightBorder = Color(0xFFEBE3E5);


   // Dark Mode Colors
   static Color primaryDarkColor = brandSecondary;
   static const Color secondryDarkColor = brandPrimary;

   static const Color darkBackground = Color(0xFF161719);
   static const Color darkSurface = Color(0xFF212326);
   static const Color darkTextPrimary = Color(0xFFF7FAFC);
   static const Color darkTextSecondary = Color(0xFFA0AEC0);
   static const Color darkBorder = Color(0xFF36393D);

   // Attendance Design Colors
   static const Color headerBackground = brandPrimary;
   static const Color headerBadgeBg = Color(0xFFA07480);
   static const Color headerTimeDateBg = Color(0xFF7B545E);

   static const Color notificationRed = Color(0xFFEF4444);
   // static const Color onlineGreen = Color(0xFF10B981);
   static   Color onlineGreen = HexColor("#8e646f");

   static const Color roleSwitchBg = Color(0xFFF5EFF1);
   static const Color roleSwitchSelectedBg = Color(0xFFFFFFFF);
   static const Color roleSwitchSelectedText = brandPrimary;
   static const Color roleSwitchUnselectedText = brandCharcoal;
   static const Color cardBackground = Color(0xFFFFFFFF);
   static const Color cardBorder = Color(0xFFF0E8EA);
   static const Color commitmentBadgeBg = Color(0xFFF5EBEF);
   static const Color commitmentBadgeText = brandPrimary;
   static const Color statusPresentBg = Color(0xFFE8F7F0);
   static const Color statusPresentText = Color(0xFF059669);
   static const Color statusLateBg = Color(0xFFFEF3C7);
   static const Color statusLateText = Color(0xFFD97706);
   static const Color statusAbsentBg = Color(0xFFFEE2E2);
   static const Color statusAbsentText = Color(0xFFDC2626);
   static const Color statusLeaveBg = Color(0xFFE0F2FE);
   static const Color statusLeaveText = Color(0xFF0284C7);
   static const Color alertWarningBg = Color(0xFFFFFBEB);
   static const Color alertWarningText = Color(0xFFB45309);
   static const Color alertWarningBorder = Color(0xFFFDE68A);
   static const Color primaryActionRed = Color(0xFFDC2626);
   static const Color gpsRadarBg = Color(0xFF0B192C);
   static const Color gpsRadarGrid = Color(0xFF1E293B);
   static const Color gpsRadarCircle = Color(0xFF0D9488);
   static const Color gpsRadarIndicator = Color(0xFF14B8A6);
   static const Color gpsTagBg = Color(0xFFE6F4EA);
   static const Color gpsTagText = Color(0xFF137333);
   static const Color policyCardBg = Color(0xFFF9F3F5);
   static const Color policyCardBorder = Color(0xFFEBDCE1);
   static const Color policyCardText = brandPrimary;
   static const Color bottomNavActive = brandPrimary;
   static const Color bottomNavInactive = Color(0xFF8D9297);
   static const Color bottomNavBg = Color(0xFFFFFFFF);
   static const Color metricContainerBg = Color(0xFFFAF7F8);
   static const Color metricBorder = Color(0xFFEBE3E5);
   static const Color tagReviewBg = Color(0xFFFEF3C7);
   static const Color tagReviewText = Color(0xFFB45309);
   static const Color tagApprovedBg = Color(0xFFD1FAE5);
   static const Color tagApprovedText = Color(0xFF065F46);
}
