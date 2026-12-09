import 'package:brainiacs_flutter/core/constants/app_colors.dart';
import 'package:brainiacs_flutter/core/storage/local_storage_provider.dart';
import 'package:brainiacs_flutter/features/memory/presentation/matrix_recall_notifier.dart';
import 'package:brainiacs_flutter/features/memory/presentation/matrix_recall_screen.dart';
import 'package:brainiacs_flutter/features/memory/presentation/widgets/candy_memory_tile.dart';
import 'package:brainiacs_flutter/features/memory/presentation/widgets/matrix_recall_board.dart';
import 'package:brainiacs_flutter/features/memory/presentation/widgets/matrix_recall_phase_banner.dart';
import 'package:brainiacs_flutter/features/memory/presentation/widgets/matrix_recall_progress_label.dart';
import 'package:brainiacs_flutter/features/tutorial/presentation/widgets/tutorial_demo_card.dart';
import 'package:brainiacs_flutter/l10n/generated/app_localizations.dart';
import 'package:brainiacs_flutter/shared/tutorial/tutorial_pointer.dart';
import 'package:brainiacs_flutter/shared/widgets/answer_feedback_burst.dart';
import 'package:brainiacs_flutter/shared/widgets/game_screen_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _disposeAnimateTimers(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 2));
}

class _FixedMatrixRecallNotifier extends MatrixRecallNotifier {
  _FixedMatrixRecallNotifier(this.fixed);

  final MatrixRecallState fixed;

  @override
  MatrixRecallState build() => fixed;

  @override
  void reset() {}

  @override
  void onTileTapped(int index) {}
}

class _ControllableMatrixRecallNotifier extends MatrixRecallNotifier {
  _ControllableMatrixRecallNotifier(this.seed);

  MatrixRecallState seed;

  @override
  MatrixRecallState build() => seed;

  void replace(MatrixRecallState next) {
    seed = next;
    state = next;
  }

  @override
  void reset() {}

  @override
  void onTileTapped(int index) {}
}

Widget _bannerApp({
  required Locale locale,
  required MatrixRecallPhase phase,
  bool replayHintVisible = false,
}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: Scaffold(
      body: MatrixRecallPhaseBanner(
        phase: phase,
        replayHintVisible: replayHintVisible,
      ),
    ),
  );
}

Widget _screenHarness({
  required Locale locale,
  required Size size,
  required MatrixRecallState state,
  bool isTutorial = false,
  GlobalKey? overlayKey,
  TutorialPointerController? pointerController,
  MatrixRecallNotifier? notifier,
}) {
  final resolvedOverlayKey = overlayKey ?? GlobalKey();
  final resolvedPointer = pointerController ??
      TutorialPointerController(overlayKey: resolvedOverlayKey);
  final resolvedNotifier = notifier ?? _FixedMatrixRecallNotifier(state);

  return ProviderScope(
    overrides: [
      localStorageProvider.overrideWithValue(LocalStorageService.memory()),
      matrixRecallProvider.overrideWith(() => resolvedNotifier),
    ],
    child: MediaQuery(
      data: MediaQueryData(size: size),
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: isTutorial
            ? TutorialDemoCard(
                overlayKey: resolvedOverlayKey,
                pointerController: resolvedPointer,
                accentColor: const Color(0xFF4ECDC4),
                child: const MatrixRecallScreen(
                  isTutorial: true,
                  autoPlay: false,
                ),
              )
            : const MatrixRecallScreen(),
      ),
    ),
  );
}

MatrixRecallState _state({
  required MatrixRecallPhase phase,
  bool replayHintVisible = false,
  bool isEvaluating = false,
  int? wrongTileIndex,
  int sequenceLength = 3,
  int currentSequenceIndex = 0,
  int maxRewardedSequenceIndex = -1,
}) {
  return MatrixRecallState(
    phase: phase,
    sequence: List<int>.generate(sequenceLength, (i) => i % 9),
    currentSequenceIndex: currentSequenceIndex,
    sequenceLength: sequenceLength,
    gridSize: 3,
    isEvaluating: isEvaluating,
    replayHintVisible: replayHintVisible,
    wrongTileIndex: wrongTileIndex,
    maxRewardedSequenceIndex: maxRewardedSequenceIndex,
  );
}

