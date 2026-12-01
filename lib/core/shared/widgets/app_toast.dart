import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:newf/core/theming/app_colors.dart';
import 'package:newf/core/theming/app_text_styles.dart';
import 'package:newf/core/theming/app_values.dart';
import 'package:newf/main.dart';

/// Displays and manages themed floating overlay toasts matching the app's
/// card, color, and typography design system.
class AppToast {
  AppToast._();

  static OverlayEntry? _currentEntry;
  static _AppToastViewState? _currentState;

  /// Shows a floating toast over the root [Overlay], replacing any active toast.
  static void show(
    BuildContext context, {
    required String message,
    bool isSuccess = true,
    Color? backgroundColor,
    Color? textColor,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Duration duration = const Duration(seconds: 3),
  }) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) return;

    final overlay =
        Overlay.maybeOf(context, rootOverlay: true) ??
        navigatorKey.currentState?.overlay;
    if (overlay == null || !overlay.mounted) return;

    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.maybeOf(context) ?? MediaQuery.of(overlay.context);
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;

    dismissImmediately();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _AppToastOverlayPositioner(
        gravity: gravity,
        viewPadding: mediaQuery.padding,
        viewInsets: mediaQuery.viewInsets,
        textDirection: textDirection,
        child: _AppToastView(
          message: trimmed,
          isSuccess: isSuccess,
          isDark: theme.brightness == Brightness.dark,
          backgroundColor: backgroundColor,
          textColor: textColor,
          gravity: gravity,
          duration: duration,
          onAttachState: (state) => _currentState = state,
          onDismissed: () {
            if (_currentEntry == entry) {
              _currentEntry = null;
              _currentState = null;
            }
            if (entry.mounted) {
              entry.remove();
            }
          },
        ),
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
  }

  /// Dismisses the currently visible toast immediately without waiting for
  /// its exit animation, ensuring clean replacement on rapid calls.
  static void dismissImmediately() {
    _currentState?.cancelTimers();
    _currentState = null;
    final entry = _currentEntry;
    _currentEntry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
  }
}

class _AppToastOverlayPositioner extends StatelessWidget {
  const _AppToastOverlayPositioner({
    required this.gravity,
    required this.viewPadding,
    required this.viewInsets,
    required this.textDirection,
    required this.child,
  });

  final ToastGravity gravity;
  final EdgeInsets viewPadding;
  final EdgeInsets viewInsets;
  final TextDirection textDirection;
  final Widget child;

  bool get _isTop =>
      gravity == ToastGravity.TOP ||
      gravity == ToastGravity.TOP_LEFT ||
      gravity == ToastGravity.TOP_RIGHT;

  bool get _isCenter =>
      gravity == ToastGravity.CENTER ||
      gravity == ToastGravity.CENTER_LEFT ||
      gravity == ToastGravity.CENTER_RIGHT;

