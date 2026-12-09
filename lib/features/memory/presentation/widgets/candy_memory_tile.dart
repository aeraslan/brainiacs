import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../shared/widgets/answer_feedback_burst.dart';
import '../../../../shared/widgets/press_down_detector.dart';

/// Glossy candy tile for Matrix Recall.
///
/// Face is isolated in [_CandyTileFace] so it can later be swapped for a
/// rabbit-in-hole visual without rewriting interaction or animation shell.
///
/// All tiles share identical dim and lit colors so the game tests spatial
/// memory only — never color identity.
class CandyMemoryTile extends StatefulWidget {
  const CandyMemoryTile({
    super.key,
    required this.index,
    required this.isLit,
    required this.isWrong,
    required this.enabled,
    required this.onTap,
    this.isWatchPhase = false,
    this.isPlayConfirm = false,
  });

  final int index;
  final bool isLit;
  final bool isWrong;
  final bool enabled;
  final VoidCallback onTap;

  /// When true, idle tiles use a quieter pearl face during WATCH.
  final bool isWatchPhase;

  /// Brief mint confirmation while a correct PLAY tap is lit.
  final bool isPlayConfirm;

  @override
  State<CandyMemoryTile> createState() => _CandyMemoryTileState();
}

class _CandyMemoryTileState extends State<CandyMemoryTile> {
  @override
  void didUpdateWidget(CandyMemoryTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isLit && widget.isLit) {
      HapticFeedback.lightImpact();
    }
    if (!oldWidget.isWrong && widget.isWrong) {
      HapticFeedback.heavyImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final watchLit = widget.isLit && !widget.isPlayConfirm && !widget.isWrong;
    final playConfirm =
        widget.isPlayConfirm && widget.isLit && !widget.isWrong;

    Widget face = _CandyTileFace(
      isLit: watchLit,
      isWrong: widget.isWrong,
      isPlayConfirm: playConfirm,
      isWatchIdle: widget.isWatchPhase && !widget.isLit && !widget.isWrong,
    );

    if (!reduceMotion) {
      if (widget.isWrong) {
        face = face
            .animate(key: ValueKey('wrong-tile-${widget.index}'))
            .shakeX(
              amount: WrongAnswerShake.amount,
              duration: const Duration(milliseconds: 180),
              hz: WrongAnswerShake.hz,
              curve: WrongAnswerShake.curve,
            );
      } else if (playConfirm) {
        face = face
            .animate(target: 1)
            .scale(
              begin: const Offset(1, 1),
              end: const Offset(0.92, 0.92),
              duration: 120.ms,
              curve: Curves.easeOut,
            );
      } else if (watchLit) {
        face = face
            .animate(target: 1)
            .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.08, 1.08),
              // Deactivate must finish within Watch Phase min gap (80ms).
              duration: 120.ms,
              curve: Curves.easeOut,
            );
      } else {
        face = face
            .animate(target: 0)
            .scale(
              begin: const Offset(1, 1),
              end: const Offset(1.08, 1.08),
              duration: 70.ms,
              curve: Curves.easeIn,
            );
      }
    }

    return PressDownDetector(
      enabled: widget.enabled,
      onPressed: widget.onTap,
      child: AspectRatio(
        aspectRatio: 1,
        child: face,
      ),
    );
  }
}

class _CandyTileFace extends StatelessWidget {
  const _CandyTileFace({
    required this.isLit,
    required this.isWrong,
    required this.isPlayConfirm,
    required this.isWatchIdle,
  });

  final bool isLit;
  final bool isWrong;
  final bool isPlayConfirm;
  final bool isWatchIdle;

  static const double _glossStop = 0.16;
  static const Color _pearlStart = Color(0xFFE8E4F0);
  static const Color _pearlEnd = Color(0xFFB8B3C4);
  static const Color _pearlBorder = Color(0xFF9A94A8);
  static const Color _watchIdleStart = Color(0xFFD4D0DC);
  static const Color _watchIdleEnd = Color(0xFFA09AAC);
  static const Color _watchIdleBorder = Color(0xFF85809A);

  /// Shared lit accent for every tile (candy yellow — high contrast on green).
  static const Color _litAccent = AppColors.sunnyYellow;

  List<Color> get _gradientColors {
    if (isWrong) {
      return const [
        Color(0xFFFFA8B4),
        Color(0xFFFF5A78),
        Color(0xFFE01848),
      ];
    }
    if (isPlayConfirm) {
      return [
        Color.lerp(Colors.white, AppColors.mint, 0.2) ?? AppColors.mint,
        AppColors.mint,
        Color.lerp(AppColors.mint, AppColors.correct, 0.55) ?? AppColors.correct,
      ];
    }
    if (isLit) {
      return [
        Color.lerp(Colors.white, _litAccent, 0.2) ?? _litAccent,
        _litAccent,
        Color.lerp(_litAccent, Colors.orange, 0.35) ?? _litAccent,
      ];
    }
    if (isWatchIdle) {
      return const [_watchIdleStart, _watchIdleEnd];
    }
    return const [_pearlStart, _pearlEnd];
  }

  Color get _borderColor {
    if (isWrong) {
      return const Color(0xFFC41038);
    }
    if (isPlayConfirm) {
      return Color.lerp(AppColors.mint, Colors.black, 0.25) ?? AppColors.mint;
    }
    if (isLit) {
      return Color.lerp(_litAccent, Colors.black, 0.28) ?? _litAccent;
    }
    if (isWatchIdle) {
      return _watchIdleBorder;
    }
    return _pearlBorder;
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.md);
    final colors = _gradientColors;
    final active = isLit || isWrong || isPlayConfirm;
    final stops = active
        ? const [0.0, _glossStop, 0.5, 1.0]
        : const [0.0, _glossStop, 1.0];
    final gradientColors = active
        ? [
            Colors.white.withValues(alpha: 0.75),
            colors[0],
            colors[1],
            colors[2],
          ]
        : [
            Colors.white.withValues(alpha: isWatchIdle ? 0.28 : 0.55),
            colors[0],
            colors[1],
          ];

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: gradientColors,
          stops: stops,
        ),
        border: Border.all(color: _borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: active
                ? _borderColor.withValues(alpha: isLit ? 0.4 : 0.28)
                : AppColors.shadow,
            blurRadius: isLit ? 10 : (active ? 8 : 5),
            spreadRadius: isLit ? 0.5 : 0,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.md - 2),
            border: Border.all(
              color: Colors.white.withValues(alpha: active ? 0.6 : 0.4),
              width: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}
