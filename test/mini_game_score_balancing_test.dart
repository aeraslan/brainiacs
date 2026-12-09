import 'package:brainiacs_flutter/core/session/game_session_notifier.dart';
import 'package:brainiacs_flutter/core/session/game_session_state.dart';
import 'package:brainiacs_flutter/core/storage/local_storage_provider.dart';
import 'package:brainiacs_flutter/features/analytical/presentation/balance_logic_notifier.dart';
import 'package:brainiacs_flutter/features/analytical/presentation/balance_logic_screen.dart';
import 'package:brainiacs_flutter/features/analytical/presentation/widgets/object_pad.dart';
import 'package:brainiacs_flutter/features/math/presentation/quick_math_notifier.dart';
import 'package:brainiacs_flutter/features/math/presentation/quick_math_screen.dart';
import 'package:brainiacs_flutter/features/visual/presentation/visual_sort_notifier.dart';
import 'package:brainiacs_flutter/features/visual/presentation/widgets/asteroid_playfield.dart';
import 'package:brainiacs_flutter/l10n/generated/app_localizations.dart';
import 'package:brainiacs_flutter/shared/widgets/answer_feedback_burst.dart';
import 'package:brainiacs_flutter/shared/widgets/candy_pad_button.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _disposeAnimateTimers(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}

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

  void beginPractice(
    ProviderContainer container, {
    required MiniGameType type,
    MathGameVariant mathVariant = MathGameVariant.quickMath,
    AnalyticGameVariant analyticVariant = AnalyticGameVariant.cubeCount,
    VisualGameVariant visualVariant = VisualGameVariant.visualSort,
  }) {
    final session = container.read(gameSessionProvider.notifier);
    session.startPractice(
      type: type,
      mathVariant: mathVariant,
      analyticVariant: analyticVariant,
      visualVariant: visualVariant,
    );
    session.beginPlaying();
  }

  group('Visual Sort scoring', () {
    test('completed board awards 200 and intermediate taps award 0', () {
      fakeAsync((async) {
        final container = createContainer();
        beginPractice(
          container,
          type: MiniGameType.visual,
          visualVariant: VisualGameVariant.visualSort,
        );

        final sort = container.read(visualSortProvider.notifier);
        sort.reset();
        sort.ensureSpawned(const Size(400, 700));

        final asteroids = container.read(visualSortProvider).asteroids;
        expect(asteroids, isNotEmpty);

        final ordered = List.of(asteroids)
          ..sort((a, b) => a.value.compareTo(b.value));

        for (var i = 0; i < ordered.length - 1; i++) {
          sort.onAsteroidTapped(ordered[i].id);
          expect(container.read(gameSessionProvider).totalScore, 0);
        }

        sort.onAsteroidTapped(ordered.last.id);
        expect(container.read(gameSessionProvider).totalScore, 200);
        expect(VisualSortState.completePoints, 200);
        expect(VisualSortState.incorrectPenalty, -20);

        async.elapse(VisualSortState.popDelay);
        container.read(gameSessionProvider.notifier).resetToMenu();
        container.dispose();
      });
    });

    test('wrong tap awards -20', () {
      fakeAsync((async) {
        final container = createContainer();
        beginPractice(
          container,
          type: MiniGameType.visual,
          visualVariant: VisualGameVariant.visualSort,
        );

        final sort = container.read(visualSortProvider.notifier);
        sort.reset();
        sort.ensureSpawned(const Size(400, 700));

        container.read(gameSessionProvider.notifier).addScore(50);

        final state = container.read(visualSortProvider);
        final expectedId = state.nextExpectedId;
        final wrong = state.asteroids.firstWhere((a) => a.id != expectedId);

        sort.onAsteroidTapped(wrong.id);
        expect(container.read(gameSessionProvider).totalScore, 30);
        expect(VisualSortState.incorrectPenalty, -20);

        async.elapse(VisualSortState.shakeDelay);
        container.read(gameSessionProvider.notifier).resetToMenu();
        container.dispose();
      });
    });

    testWidgets('board completion shows +200 feedback', (tester) async {
      final container = createContainer();
      addTearDown(container.dispose);
      beginPractice(
        container,
        type: MiniGameType.visual,
        visualVariant: VisualGameVariant.visualSort,
      );

      await tester.binding.setSurfaceSize(const Size(400, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const Scaffold(
              body: SizedBox(
                width: 400,
                height: 700,
                child: AsteroidPlayfield(),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      final sort = container.read(visualSortProvider.notifier);
      final asteroids = container.read(visualSortProvider).asteroids;
      expect(asteroids, isNotEmpty);

      final ordered = List.of(asteroids)
        ..sort((a, b) => a.value.compareTo(b.value));
      for (final asteroid in ordered) {
        sort.onAsteroidTapped(asteroid.id);
      }
      await tester.pump();

      final burst = tester.widget<AnswerFeedbackBurst>(
        find.byType(AnswerFeedbackBurst),
      );
      expect(burst.points, 200);
      expect(find.text('+200'), findsOneWidget);

      await tester.pump(VisualSortState.popDelay);
      container.read(gameSessionProvider.notifier).resetToMenu();
      await _disposeAnimateTimers(tester);
    });
  });

  group('Balance Logic scoring', () {
    testWidgets('correct answer awards 130 and shows +130', (tester) async {
      final container = createContainer();
      addTearDown(container.dispose);
      beginPractice(
        container,
        type: MiniGameType.analytical,
        analyticVariant: AnalyticGameVariant.balanceLogic,
      );

      await tester.binding.setSurfaceSize(const Size(400, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const BalanceLogicScreen(autoPlay: false),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      final burst = tester.widget<AnswerFeedbackBurst>(
        find.byType(AnswerFeedbackBurst),
      );
      expect(burst.points, 130);
      expect(burst.penalty, -20);

      final puzzle = container.read(balanceLogicProvider).puzzle;
      final correctIndex = puzzle.choices.indexOf(puzzle.correctObjectId);
      final buttons = find.descendant(
        of: find.byType(ObjectPad),
        matching: find.byType(CandyPadButton),
      );
      expect(buttons, findsWidgets);

      final center = tester.getCenter(buttons.at(correctIndex));
      final gesture = await tester.startGesture(center);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(container.read(gameSessionProvider).totalScore, 130);
      expect(find.text('+130'), findsOneWidget);

      container.read(gameSessionProvider.notifier).resetToMenu();
      await _disposeAnimateTimers(tester);
    });

    testWidgets('incorrect answer awards -20 and shows -20', (tester) async {
      final container = createContainer();
      addTearDown(container.dispose);
      beginPractice(
        container,
        type: MiniGameType.analytical,
        analyticVariant: AnalyticGameVariant.balanceLogic,
      );

      await tester.binding.setSurfaceSize(const Size(400, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      container.read(gameSessionProvider.notifier).addScore(100);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const BalanceLogicScreen(autoPlay: false),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      final puzzle = container.read(balanceLogicProvider).puzzle;
      final wrongIndex = puzzle.choices.indexWhere(
        (id) => id != puzzle.correctObjectId,
      );
      final buttons = find.descendant(
        of: find.byType(ObjectPad),
        matching: find.byType(CandyPadButton),
      );

      final center = tester.getCenter(buttons.at(wrongIndex));
      final gesture = await tester.startGesture(center);
      await tester.pump();
      await gesture.up();
      await tester.pump();

      expect(container.read(gameSessionProvider).totalScore, 80);
      expect(find.text('-20'), findsOneWidget);

      container.read(gameSessionProvider.notifier).resetToMenu();
      await _disposeAnimateTimers(tester);
    });
  });

  group('Quick Math scoring', () {
    testWidgets('correct answer awards 120 and shows +120', (tester) async {
      final container = createContainer();
      addTearDown(container.dispose);
      beginPractice(
        container,
        type: MiniGameType.math,
        mathVariant: MathGameVariant.quickMath,
      );

      await tester.binding.setSurfaceSize(const Size(400, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const QuickMathScreen(autoPlay: false),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      final burst = tester.widget<AnswerFeedbackBurst>(
        find.byType(AnswerFeedbackBurst),
      );
      expect(burst.points, 120);
      expect(burst.penalty, -20);

      final answer =
          container.read(quickMathProvider).equation.correctAnswer.abs();
      for (final char in answer.toString().split('')) {
        final digit = int.parse(char);
        final button = find.widgetWithText(CandyPadButton, '$digit');
        expect(button, findsOneWidget);
        final center = tester.getCenter(button);
        final gesture = await tester.startGesture(center);
        await tester.pump();
        await gesture.up();
        await tester.pump();
      }

      expect(container.read(gameSessionProvider).totalScore, 120);
      expect(find.text('+120'), findsOneWidget);

      container.read(gameSessionProvider.notifier).resetToMenu();
      await _disposeAnimateTimers(tester);
    });

    testWidgets('incorrect answer awards -20', (tester) async {
      final container = createContainer();
      addTearDown(container.dispose);
      beginPractice(
        container,
        type: MiniGameType.math,
        mathVariant: MathGameVariant.quickMath,
      );

      await tester.binding.setSurfaceSize(const Size(400, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      container.read(gameSessionProvider.notifier).addScore(100);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            locale: const Locale('en'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const QuickMathScreen(autoPlay: false),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      final equation = container.read(quickMathProvider).equation;
      final wrong = equation.correctAnswer == 0 ? 1 : 0;
      final digits = wrong
          .toString()
          .padLeft(equation.requiredDigitCount, '0')
          .split('');

      for (final char in digits) {
        final button = find.widgetWithText(CandyPadButton, char);
        final center = tester.getCenter(button);
        final gesture = await tester.startGesture(center);
        await tester.pump();
        await gesture.up();
        await tester.pump();
      }

      expect(container.read(gameSessionProvider).totalScore, 80);
      expect(find.text('-20'), findsOneWidget);

      container.read(gameSessionProvider.notifier).resetToMenu();
      await _disposeAnimateTimers(tester);
    });
  });
}
