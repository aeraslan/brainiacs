import 'package:brainiacs_flutter/core/storage/local_storage_provider.dart';
import 'package:brainiacs_flutter/features/analytical/domain/cube_puzzle.dart';
import 'package:brainiacs_flutter/features/analytical/presentation/cube_count_notifier.dart';
import 'package:brainiacs_flutter/features/analytical/presentation/cube_count_screen.dart';
import 'package:brainiacs_flutter/l10n/generated/app_localizations.dart';
import 'package:brainiacs_flutter/shared/widgets/answer_feedback_burst.dart';
import 'package:flutter/material.dart';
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
        localStorageProvider.overrideWithValue(
          LocalStorageService.memory({
            LocalStorageService.bgmEnabledKey: false,
            LocalStorageService.sfxEnabledKey: false,
          }),
        ),
      ],
    );
  }

  test('totals 2 and 3 each appear at most once per session after misses', () {
    final container = createContainer();
    addTearDown(container.dispose);

    final cube = container.read(cubeCountProvider.notifier);
    cube.reset();

    final seenTotals = <int>[
      container.read(cubeCountProvider).expectedTotal,
    ];
    expect(container.read(cubeCountProvider).currentLevel, 1);

    for (var i = 0; i < 40; i++) {
      cube.onIncorrect();
      final state = container.read(cubeCountProvider);
      seenTotals.add(state.expectedTotal);
      expect(state.currentLevel, 1);
      expect(
        CubePuzzle.isUnambiguouslyVisible(state.currentGrid.heights),
        isTrue,
      );
    }

    expect(seenTotals.where((t) => t == 2).length, 1);
    expect(seenTotals.where((t) => t == 3).length, 1);

    final exhaustedAfter = [
      seenTotals.indexOf(2),
      seenTotals.indexOf(3),
    ].reduce((a, b) => a > b ? a : b);
    expect(
      seenTotals.skip(exhaustedAfter + 1).every((t) => t >= 4),
      isTrue,
      reason: 'after both easy totals, later puzzles must be >= 4',
    );
  });

  test('exhausting easy totals does not hang generation', () {
    final container = createContainer();
    addTearDown(container.dispose);

    final cube = container.read(cubeCountProvider.notifier);
    cube.reset();

    final stopwatch = Stopwatch()..start();
    for (var i = 0; i < 30; i++) {
      cube.onIncorrect();
      final total = container.read(cubeCountProvider).expectedTotal;
      expect(total, greaterThanOrEqualTo(2));
    }
    stopwatch.stop();

    expect(
      stopwatch.elapsedMilliseconds,
      lessThan(5000),
      reason: 'bounded retries must not spin',
    );
  });

  test('reset clears easy-total tracking for a new session', () {
    final container = createContainer();
    addTearDown(container.dispose);

    final cube = container.read(cubeCountProvider.notifier);
    cube.reset();

    for (var i = 0; i < 20; i++) {
      cube.onIncorrect();
    }

    final afterMisses = <int>[];
    for (var i = 0; i < 10; i++) {
      afterMisses.add(container.read(cubeCountProvider).expectedTotal);
      cube.onIncorrect();
    }
    expect(afterMisses.every((t) => t != 2 && t != 3), isTrue);

    cube.reset();
    final afterReset = <int>[
      container.read(cubeCountProvider).expectedTotal,
    ];
    for (var i = 0; i < 20; i++) {
      cube.onIncorrect();
      afterReset.add(container.read(cubeCountProvider).expectedTotal);
    }

    final twos = afterReset.where((t) => t == 2).length;
    final threes = afterReset.where((t) => t == 3).length;
    expect(twos, lessThanOrEqualTo(1));
    expect(threes, lessThanOrEqualTo(1));
    expect(
      twos + threes,
      greaterThan(0),
      reason: 'a fresh session should allow easy totals again',
    );
  });

  test('correct answers still advance levels and keep higher puzzles valid', () {
    final container = createContainer();
    addTearDown(container.dispose);

    final cube = container.read(cubeCountProvider.notifier);
    cube.reset();

    for (var i = 0; i < 8; i++) {
      final before = container.read(cubeCountProvider).currentLevel;
      cube.onCorrect();
      final after = container.read(cubeCountProvider);
      expect(after.currentLevel, before + 1);
      expect(
        CubePuzzle.isUnambiguouslyVisible(after.currentGrid.heights),
        isTrue,
      );
      if (after.currentLevel >= 3) {
        expect(after.expectedTotal, greaterThanOrEqualTo(4));
      }
    }

    expect(container.read(cubeCountProvider).currentLevel, 9);
  });

  test('new Cube Count session reset restores easy totals for practice/new game',
      () {
    final container = createContainer();
    addTearDown(container.dispose);

    final cube = container.read(cubeCountProvider.notifier);

    // Practice / New Game both call reset() from CubeCountScreen.initState.
    cube.reset();
    final opening = container.read(cubeCountProvider).expectedTotal;
    expect(opening == 2 || opening == 3, isTrue);

    for (var i = 0; i < 25; i++) {
      cube.onIncorrect();
    }

    cube.reset();
    final refreshed = <int>[
      container.read(cubeCountProvider).expectedTotal,
    ];
    for (var i = 0; i < 15; i++) {
      cube.onIncorrect();
      refreshed.add(container.read(cubeCountProvider).expectedTotal);
    }
    expect(refreshed.where((t) => t == 2).length, lessThanOrEqualTo(1));
    expect(refreshed.where((t) => t == 3).length, lessThanOrEqualTo(1));
  });

  testWidgets('Cube Count correct reward remains 100', (tester) async {
    final container = createContainer();
    addTearDown(container.dispose);

    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const CubeCountScreen(autoPlay: false),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    final burst = tester.widget<AnswerFeedbackBurst>(
      find.byType(AnswerFeedbackBurst),
    );
    expect(burst.points, 100);
    expect(burst.penalty, -20);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 2));
  });
}
