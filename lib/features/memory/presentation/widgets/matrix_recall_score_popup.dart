import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_colors.dart';
import '../matrix_recall_notifier.dart';

/// Per-tile +60 pop for newly rewarded Matrix Recall positions.
class MatrixRecallScorePopup extends StatefulWidget {
  const MatrixRecallScorePopup({
    super.key,
    required this.scorePopupToken,
    this.points = MatrixRecallState.correctPoints,
  });

  final int scorePopupToken;
  final int points;

  @override
  State<MatrixRecallScorePopup> createState() => _MatrixRecallScorePopupState();
}

class _MatrixRecallScorePopupState extends State<MatrixRecallScorePopup> {
  int? _playingToken;

  @override
  void didUpdateWidget(MatrixRecallScorePopup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.scorePopupToken != oldWidget.scorePopupToken &&
        widget.scorePopupToken > 0) {
      setState(() => _playingToken = widget.scorePopupToken);
    }
  }

  @override
  Widget build(BuildContext context) {
    final token = _playingToken;
    if (token == null) {
      return const SizedBox.shrink();
    }

    return IgnorePointer(
      child: Text(
        '+${widget.points}',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.scoreGold,
              fontWeight: FontWeight.w900,
              shadows: const [
                Shadow(
                  color: AppColors.shadow,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
      )
          .animate(
            key: ValueKey('matrix-recall-score-$token'),
            onComplete: (_) {
              if (!mounted || _playingToken != token) {
                return;
              }
              setState(() => _playingToken = null);
            },
          )
          .fadeIn(duration: 60.ms)
          .scale(
            begin: const Offset(0.5, 0.5),
            end: const Offset(1.2, 1.2),
            duration: 180.ms,
            curve: Curves.easeOutBack,
          )
          .then()
          .scale(
            begin: const Offset(1.2, 1.2),
            end: const Offset(1, 1),
            duration: 100.ms,
            curve: Curves.easeOut,
          )
          .slideY(
            begin: 0,
            end: -1.4,
            duration: 450.ms,
            curve: Curves.easeOut,
          )
          .fadeOut(
            delay: 110.ms,
            duration: 320.ms,
          ),
    );
  }
}
