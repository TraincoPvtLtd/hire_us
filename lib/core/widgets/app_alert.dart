import 'package:flutter/material.dart';
import 'package:hire_us/core/theme/app_colors.dart';

enum AppAlertType {
  success,
  error,
  warning,
  info,
}

class AppAlert {
  AppAlert._();

  static OverlayEntry? _currentEntry;

  // Context නැතුව API/Repository layers වලින් alert පෙන්නන්න
  // MaterialApp(navigatorKey: AppAlert.navigatorKey) එකට දාන්න
  static final GlobalKey<NavigatorState> navigatorKey =
  GlobalKey<NavigatorState>();

  static void show(
      BuildContext context, {
        required String message,
        String? title,
        AppAlertType type = AppAlertType.info,
        Duration duration = const Duration(seconds: 3),
        VoidCallback? onTap,
        String? actionLabel,
        VoidCallback? onAction,
      }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true) ??
        navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _insert(
      overlay: overlay,
      message: message,
      title: title,
      type: type,
      duration: duration,
      onTap: onTap,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  static void showGlobal({
    required String message,
    String? title,
    AppAlertType type = AppAlertType.info,
    Duration duration = const Duration(seconds: 3),
    VoidCallback? onTap,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _insert(
      overlay: overlay,
      message: message,
      title: title,
      type: type,
      duration: duration,
      onTap: onTap,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }

  static void success(
      BuildContext context,
      String message, {
        String? title,
        Duration duration = const Duration(seconds: 3),
        VoidCallback? onTap,
        String? actionLabel,
        VoidCallback? onAction,
      }) =>
      show(
        context,
        message: message,
        title: title ?? 'Success',
        type: AppAlertType.success,
        duration: duration,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
      );

  static void error(
      BuildContext context,
      String message, {
        String? title,
        Duration duration = const Duration(seconds: 4),
        VoidCallback? onTap,
        String? actionLabel,
        VoidCallback? onAction,
      }) =>
      show(
        context,
        message: message,
        title: title ?? 'Something went wrong',
        type: AppAlertType.error,
        duration: duration,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
      );

  static void warning(
      BuildContext context,
      String message, {
        String? title,
        Duration duration = const Duration(seconds: 3),
        VoidCallback? onTap,
        String? actionLabel,
        VoidCallback? onAction,
      }) =>
      show(
        context,
        message: message,
        title: title ?? 'Warning',
        type: AppAlertType.warning,
        duration: duration,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
      );

  static void info(
      BuildContext context,
      String message, {
        String? title,
        Duration duration = const Duration(seconds: 3),
        VoidCallback? onTap,
        String? actionLabel,
        VoidCallback? onAction,
      }) =>
      show(
        context,
        message: message,
        title: title ?? 'Notice',
        type: AppAlertType.info,
        duration: duration,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
      );

  static void dismiss() {
    final entry = _currentEntry;
    _currentEntry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
  }

  static void _insert({
    required OverlayState overlay,
    required String message,
    String? title,
    required AppAlertType type,
    required Duration duration,
    VoidCallback? onTap,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    dismiss();

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _AppAlertToast(
        message: message,
        title: title,
        type: type,
        duration: duration,
        onTap: onTap,
        actionLabel: actionLabel,
        onAction: onAction,
        onClose: () {
          if (identical(_currentEntry, entry)) {
            _currentEntry = null;
          }
          if (entry.mounted) {
            entry.remove();
          }
        },
      ),
    );

    _currentEntry = entry;
    overlay.insert(entry);
  }
}

class _AlertStyle {
  final Color accent;
  final Color accentEnd;
  final Color iconColor;
  final Color bgTint;
  final IconData icon;

  const _AlertStyle({
    required this.accent,
    required this.accentEnd,
    required this.iconColor,
    required this.bgTint,
    required this.icon,
  });

  static _AlertStyle of(AppAlertType type) {
    switch (type) {
      case AppAlertType.success:
        return _AlertStyle(
          accent: AppColors.success,
          accentEnd: Color.lerp(AppColors.success, AppColors.textPrimary, 0.16)!,
          iconColor: Color.lerp(AppColors.success, AppColors.textPrimary, 0.18)!,
          bgTint: AppColors.success.withValues(alpha: 0.12),
          icon: Icons.check_circle_rounded,
        );
      case AppAlertType.error:
        return _AlertStyle(
          accent: AppColors.error,
          accentEnd: Color.lerp(AppColors.error, AppColors.textPrimary, 0.12)!,
          iconColor: AppColors.error,
          bgTint: AppColors.error.withValues(alpha: 0.10),
          icon: Icons.error_rounded,
        );
      case AppAlertType.warning:
        return _AlertStyle(
          accent: AppColors.accent,
          accentEnd: AppColors.accentDark,
          iconColor: AppColors.accentDark,
          bgTint: AppColors.accent.withValues(alpha: 0.12),
          icon: Icons.warning_amber_rounded,
        );
      case AppAlertType.info:
        return const _AlertStyle(
          accent: AppColors.primary,
          accentEnd: AppColors.primaryDark,
          iconColor: AppColors.primary,
          bgTint: AppColors.primaryLight,
          icon: Icons.info_rounded,
        );
    }
  }
}

class _AppAlertToast extends StatefulWidget {
  final String message;
  final String? title;
  final AppAlertType type;
  final Duration duration;
  final VoidCallback? onTap;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback onClose;

  const _AppAlertToast({
    required this.message,
    this.title,
    required this.type,
    required this.duration,
    this.onTap,
    this.actionLabel,
    this.onAction,
    required this.onClose,
  });

  @override
  State<_AppAlertToast> createState() => _AppAlertToastState();
}

class _AppAlertToastState extends State<_AppAlertToast>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _progressController;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  final Key _dismissKey = UniqueKey();
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      reverseDuration: const Duration(milliseconds: 220),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -1.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeIn,
      ),
    );

    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
      value: 1.0,
    );

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        _dismissWithAnimation();
      }
    });

    _controller.forward();
    if (widget.duration > Duration.zero) {
      _progressController.reverse();
    }
  }

  void _pauseProgress() {
    if (!_isDismissing && _progressController.isAnimating) {
      _progressController.stop();
    }
  }

  void _resumeProgress() {
    if (!_isDismissing && mounted && _progressController.value > 0) {
      _progressController.reverse();
    }
  }

  void _dismissWithAnimation() {
    if (_isDismissing || !mounted) return;
    _isDismissing = true;
    _progressController.stop();
    _controller.reverse().whenComplete(() {
      if (mounted) {
        widget.onClose();
      }
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = _AlertStyle.of(widget.type);
    final topInset = MediaQuery.viewPaddingOf(context).top;
    final hasAction = widget.actionLabel != null &&
        widget.actionLabel!.isNotEmpty &&
        widget.onAction != null;

    return Positioned(
      top: topInset + 12,
      left: 16,
      right: 16,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Material(
            color: Colors.transparent,
            child: SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Dismissible(
                    key: _dismissKey,
                    direction: DismissDirection.up,
                    onDismissed: (_) {
                      _isDismissing = true;
                      _progressController.stop();
                      widget.onClose();
                    },
                    child: GestureDetector(
                      onTapDown: (_) => _pauseProgress(),
                      onTapUp: (_) => _resumeProgress(),
                      onTapCancel: _resumeProgress,
                      onTap: widget.onTap == null
                          ? null
                          : () {
                        widget.onTap!();
                        _dismissWithAnimation();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: AppColors.border,
                            width: 1.0,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: style.accent.withValues(alpha: 0.22),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                            BoxShadow(
                              color:
                              AppColors.textPrimary.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(17),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding:
                                const EdgeInsets.fromLTRB(12, 12, 8, 12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Icon badge
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: style.bgTint,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: style.accent
                                              .withValues(alpha: 0.20),
                                          width: 0.8,
                                        ),
                                      ),
                                      child: Icon(
                                        style.icon,
                                        color: style.iconColor,
                                        size: 22,
                                      ),
                                    ),
                                    const SizedBox(width: 12),

                                    // Title & message
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          if (widget.title != null &&
                                              widget.title!.isNotEmpty) ...[
                                            Text(
                                              widget.title!,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.textPrimary,
                                                height: 1.15,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                          ],
                                          Text(
                                            widget.message,
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.textSecondary,
                                              height: 1.25,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Optional action button (e.g. Retry)
                                    if (hasAction) ...[
                                      const SizedBox(width: 8),
                                      Material(
                                        color: style.bgTint,
                                        borderRadius: BorderRadius.circular(10),
                                        child: InkWell(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          onTap: () {
                                            widget.onAction!();
                                            _dismissWithAnimation();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 6,
                                            ),
                                            child: Text(
                                              widget.actionLabel!,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w600,
                                                color: style.iconColor,
                                                height: 1.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],

                                    // Close button
                                    IconButton(
                                      onPressed: _dismissWithAnimation,
                                      icon: const Icon(
                                        Icons.close_rounded,
                                        size: 18,
                                        color: AppColors.textSecondary,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 30,
                                        minHeight: 30,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Bottom auto-dismiss gradient progress bar
                              Container(
                                width: double.infinity,
                                height: 3.5,
                                color: AppColors.background,
                                child: AnimatedBuilder(
                                  animation: _progressController,
                                  builder: (context, _) {
                                    return Align(
                                      alignment: Alignment.centerLeft,
                                      child: FractionallySizedBox(
                                        widthFactor: _progressController.value
                                            .clamp(0.0, 1.0),
                                        child: Container(
                                          height: 3.5,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                style.accent,
                                                style.accentEnd,
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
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
          ),
        ),
      ),
    );
  }
}