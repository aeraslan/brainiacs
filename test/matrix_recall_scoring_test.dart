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

  test('each first-time correct Matrix Recall tile awards 60 points', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final state = container.read(matrixRecallProvider);
    for (final tile in state.sequence) {
      recall.onTileTapped(tile);
    }

    expect(container.read(gameSessionProvider).totalScore, 180);
    expect(
      container.read(gameSessionProvider).scoreFor(MiniGameType.memory),
      180,
    );
  });

  test('wrong Matrix Recall tap awards -20 and no credit for missed tile',
      () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final state = container.read(matrixRecallProvider);
    recall.onTileTapped(state.sequence[0]);
    expect(container.read(gameSessionProvider).totalScore, 60);

    recall.onTileTapped(wrongTileFor(state.sequence, 1, state.tileCount));

    expect(container.read(gameSessionProvider).totalScore, 40);
  });

  test('previously rewarded position awards 0 on retry', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 4, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(sequence[1]);
    expect(container.read(gameSessionProvider).totalScore, 120);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 1);

    recall.onTileTapped(
      wrongTileFor(sequence, 2, container.read(matrixRecallProvider).tileCount),
    );
    expect(container.read(gameSessionProvider).totalScore, 100);

    await waitUntilPlay(container);
    expect(container.read(matrixRecallProvider).sequence, sequence);

    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(sequence[1]);
    expect(container.read(gameSessionProvider).totalScore, 100);

    recall.onTileTapped(sequence[2]);
    expect(container.read(gameSessionProvider).totalScore, 160);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 2);
  });

  test('new sequence resets rewarded-progress tracking', () async {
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
    expect(container.read(gameSessionProvider).totalScore, 180);

    await waitUntilPlay(container);

    final after = container.read(matrixRecallProvider);
    expect(after.sequenceLength, 4);
    expect(after.maxRewardedSequenceIndex, -1);

    recall.onTileTapped(after.sequence[0]);
    expect(container.read(gameSessionProvider).totalScore, 240);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);
  });

  test('intentional fails cannot farm duplicate points', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence =
        List<int>.from(container.read(matrixRecallProvider).sequence);
    final tileCount = container.read(matrixRecallProvider).tileCount;

    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(wrongTileFor(sequence, 1, tileCount));
    await waitUntilPlay(container);

    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(wrongTileFor(sequence, 1, tileCount));
    await waitUntilPlay(container);

    expect(container.read(gameSessionProvider).totalScore, 20);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);
  });

  test('repeated tile identities at different positions score once each',
      () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);

    List<int>? sequenceWithRepeat;
    for (var attempt = 0; attempt < 80; attempt++) {
      recall.startRound(length: 5, leadIn: Duration.zero);
      final candidate = container.read(matrixRecallProvider).sequence;
      final seen = <int>{};
      var hasRepeat = false;
      for (final tile in candidate) {
        if (!seen.add(tile)) {
          hasRepeat = true;
          break;
        }
      }
      if (hasRepeat) {
        sequenceWithRepeat = List<int>.from(candidate);
        break;
      }
    }

    expect(sequenceWithRepeat, isNotNull);
    await waitUntilPlay(container);

    for (final tile in sequenceWithRepeat!) {
      recall.onTileTapped(tile);
    }

    expect(container.read(gameSessionProvider).totalScore, 300);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 4);
  });

  test('rapid repeated touches cannot generate duplicate scoring', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence = container.read(matrixRecallProvider).sequence;
    // Three sync taps on the same tile: first advances the index, so later
    // taps cannot re-award position 0 (+120 would mean duplicate scoring).
    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(sequence[0]);
    recall.onTileTapped(sequence[0]);

    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);
    expect(container.read(gameSessionProvider).totalScore, lessThan(120));
    expect(
      container.read(gameSessionProvider).totalScore,
      anyOf(40, 60),
    );
  });

  test('tap after sequence completion does not award more points', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence = container.read(matrixRecallProvider).sequence;
    for (final tile in sequence) {
      recall.onTileTapped(tile);
    }
    expect(container.read(matrixRecallProvider).inputUnlocked, isFalse);

    recall.onTileTapped(sequence[0]);
    expect(container.read(gameSessionProvider).totalScore, 180);
  });

  test('reset clears scoring-related sequence progress', () async {
    final container = createContainer();
    addTearDown(container.dispose);
    beginMatrixPractice(container);

    final recall = container.read(matrixRecallProvider.notifier);
    recall.startRound(length: 3, leadIn: Duration.zero);
    await waitUntilPlay(container);

    final sequence = container.read(matrixRecallProvider).sequence;
    recall.onTileTapped(sequence[0]);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);

    recall.reset();
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, -1);

    await waitUntilPlay(container);
    final next = container.read(matrixRecallProvider).sequence;
    recall.onTileTapped(next[0]);
    expect(container.read(gameSessionProvider).totalScore, 120);
    expect(container.read(matrixRecallProvider).maxRewardedSequenceIndex, 0);
  });
}