Color? _iconColor(WidgetTester tester, IconData icon) {
  final widget = tester.widget<Icon>(find.byIcon(icon));
  return widget.color;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WATCH FIRST banner shows English watch copy', (tester) async {
    await tester.pumpWidget(
      _bannerApp(locale: const Locale('en'), phase: MatrixRecallPhase.watch),
    );

    expect(find.text('WATCH FIRST'), findsOneWidget);
    expect(find.text("Watch the sequence. Don't tap yet."), findsOneWidget);
    expect(
      _iconColor(tester, Icons.visibility_rounded),
      AppColors.onAccent,
    );
  });

  testWidgets('WATCH pill uses filled teal with white foreground',
      (tester) async {
    await tester.pumpWidget(
      _bannerApp(locale: const Locale('en'), phase: MatrixRecallPhase.watch),
    );

    final chip = tester.widget<AnimatedContainer>(
      find.descendant(
        of: find.byType(MatrixRecallPhaseBanner),
        matching: find.byType(AnimatedContainer),
      ),
    );
    final decoration = chip.decoration! as BoxDecoration;
    expect(decoration.color, MatrixRecallPhaseBanner.watchPillFill);
    expect(
      (decoration.border! as Border).top.color,
      MatrixRecallPhaseBanner.watchPillBorder,
    );

    final heading = tester.widget<Text>(find.text('WATCH FIRST'));
    expect(heading.style?.color, AppColors.onAccent);
    expect(
      _iconColor(tester, Icons.visibility_rounded),
      AppColors.onAccent,
    );
  });

  testWidgets('YOUR TURN banner uses green play accent', (tester) async {
    await tester.pumpWidget(
      _bannerApp(locale: const Locale('en'), phase: MatrixRecallPhase.play),
    );

    expect(find.text('YOUR TURN!'), findsOneWidget);
    expect(find.text('Tap the tiles in the same order.'), findsOneWidget);
    expect(_iconColor(tester, Icons.touch_app_rounded), AppColors.correct);
  });

  testWidgets('watch and play banner accents differ', (tester) async {
    final watch = MatrixRecallPhaseBanner.accentFor(
      phase: MatrixRecallPhase.watch,
      replayHintVisible: false,
    );
    final play = MatrixRecallPhaseBanner.accentFor(
      phase: MatrixRecallPhase.play,
      replayHintVisible: false,
    );
    expect(watch, MatrixRecallPhaseBanner.watchPillFill);
    expect(play, AppColors.correct);
    expect(watch, isNot(play));
  });

  testWidgets('retry message replaces watch instruction', (tester) async {
    await tester.pumpWidget(
      _bannerApp(
        locale: const Locale('en'),
        phase: MatrixRecallPhase.watch,
        replayHintVisible: true,
      ),
    );

    expect(find.text('WATCH FIRST'), findsOneWidget);
    expect(find.text('Watch the same sequence again.'), findsOneWidget);
    expect(
      MatrixRecallPhaseBanner.accentFor(
        phase: MatrixRecallPhase.play,
        replayHintVisible: true,
      ),
      MatrixRecallPhaseBanner.watchPillFill,
    );
  });

  testWidgets('Turkish strings are displayed for watch, play, and retry',
      (tester) async {
    await tester.pumpWidget(
      _bannerApp(locale: const Locale('tr'), phase: MatrixRecallPhase.watch),
    );
    expect(find.text('ÖNCE İZLE'), findsOneWidget);
    expect(find.text('Sırayı izle, henüz dokunma.'), findsOneWidget);

    await tester.pumpWidget(
      _bannerApp(locale: const Locale('tr'), phase: MatrixRecallPhase.play),
    );
    await tester.pump();
    expect(find.text('SIRA SENDE!'), findsOneWidget);
    expect(find.text('Karelere aynı sırayla dokun.'), findsOneWidget);

    await tester.pumpWidget(
      _bannerApp(
        locale: const Locale('tr'),
        phase: MatrixRecallPhase.play,
        replayHintVisible: true,
      ),
    );
    await tester.pump();
    expect(find.text('Aynı diziyi tekrar izle.'), findsOneWidget);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('gameplay watch dims background and keeps board undimmed',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: _state(phase: MatrixRecallPhase.watch, sequenceLength: 5),
      ),
    );
    await tester.pump();

    final background = tester.widget<GameScreenBackground>(
      find.byType(GameScreenBackground),
    );
    expect(background.dimOpacity, MatrixRecallScreen.watchDimOpacity);
    expect(background.dimOpacity, greaterThan(0));

    expect(find.byType(MatrixRecallPhaseBanner), findsOneWidget);
    expect(find.text('WATCH FIRST'), findsOneWidget);
    expect(find.byType(MatrixRecallBoard), findsOneWidget);
    expect(find.byType(CandyMemoryTile), findsNWidgets(9));
    expect(find.text('SEQUENCE 5'), findsOneWidget);
    expect(find.textContaining('/'), findsNothing);
    expect(tester.takeException(), isNull);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('gameplay play clears background dim and shows play banner',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: _state(
          phase: MatrixRecallPhase.play,
          sequenceLength: 7,
          currentSequenceIndex: 4,
          maxRewardedSequenceIndex: 6,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(MatrixRecallPhaseBanner.transitionDuration);

    final background = tester.widget<GameScreenBackground>(
      find.byType(GameScreenBackground),
    );
    expect(background.dimOpacity, 0);

    expect(find.byType(MatrixRecallPhaseBanner), findsOneWidget);
    expect(find.text('YOUR TURN!'), findsOneWidget);
    expect(find.byType(MatrixRecallBoard), findsOneWidget);
    expect(find.byType(CandyMemoryTile), findsNWidgets(9));
    expect(find.text('SEQUENCE 7'), findsOneWidget);
    expect(find.text('4 / 7'), findsOneWidget);
    expect(find.textContaining('6 /'), findsNothing);
    expect(tester.takeException(), isNull);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('replay watch keeps background dim without centered turn cue',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final notifier = _ControllableMatrixRecallNotifier(
      _state(phase: MatrixRecallPhase.watch),
    );

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: notifier.seed,
        notifier: notifier,
      ),
    );
    await tester.pump();

    notifier.replace(_state(phase: MatrixRecallPhase.play));
    await tester.pump();
    await tester.pump(MatrixRecallPhaseBanner.transitionDuration);
    expect(
      tester
          .widget<GameScreenBackground>(find.byType(GameScreenBackground))
          .dimOpacity,
      0,
    );
    expect(find.text('YOUR TURN!'), findsWidgets);

    notifier.replace(
      _state(
        phase: MatrixRecallPhase.play,
        replayHintVisible: true,
        wrongTileIndex: 1,
      ),
    );
    await tester.pump();
    await tester.pump(MatrixRecallPhaseBanner.transitionDuration);

    expect(
      tester
          .widget<GameScreenBackground>(find.byType(GameScreenBackground))
          .dimOpacity,
      MatrixRecallScreen.watchDimOpacity,
    );
    expect(find.text('Watch the same sequence again.'), findsOneWidget);
    expect(
      tester
          .widget<MatrixRecallPhaseBanner>(find.byType(MatrixRecallPhaseBanner))
          .replayHintVisible,
      isTrue,
    );

    await _disposeAnimateTimers(tester);
  });

  testWidgets('retry hold shows sequence length without attempt progress',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: _state(
          phase: MatrixRecallPhase.play,
          replayHintVisible: true,
          wrongTileIndex: 2,
          sequenceLength: 7,
          currentSequenceIndex: 3,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('SEQUENCE 7'), findsOneWidget);
    expect(find.text('3 / 7'), findsNothing);
    expect(find.text('Watch the same sequence again.'), findsOneWidget);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('Turkish sequence length label is localized', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('tr'),
        size: const Size(320, 568),
        state: _state(phase: MatrixRecallPhase.watch, sequenceLength: 4),
      ),
    );
    await tester.pump();

    expect(find.text('DİZİ 4'), findsOneWidget);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('only the wrong tile is marked incorrect', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            height: 320,
            child: MatrixRecallBoard(
              gridSize: 3,
              litTileIndex: null,
              wrongTileIndex: 4,
              inputUnlocked: false,
              phase: MatrixRecallPhase.play,
              onTileTapped: (_) {},
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    final tiles =
        tester.widgetList<CandyMemoryTile>(find.byType(CandyMemoryTile));
    expect(tiles, hasLength(9));
    expect(tiles.where((tile) => tile.isWrong), hasLength(1));
    expect(tiles.singleWhere((tile) => tile.isWrong).index, 4);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('Matrix Recall burst disables grid-wide error effects',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: _state(
          phase: MatrixRecallPhase.play,
          wrongTileIndex: 1,
          isEvaluating: true,
        ),
      ),
    );
    await tester.pump();

    final burst = tester.widget<AnswerFeedbackBurst>(
      find.byType(AnswerFeedbackBurst),
    );
    expect(burst.applyErrorEffectsToChild, isFalse);
    expect(burst.applyErrorTint, isFalse);
    expect(burst.showErrorBorder, isFalse);
    expect(burst.showSuccessScore, isFalse);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('board input remains disabled during WATCH', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final state = _state(phase: MatrixRecallPhase.watch);
    expect(state.inputUnlocked, isFalse);

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: state,
      ),
    );
    await tester.pump();

    final board =
        tester.widget<MatrixRecallBoard>(find.byType(MatrixRecallBoard));
    expect(board.inputUnlocked, isFalse);
    expect(find.byType(CandyMemoryTile), findsNWidgets(9));

    await tester.tap(find.byType(MatrixRecallBoard));
    await tester.pump();
    expect(find.byType(MatrixRecallBoard), findsOneWidget);

    await _disposeAnimateTimers(tester);
  });

  testWidgets('tutorial demo keeps background undimmed and suppresses chrome',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final overlayKey = GlobalKey();
    final pointer = TutorialPointerController(overlayKey: overlayKey);
    addTearDown(pointer.dispose);

    final notifier = _ControllableMatrixRecallNotifier(
      _state(phase: MatrixRecallPhase.watch, sequenceLength: 3),
    );

    await tester.pumpWidget(
      _screenHarness(
        locale: const Locale('en'),
        size: const Size(320, 568),
        state: notifier.seed,
        isTutorial: true,
        overlayKey: overlayKey,
        pointerController: pointer,
        notifier: notifier,
      ),
    );
    await tester.pump();

    final background = tester.widget<GameScreenBackground>(
      find.byType(GameScreenBackground),
    );
    expect(background.dimOpacity, 0);

    expect(find.byType(MatrixRecallPhaseBanner), findsNothing);
    expect(find.byType(MatrixRecallProgressLabel), findsNothing);
    // Demo card badge only — no gameplay phase banner.
    expect(find.text('WATCH FIRST'), findsOneWidget);
    expect(find.text('SEQUENCE 3'), findsNothing);
    expect(find.byType(MatrixRecallBoard), findsOneWidget);
    expect(find.text('Watch the sequence...'), findsOneWidget);

    notifier.replace(_state(phase: MatrixRecallPhase.play, sequenceLength: 3));
    await tester.pump();
    expect(
      tester
          .widget<GameScreenBackground>(find.byType(GameScreenBackground))
          .dimOpacity,
      0,
    );
    expect(find.byType(MatrixRecallPhaseBanner), findsNothing);
    expect(find.text('Your turn!'), findsOneWidget);

    await _disposeAnimateTimers(tester);
  });
}
