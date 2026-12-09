import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../matrix_recall_notifier.dart';

/// Prominent WATCH / PLAY phase indicator for Matrix Recall gameplay.
class MatrixRecallPhaseBanner extends StatefulWidget {
  const MatrixRecallPhaseBanner({
    super.key,
    required this.phase,
    required this.replayHintVisible,
  });

  final MatrixRecallPhase phase;
  final bool replayHintVisible;

  static const Duration transitionDuration = Duration(milliseconds: 280);

  /// Reserved height so phase changes do not jump the board.
  /// Chip + instruction line with a little breathing room.
  static const double reservedHeight = AppSpacing.xxl + AppSpacing.sm;

  /// Filled petrol-teal for WATCH so the pill reads over the dim wash.
  static const Color watchPillFill = Color(0xFF187C91);

  /// Slightly darker rim for the WATCH pill.
  static const Color watchPillBorder = Color(0xFF12697E);

  /// Cool teal for WATCH / retry; green for PLAY (not cyan mint).
  static Color accentFor({
    required MatrixRecallPhase phase,
    required bool replayHintVisible,
  }) {
    final isWatch = phase == MatrixRecallPhase.watch || replayHintVisible;
    return isWatch ? watchPillFill : AppColors.correct;
  }

  @override
  State<MatrixRecallPhaseBanner> createState() =>
      _MatrixRecallPhaseBannerState();
}

class _MatrixRecallPhaseBannerState extends State<MatrixRecallPhaseBanner> {
  int _playPulseToken = 0;

  bool get _isWatch =>
      widget.phase == MatrixRecallPhase.watch || widget.replayHintVisible;

  bool get _isPlay =>
      widget.phase == MatrixRecallPhase.play && !widget.replayHintVisible;

  @override
  void didUpdateWidget(MatrixRecallPhaseBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasPlay = oldWidget.phase == MatrixRecallPhase.play &&
        !oldWidget.replayHintVisible;
    final isPlay = _isPlay;
    if (isPlay && !wasPlay) {
      setState(() => _playPulseToken++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isWatch = _isWatch;
    final accent = MatrixRecallPhaseBanner.accentFor(
      phase: widget.phase,
      replayHintVisible: widget.replayHintVisible,
    );
    final foreground = isWatch ? AppColors.onAccent : accent;
    final icon = isWatch ? Icons.visibility_rounded : Icons.touch_app_rounded;
    final heading = isWatch
        ? context.l10n.matrixRecallWatchHeading
        : context.l10n.matrixRecallPlayHeading;
    final instruction = widget.replayHintVisible
        ? context.l10n.matrixRecallRetryInstruction
        : isWatch
            ? context.l10n.matrixRecallWatchInstruction
            : context.l10n.matrixRecallPlayInstruction;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    Widget chip = AnimatedContainer(
      duration: MatrixRecallPhaseBanner.transitionDuration,
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: isWatch
            ? MatrixRecallPhaseBanner.watchPillFill
            : accent.withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(AppSpacing.xl),
        border: Border.all(
          color: isWatch ? MatrixRecallPhaseBanner.watchPillBorder : accent,
          width: 2,
        ),
        boxShadow: isWatch
            ? const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: foreground),
          const SizedBox(width: AppSpacing.xs + 2),
          Text(
            heading,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
          ),
        ],
      ),
    );

    if (!reduceMotion && _isPlay && _playPulseToken > 0) {
      chip = chip
          .animate(key: ValueKey('play-pulse-$_playPulseToken'))
          .scale(
            begin: const Offset(1, 1),
            end: const Offset(1.04, 1.04),
            duration: 150.ms,
            curve: Curves.easeOut,
          )
          .then()
          .scale(
            begin: const Offset(1.04, 1.04),
            end: const Offset(1, 1),
            duration: 150.ms,
            curve: Curves.easeIn,
          );
    }

    return SizedBox(
      height: MatrixRecallPhaseBanner.reservedHeight,
      child: IgnorePointer(
        child: Center(
          child: AnimatedSwitcher(
            duration: MatrixRecallPhaseBanner.transitionDuration,
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: FittedBox(
              key: ValueKey<String>(
                '${isWatch ? 'watch' : 'play'}-${widget.replayHintVisible}',
              ),
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  chip,
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    instruction,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