  @override
  Widget build(BuildContext context) {
    final Alignment alignment;
    final EdgeInsets positionPadding;

    if (_isTop) {
      alignment = Alignment.topCenter;
      positionPadding = EdgeInsets.only(
        top: viewPadding.top + AppPadding.p16,
        left: AppPadding.p16,
        right: AppPadding.p16,
      );
    } else if (_isCenter) {
      alignment = Alignment.center;
      positionPadding = const EdgeInsets.symmetric(horizontal: AppPadding.p16);
    } else {
      alignment = Alignment.bottomCenter;
      positionPadding = EdgeInsets.only(
        bottom: viewInsets.bottom + viewPadding.bottom + AppPadding.p24,
        left: AppPadding.p16,
        right: AppPadding.p16,
      );
    }

    return Positioned.fill(
      child: Directionality(
        textDirection: textDirection,
        child: Padding(
          padding: positionPadding,
          child: Align(
            alignment: alignment,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppToastView extends StatefulWidget {
  const _AppToastView({
    required this.message,
    required this.isSuccess,
    required this.isDark,
    required this.gravity,
    required this.duration,
    required this.onAttachState,
    required this.onDismissed,
    this.backgroundColor,
    this.textColor,
  });

  final String message;
  final bool isSuccess;
  final bool isDark;
  final Color? backgroundColor;
  final Color? textColor;
  final ToastGravity gravity;
  final Duration duration;
  final void Function(_AppToastViewState state) onAttachState;
  final VoidCallback onDismissed;

  @override
  State<_AppToastView> createState() => _AppToastViewState();
}

class _AppToastViewState extends State<_AppToastView>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _progressController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  late final Animation<Offset> _slideAnimation;

  Timer? _dismissTimer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    widget.onAttachState(this);

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
      reverseDuration: const Duration(milliseconds: 220),
    );

    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    final curved = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    _fadeAnimation = curved;
    _scaleAnimation = Tween<double>(begin: 0.94, end: 1.0).animate(curved);

    final double slideDy;
    if (widget.gravity == ToastGravity.TOP ||
        widget.gravity == ToastGravity.TOP_LEFT ||
        widget.gravity == ToastGravity.TOP_RIGHT) {
      slideDy = -0.25;
    } else if (widget.gravity == ToastGravity.CENTER ||
        widget.gravity == ToastGravity.CENTER_LEFT ||
        widget.gravity == ToastGravity.CENTER_RIGHT) {
      slideDy = 0.0;
    } else {
      slideDy = 0.25;
    }

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, slideDy),
      end: Offset.zero,
    ).animate(curved);

    _entranceController.forward();
    _progressController.forward();
    _dismissTimer = Timer(widget.duration, _dismiss);
  }

  void cancelTimers() {
    _dismissTimer?.cancel();
    _dismissTimer = null;
  }

  Future<void> _dismiss() async {
    if (_isDismissing || !mounted) return;
    _isDismissing = true;
    cancelTimers();
    await _entranceController.reverse();
    if (mounted) {
      widget.onDismissed();
    }
  }

  @override
  void dispose() {
    cancelTimers();
    _entranceController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = widget.isDark;
    final bool isSuccess = widget.isSuccess;

    final Color accentColor = isSuccess
        ? (isDark ? AppColors.onlineGreen : AppColors.statusPresentText)
        : (isDark ? AppColors.notificationRed : AppColors.statusAbsentText);

    final Color iconBgColor = isSuccess
        ? (isDark
            ? AppColors.onlineGreen.withValues(alpha: 0.16)
            : AppColors.statusPresentBg)
        : (isDark
            ? AppColors.notificationRed.withValues(alpha: 0.16)
            : AppColors.statusAbsentBg);

    final Color cardBgColor = widget.backgroundColor ??
        (isDark ? AppColors.darkSurface : AppColors.cardBackground);

    final Color resolvedTextColor = widget.textColor ??
        (widget.backgroundColor != null
            ? (ThemeData.estimateBrightnessForColor(widget.backgroundColor!) ==
                    Brightness.dark
                ? AppColors.darkTextPrimary
                : AppColors.lightTextPrimary)
            : (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary));

    final Color borderColor = widget.backgroundColor != null
        ? resolvedTextColor.withValues(alpha: 0.14)
        : accentColor.withValues(alpha: isDark ? 0.30 : 0.22);

    final Color dismissIconColor = widget.textColor != null
        ? widget.textColor!.withValues(alpha: 0.7)
        : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: GestureDetector(
            onTap: _dismiss,
            onVerticalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (velocity.abs() > 150) {
                _dismiss();
              }
            },
            child: Semantics(
              liveRegion: true,
              label: widget.message,
              child: Container(
                decoration: BoxDecoration(
                  color: cardBgColor,
                  borderRadius: BorderRadius.circular(AppSizes.r16),
                  border: Border.all(color: borderColor, width: AppSizes.s1),
                  boxShadow: [
                    BoxShadow(
                      color: (isDark ? Colors.black : AppColors.lightTextPrimary)
                          .withValues(alpha: isDark ? 0.35 : 0.08),
                      blurRadius: AppSizes.s20,
                      offset: const Offset(0, 8),
                    ),
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.06),
                      blurRadius: AppSizes.s12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.r16 - 1),
                  child: Material(
                    type: MaterialType.transparency,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p14,
                            vertical: AppPadding.p12,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: AppSizes.s32 + AppSizes.s4,
                                height: AppSizes.s32 + AppSizes.s4,
                                decoration: BoxDecoration(
                                  color: widget.backgroundColor != null
                                      ? resolvedTextColor.withValues(alpha: 0.14)
                                      : iconBgColor,
                                  borderRadius:
                                      BorderRadius.circular(AppSizes.r10),
                                ),
                                child: Icon(
                                  isSuccess
                                      ? Icons.check_circle_rounded
                                      : Icons.error_rounded,
                                  color: widget.backgroundColor != null
                                      ? resolvedTextColor
                                      : accentColor,
                                  size: AppSizes.s20,
                                ),
                              ),
                              const SizedBox(width: AppSizes.s12),
                              Expanded(
                                child: Text(
                                  widget.message,
                                  style: AppTextStyles.font14Medium.copyWith(
                                    color: resolvedTextColor,
                                    height: 1.35,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: AppSizes.s8),
                              InkWell(
                                onTap: _dismiss,
                                borderRadius:
                                    BorderRadius.circular(AppSizes.r8),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppPadding.p4),
                                  child: Icon(
                                    Icons.close_rounded,
                                    color: dismissIconColor,
                                    size: AppSizes.s18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _progressController,
                          builder: (context, _) {
                            final remaining = (1.0 - _progressController.value)
                                .clamp(0.0, 1.0);
                            return Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: FractionallySizedBox(
                                widthFactor: remaining,
                                child: Container(
                                  height: 2.5,
                                  color: (widget.backgroundColor != null
                                          ? resolvedTextColor
                                          : accentColor)
                                      .withValues(alpha: 0.7),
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
      ),
    );
  }
}
