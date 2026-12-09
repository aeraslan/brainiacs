import 'package:brainiacs_flutter/core/session/game_session_notifier.dart';
import 'package:brainiacs_flutter/core/session/game_session_state.dart';
import 'package:brainiacs_flutter/core/storage/local_storage_provider.dart';
import 'package:brainiacs_flutter/features/memory/presentation/matrix_recall_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  ProviderContainer createContainer() {
    return ProviderContainer(
      overrides: [
        localStorageProvider.overrideWithValue(LocalStorageService.memory()),
      ],
    );
  }

  void beginMatrixPractice(ProviderContainer container) {
    final session = container.read(gameSessionProvider.notifier);
    session.startPractice(
      type: MiniGameType.memory,
      memoryVariant: MemoryGameVariant.matrixRecall,
    );
    session.beginPlaying();
  }

  Future<void> waitUntilPlay(ProviderContainer container) async {
    for (var i = 0; i < 200; i++) {
      final state = container.read(matrixRecallProvider);
      if (state.phase == MatrixRecallPhase.play && state.inputUnlocked) {
        return;
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    fail(
      'Timed out waiting for play phase '
      '(phase=${container.read(matrixRecallProvider).phase})',
    );
  }

  int wrongTileFor(List<int> sequence, int position, int tileCount) {
    final expected = sequence[position];
    var miss = (expected + 1) % tileCount;
    if (miss == expected) {
      miss = (miss + 1) % tileCount;
    }
    return miss;
  }

  test('incorrect selection replays the exact same sequence', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 5, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final before =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    recall.onTileTapped(before[0]);
    recall.onTileTapped(
      wrongTileFor(before, 1, container.read(matrixRecallProvider).tileCount),
    );

    expect(container.read(matrixRecallProvider).replayHintVisible, isTrue);
    expect(container.read(matrixRecallProvider).inputUnlocked, isFalse);
    expect(container.read(matrixRecallProvider).sequence, before);
    expect(container.read(matrixRecallProvider).sequenceLength, 5);

    await waitUntilPlay(container);
    final after = container.read(matrixRecallProvider);
    expect(after.phase, MatrixRecallPhase.play);
    expect(after.sequence, before);
    expect(after.sequenceLength, 5);
    expect(after.currentSequenceIndex, 0);
    expect(after.inputUnlocked, isTrue);
    expect(after.replayHintVisible, isFalse);
  });

  test('successfully completing a replayed sequence advances length + 1',
      () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    recall.onTileTapped(
      wrongTileFor(sequence, 0, container.read(matrixRecallProvider).tileCount),
    );
    await waitUntilPlay(container);

    for (final tile in sequence) {
      recall.onTileTapped(tile);
    }

    await waitUntilPlay(container);

    final next = container.read(matrixRecallProvider);
    expect(next.sequenceLength, 4);
    expect(next.sequence, isNot(equals(sequence)));
    expect(next.maxRewardedSequenceIndex, -1);
  });

  test('stale completion callback cannot replace the active sequence',
      () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final first =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    for (final tile in first) {
      recall.onTileTapped(tile);
    }
    expect(container.read(matrixRecallProvider).successToken, 1);

    recall.reset();
    final afterReset =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    expect(afterReset, isNotEmpty);

    await waitUntilPlay(container);

    final current = container.read(matrixRecallProvider);
    expect(current.sequenceLength, 3);
    expect(current.sequence, afterReset);
    expect(current.phase, MatrixRecallPhase.play);
  });

  test('pause during replay does not corrupt sequence or scoring', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 4, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(
      wrongTileFor(sequence, 1, container.read(matrixRecallProvider).tileCount),
    );
    expect(container.read(gameSessionProvider).totalScore, 40);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);

    // Wait until replay watch has started, then pause mid-playback.
    for (var i = 0; i < 40; i++) {
      if (container.read(matrixRecallProvider).phase == MatrixRecallPhase.watch &&
          !container.read(matrixRecallProvider).replayHintVisible) {
        break;
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    expect(container.read(matrixRecallProvider).phase, MatrixRecallPhase.watch);

    final session = container.read(gameSessionProvider.notifier);
    session.pauseGame();
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(container.read(matrixRecallProvider).sequence, sequence);
    expect(container.read(gameSessionProvider).totalScore, 40);

    session.resumeGame();
    await waitUntilPlay(container);

    final after = container.read(matrixRecallProvider);
    expect(after.phase, MatrixRecallPhase.play);
    expect(after.sequence, sequence);
    expect(after.currentSequenceIndex, 0);
    expect(after.maxRewardedSequenceIndex, 0);
    expect(container.read(gameSessionProvider).totalScore, 40);
  });

  test('player input remains locked during watch and wrong feedback', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);

    expect(container.read(matrixRecallProvider).inputUnlocked, isFalse);
    recall.onTileTapped(0);
    expect(container.read(matrixRecallProvider).currentSequenceIndex, 0);

    await waitUntilPlay(container);
    final sequence = container.read(matrixRecallProvider).sequence;
    recall.onTileTapped(
      wrongTileFor(sequence, 0, container.read(matrixRecallProvider).tileCount),
    );
    expect(container.read(matrixRecallProvider).inputUnlocked, isFalse);
    recall.onTileTapped(sequence[0]);
    expect(container.read(matrixRecallProvider).currentSequenceIndex, 0);
  });
}
