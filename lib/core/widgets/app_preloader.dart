import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hire_us/core/theme/app_colors.dart';
import 'package:hire_us/core/widgets/app_alert.dart';

class AppPreloader {
  AppPreloader._();

  static OverlayEntry? _entry;
  static final ValueNotifier<String?> _messageNotifier =
  ValueNotifier<String?>(null);
  static final ValueNotifier<String?> _subtitleNotifier =
  ValueNotifier<String?>(null);

  static bool get isShowing => _entry != null && _entry!.mounted;

  static void show(
      BuildContext context, {
        String? message,
        String? subtitle,
      }) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true) ??
        AppAlert.navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _showOnOverlay(overlay, message: message, subtitle: subtitle);
  }

  static void showGlobal({
    String? message,
    String? subtitle,
  }) {
    final overlay = AppAlert.navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _showOnOverlay(overlay, message: message, subtitle: subtitle);
  }

  static void updateMessage(String? message, {String? subtitle}) {
    _messageNotifier.value = message;
    if (subtitle != null) {
      _subtitleNotifier.value = subtitle;
    }
  }

  static void hide() {
    final entry = _entry;
    _entry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
  }

  static Future<T> wrap<T>(
      BuildContext context,
      Future<T> Function() action, {
        String? message,
        String? subtitle,
      }) async {
    show(context, message: message, subtitle: subtitle);
    try {
      return await action();
    } finally {
      hide();
    }
  }

  static Future<T> wrapGlobal<T>(
      Future<T> Function() action, {
        String? message,
        String? subtitle,
      }) async {
    showGlobal(message: message, subtitle: subtitle);
    try {
      return await action();
    } finally {
      hide();
    }
  }

  static void _showOnOverlay(
      OverlayState overlay, {
        String? message,
        String? subtitle,
      }) {
    _messageNotifier.value = message ?? 'Please wait...';
    _subtitleNotifier.value = subtitle;

    if (_entry != null && _entry!.mounted) {
      return;
    }

    final entry = OverlayEntry(
      builder: (_) => _AppPreloaderOverlay(
        messageListenable: _messageNotifier,
        subtitleListenable: _subtitleNotifier,
      ),
    );

    _entry = entry;
    overlay.insert(entry);
  }
}

class _AppPreloaderOverlay extends StatefulWidget {
  final ValueNotifier<String?> messageListenable;
  final ValueNotifier<String?> subtitleListenable;

  const _AppPreloaderOverlay({
    required this.messageListenable,
    required this.subtitleListenable,
  });

  @override
  State<_AppPreloaderOverlay> createState() => _AppPreloaderOverlayState();
}

class _AppPreloaderOverlayState extends State<_AppPreloaderOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entryController;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryController,
        curve: Curves.easeOutCubic,
      ),
    );
    _entryController.forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Material(
        color: Colors.transparent,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: ColoredBox(
              color: AppColors.textPrimary.withValues(alpha: 0.38),
              child: Center(
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: 168,
                      maxWidth: 260,
                    ),
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 22,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.16),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                          ),
                          BoxShadow(
                            color: AppColors.textPrimary.withValues(alpha: 0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const HireUsLoader(size: 54),
                          ValueListenableBuilder<String?>(
                            valueListenable: widget.messageListenable,
                            builder: (context, message, _) {
                              if (message == null || message.trim().isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: Text(
                                  message,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                    height: 1.2,
                                  ),
                                ),
                              );
                            },
                          ),
                          ValueListenableBuilder<String?>(
                            valueListenable: widget.subtitleListenable,
                            builder: (context, subtitle, _) {
                              if (subtitle == null || subtitle.trim().isEmpty) {
                                return const SizedBox.shrink();
                              }
                              return Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  subtitle,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.josefinSans(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                    height: 1.25,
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
      ),
    );
  }
}

class HireUsLoader extends StatefulWidget {
  final double size;

  const HireUsLoader({
    super.key,
    this.size = 48,
  });

  @override
  State<HireUsLoader> createState() => _HireUsLoaderState();
}

class _HireUsLoaderState extends State<HireUsLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _DualArcLoaderPainter(progress: _controller.value),
            );
          },
        ),
      ),
    );
  }
}

class _DualArcLoaderPainter extends CustomPainter {
  final double progress;

  const _DualArcLoaderPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerStroke = (size.width * 0.085).clamp(2.5, 5.5);
    final innerStroke = (size.width * 0.07).clamp(2.0, 4.5);
    final outerRadius = (size.width - outerStroke) / 2;
    final innerRadius = outerRadius * 0.64;

    final trackPaint = Paint()
      ..color = AppColors.primaryLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = outerStroke;
    canvas.drawCircle(center, outerRadius, trackPaint);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(progress * 2 * math.pi);

    final outerRect = Rect.fromCircle(center: Offset.zero, radius: outerRadius);
    final outerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = outerStroke
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: 0,
        endAngle: math.pi * 1.4,
        colors: [
          AppColors.primaryDark,
          AppColors.primary,
        ],
      ).createShader(outerRect);
    canvas.drawArc(outerRect, 0, math.pi * 1.25, false, outerPaint);
    canvas.restore();

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-progress * 2 * math.pi);

    final innerRect = Rect.fromCircle(center: Offset.zero, radius: innerRadius);
    final innerPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = innerStroke
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        startAngle: 0,
        endAngle: math.pi,
        colors: [
          AppColors.accent,
          AppColors.accentDark,
        ],
      ).createShader(innerRect);
    canvas.drawArc(innerRect, 0, math.pi * 0.85, false, innerPaint);
    canvas.restore();

    final pulse = 0.82 + 0.18 * math.sin(progress * 2 * math.pi);
    final dotPaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.9)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, innerRadius * 0.28 * pulse, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _DualArcLoaderPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}