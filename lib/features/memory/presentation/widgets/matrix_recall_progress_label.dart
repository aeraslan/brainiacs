import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../matrix_recall_notifier.dart';

/// Compact sequence-length and current-attempt progress for gameplay.
class MatrixRecallProgressLabel extends StatelessWidget {
  const MatrixRecallProgressLabel({
    super.key,
    required this.phase,
    required this.sequenceLength,
    required this.currentSequenceIndex,
    required this.replayHintVisible,
  });

  final MatrixRecallPhase phase;
  final int sequenceLength;
  final int currentSequenceIndex;
  final bool replayHintVisible;

  @override
  Widget build(BuildContext context) {
    final showAttemptProgress =
        phase == MatrixRecallPhase.play && !replayHintVisible;
    final lengthLabel =
        context.l10n.matrixRecallSequenceLength(sequenceLength);

    return IgnorePointer(
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xs),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              lengthLabel,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.6,
                  ),
            ),
            if (showAttemptProgress) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                child: Text(
                  '·',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.textSecondary.withValues(alpha: 0.5),
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              Text(
                '$currentSequenceIndex / $sequenceLength',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.mint,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
