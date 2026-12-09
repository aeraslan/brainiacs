import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../matrix_recall_notifier.dart';
import 'candy_memory_tile.dart';

class MatrixRecallBoard extends StatelessWidget {
  const MatrixRecallBoard({
    super.key,
    required this.gridSize,
    required this.litTileIndex,
    required this.wrongTileIndex,
    required this.inputUnlocked,
    required this.onTileTapped,
    required this.phase,
    this.replayHintVisible = false,
    this.tileKeys,
  });

  final int gridSize;
  final int? litTileIndex;
  final int? wrongTileIndex;
  final bool inputUnlocked;
  final ValueChanged<int> onTileTapped;
  final MatrixRecallPhase phase;
  final bool replayHintVisible;
  final List<GlobalKey>? tileKeys;

  /// Matches [CandyMemoryTile] watch-lit scale so layout reserves room.
  static const double popScale = 1.08;

  int get _tileCount => gridSize * gridSize;

  bool get _isWatchPhase =>
      phase == MatrixRecallPhase.watch || replayHintVisible;

  bool get _isPlayConfirmPhase =>
      phase == MatrixRecallPhase.play && !replayHintVisible;

  GlobalKey? _keyForTile(int index) {
    final keys = tileKeys;
    if (keys == null || index < 0 || index >= keys.length) {
      return null;
    }
    return keys[index];
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = AppSpacing.md;
        final maxSide = constraints.maxWidth < constraints.maxHeight
            ? constraints.maxWidth
            : constraints.maxHeight;

        // Shrink the grid so a lit scale pop stays inside the available area.
        final boardSide = (maxSide / popScale).clamp(140.0, 360.0);

        final grid = SizedBox(
          width: boardSide,
          height: boardSide,
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            clipBehavior: Clip.none,
            itemCount: _tileCount,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: gridSize,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
            ),
            itemBuilder: (context, index) {
              final isLit = litTileIndex == index;
              return CandyMemoryTile(
                key: _keyForTile(index),
                index: index,
                isLit: isLit,
                isWrong: wrongTileIndex == index,
                enabled: inputUnlocked,
                isWatchPhase: _isWatchPhase,
                isPlayConfirm: _isPlayConfirmPhase && isLit,
                onTap: () => onTileTapped(index),
              );
            },
          ),
        );

        // Top-align so spare vertical space sits below the grid, not above.
        return Align(
          alignment: Alignment.topCenter,
          child: grid,
        );
      },
    );
  }
}
