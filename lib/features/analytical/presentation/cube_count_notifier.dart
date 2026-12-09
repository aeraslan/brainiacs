import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/cube_puzzle.dart';

class CubeCountState {
  const CubeCountState({
    required this.currentGrid,
    required this.userInput,
    required this.currentLevel,
    this.successToken = 0,
    this.errorToken = 0,
  });

  final CubePuzzle currentGrid;
  final String userInput;
  final int currentLevel;
  final int successToken;
  final int errorToken;

  int get expectedTotal => currentGrid.expectedTotal;

  int get requiredDigitCount => currentGrid.requiredDigitCount;

  CubeCountState copyWith({
    CubePuzzle? currentGrid,
    String? userInput,
    int? currentLevel,
    int? successToken,
    int? errorToken,
  }) {
    return CubeCountState(
      currentGrid: currentGrid ?? this.currentGrid,
      userInput: userInput ?? this.userInput,
      currentLevel: currentLevel ?? this.currentLevel,
      successToken: successToken ?? this.successToken,
      errorToken: errorToken ?? this.errorToken,
    );
  }
}

class CubeCountNotifier extends Notifier<CubeCountState> {
  static const int _easyTotalRetryLimit = 24;
  static const int _fallbackGenerationLevel = 3;

  /// Totals of 2 and 3 already presented in the current mini-game session.
  final Set<int> _presentedEasyTotals = <int>{};

  @override
  CubeCountState build() => _freshSession();

  void reset() {
    state = _freshSession();
  }

  void signalSuccess() {
    state = state.copyWith(successToken: state.successToken + 1);
  }

  void signalError() {
    state = state.copyWith(errorToken: state.errorToken + 1);
  }

  void appendDigit(int digit) {
    state = state.copyWith(userInput: '${state.userInput}$digit');
  }

  void clearLastDigit() {
    if (state.userInput.isEmpty) {
      return;
    }
    state = state.copyWith(
      userInput: state.userInput.substring(0, state.userInput.length - 1),
    );
  }

  void onCorrect() {
    final nextLevel = state.currentLevel + 1;
    final puzzle = _nextPuzzle(
      level: nextLevel,
      excluding: state.currentGrid,
    );
    state = CubeCountState(
      currentGrid: puzzle,
      userInput: '',
      currentLevel: nextLevel,
      successToken: state.successToken,
      errorToken: state.errorToken,
    );
  }

  void onIncorrect() {
    final puzzle = _nextPuzzle(
      level: state.currentLevel,
      excluding: state.currentGrid,
    );
    state = state.copyWith(
      currentGrid: puzzle,
      userInput: '',
    );
  }

  /// Discard the current puzzle and generate a new one at the same level.
  void rerollCurrent() {
    onIncorrect();
  }

  CubeCountState _freshSession() {
    _presentedEasyTotals.clear();
    final puzzle = _nextPuzzle(level: 1);
    return CubeCountState(
      currentGrid: puzzle,
      userInput: '',
      currentLevel: 1,
    );
  }

  CubePuzzle _nextPuzzle({
    required int level,
    CubePuzzle? excluding,
  }) {
    final puzzle = _generateAllowedPuzzle(
      playerLevel: level,
      excluding: excluding,
    );
    _recordPresentedEasyTotal(puzzle.expectedTotal);
    return puzzle;
  }

  CubePuzzle _generateAllowedPuzzle({
    required int playerLevel,
    CubePuzzle? excluding,
  }) {
    final needsEasyCap = playerLevel < _fallbackGenerationLevel;
    if (!needsEasyCap) {
      return CubePuzzle.generate(playerLevel, excluding: excluding);
    }

    if (_presentedEasyTotals.contains(2) &&
        _presentedEasyTotals.contains(3)) {
      return _fallbackPuzzle(playerLevel, excluding: excluding);
    }

    for (var attempt = 0; attempt < _easyTotalRetryLimit; attempt++) {
      final candidate = CubePuzzle.generate(
        playerLevel,
        excluding: excluding,
      );
      if (_isAllowedEasyTotal(candidate.expectedTotal)) {
        return candidate;
      }
    }

    return _fallbackPuzzle(playerLevel, excluding: excluding);
  }

  bool _isAllowedEasyTotal(int total) {
    if (total != 2 && total != 3) {
      return true;
    }
    return !_presentedEasyTotals.contains(total);
  }

  CubePuzzle _fallbackPuzzle(int playerLevel, {CubePuzzle? excluding}) {
    final generated = CubePuzzle.generate(
      _fallbackGenerationLevel,
      excluding: excluding,
    );
    // Keep the player's recorded level; only the layout uses level-3 rules.
    return CubePuzzle(
      heights: generated.heights,
      expectedTotal: generated.expectedTotal,
      level: playerLevel,
    );
  }

  void _recordPresentedEasyTotal(int total) {
    if (total == 2 || total == 3) {
      _presentedEasyTotals.add(total);
    }
  }
}

final cubeCountProvider =
    NotifierProvider<CubeCountNotifier, CubeCountState>(
  CubeCountNotifier.new,
);
