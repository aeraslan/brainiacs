// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Brainiacs';

  @override
  String get commonBack => 'Back';

  @override
  String get commonMenu => 'Menu';

  @override
  String get commonScore => 'Score';

  @override
  String get commonClear => 'C';

  @override
  String get commonScrollForMore => 'Scroll for more';

  @override
  String get commonDismiss => 'Dismiss';

  @override
  String get menuSubtitle => 'Train your brain. Beat the clock.';

  @override
  String get menuNewGame => 'New Game';

  @override
  String get menuPractice => 'Practice';

  @override
  String get menuMyProgress => 'My Progress';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuSettingsTooltip => 'Settings';

  @override
  String get practiceTitle => 'Practice';

  @override
  String get practiceQuickOps => 'Quick Ops';

  @override
  String get practiceMissingOp => 'Missing Op';

  @override
  String get practiceCards => 'Cards';

  @override
  String get practiceRecall => 'Recall';

  @override
  String get practiceCubeCount => 'Cube Count';

  @override
  String get practiceBalance => 'Balance';

  @override
  String get practiceAsteroids => 'Visual Sort';

  @override
  String get practiceColorClash => 'Color Clash';

  @override
  String get rankDecayTitle => 'Mind getting rusty!';

  @override
  String get rankDecayBody =>
      'Your mind is getting rusty! You haven\'t trained in over a week, so your rank has dropped. Time to win it back!';

  @override
  String get rankDecayCta => 'Let\'s train!';

  @override
  String get rankDecayDismiss => 'Dismiss rank decay notice';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsSystemDefault => 'System Default';

  @override
  String get settingsEnglish => 'English';

  @override
  String get settingsTurkish => 'Türkçe';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsMusic => 'Music';

  @override
  String get settingsMusicDescription => 'Background music';

  @override
  String get settingsSoundEffects => 'Sound Effects';

  @override
  String get settingsSoundEffectsDescription => 'Game sounds and feedback';

  @override
  String get pauseTitle => 'Paused';

  @override
  String get pauseResume => 'Resume';

  @override
  String get pauseEndPractice => 'End Practice';

  @override
  String get pauseQuitToMenu => 'Quit to Menu';

  @override
  String get pauseMusic => 'Music';

  @override
  String get pauseSoundEffects => 'Sound Effects';

  @override
  String get pauseDismiss => 'Dismiss pause menu';

  @override
  String get pausePenaltyFirstFree => 'First pause is free. No time penalty.';

  @override
  String pausePenaltyResuming(int seconds) {
    return 'Resuming costs $seconds seconds. Each additional pause costs 1 more second.';
  }

  @override
  String get pausePenaltyAutomatic =>
      'Game paused automatically. No time penalty.';

  @override
  String get tutorialHowToPlay => 'HOW TO PLAY';

  @override
  String get tutorialWatchFirst => 'WATCH FIRST';

  @override
  String get tutorialPlay => 'PLAY!';

  @override
  String get tutorialQuickMathTitle => 'Quick Math';

  @override
  String get tutorialQuickMathSubtitle =>
      'Solve the equation as fast as you can.';

  @override
  String get tutorialQuickMathStep1 => 'Solve the equation.';

  @override
  String get tutorialQuickMathStep2 => 'Tap the digits of the answer.';

  @override
  String get tutorialQuickMathStep3 => 'Correct answers unlock harder sums.';

  @override
  String get tutorialMissingOperatorTitle => 'Missing Operator';

  @override
  String get tutorialMissingOperatorSubtitle =>
      'Complete the equation with the right operator.';

  @override
  String get tutorialMissingOperatorStep1 =>
      'Find the missing operator to complete the equation.';

  @override
  String get tutorialMissingOperatorStep2 =>
      'Answer correctly to unlock harder equations.';

  @override
  String get tutorialMissingOperatorStep3 => 'Think fast, but stay accurate!';

  @override
  String get tutorialCardMatchTitle => 'Card Match';

  @override
  String get tutorialCardMatchSubtitle => 'Memorize, then match the pairs.';

  @override
  String get tutorialCardMatchStep1 =>
      'Memorize the cards while they are face up.';

  @override
  String get tutorialCardMatchStep2 => 'Flip two cards to find a pair.';

  @override
  String get tutorialCardMatchStep3 => 'Clear the board to get more cards.';

  @override
  String get tutorialMatrixRecallTitle => 'Matrix Recall';

  @override
  String get tutorialMatrixRecallSubtitle =>
      'Watch the sequence, then tap it back.';

  @override
  String get tutorialMatrixRecallStep1 => 'Watch the tiles light up.';

  @override
  String get tutorialMatrixRecallStep2 => 'Tap them back in the same order.';

  @override
  String get tutorialMatrixRecallStep3 => 'Each round adds one more tile.';

  @override
  String get tutorialCubeCountTitle => 'Cube Count';

  @override
  String get tutorialCubeCountSubtitle => 'Count every cube in the stack.';

  @override
  String get tutorialCubeCountStep1 =>
      'Count every cube, including hidden ones.';

  @override
  String get tutorialCubeCountStep2 => 'Enter the total on the pad.';

  @override
  String get tutorialCubeCountStep3 => 'Correct counts unlock taller stacks.';

  @override
  String get tutorialBalanceLogicTitle => 'Balance Logic';

  @override
  String get tutorialBalanceLogicSubtitle =>
      'Use the scales to compare weights.';

  @override
  String get tutorialBalanceLogicStep1 => 'Read the scales.';

  @override
  String get tutorialBalanceLogicStep2 => 'Pick the heaviest object.';

  @override
  String get tutorialBalanceLogicStep3 =>
      'Correct picks unlock tougher puzzles.';

  @override
  String get tutorialAsteroidsTitle => 'Visual Sort';

  @override
  String get tutorialAsteroidsSubtitle =>
      'Tap the asteroids in ascending order.';

  @override
  String get tutorialAsteroidsStep1 =>
      'Tap the asteroids from lowest to highest.';

  @override
  String get tutorialAsteroidsStep2 => 'A wrong tap shakes the asteroid.';

  @override
  String get tutorialAsteroidsStep3 =>
      'Clear the field to face more asteroids.';

  @override
  String get tutorialColorClashTitle => 'Color Clash';

  @override
  String get tutorialColorClashSubtitle =>
      'Follow the rule: match the ink or the word.';

  @override
  String get tutorialColorClashStep1 => 'Check the rule: ink color or word.';

  @override
  String get tutorialColorClashStep2 => 'Tap the matching color.';

  @override
  String get tutorialColorClashStep3 =>
      'Correct answers unlock tougher clashes.';

  @override
  String get countdownGo => 'GO!';

  @override
  String get countdownGetReady => 'Get ready';

  @override
  String get countdownLetsPlay => 'Let’s play';

  @override
  String get countdownStartingSoon => 'Starting soon';

  @override
  String get cardMatchWrong => 'Wrong!';

  @override
  String get cardMatchMemorize => 'Memorize the cards...';

  @override
  String get matrixRecallWatch => 'Watch the sequence...';

  @override
  String get matrixRecallYourTurn => 'Your turn!';

  @override
  String get matrixRecallWatchHeading => 'WATCH FIRST';

  @override
  String get matrixRecallWatchInstruction =>
      'Watch the sequence. Don\'t tap yet.';

  @override
  String get matrixRecallPlayHeading => 'YOUR TURN!';

  @override
  String get matrixRecallPlayInstruction => 'Tap the tiles in the same order.';

  @override
  String get matrixRecallRetryInstruction => 'Watch the same sequence again.';

  @override
  String matrixRecallSequenceLength(int length) {
    return 'SEQUENCE $length';
  }

  @override
  String get colorClashMatchColor => 'Match the COLOR!';

  @override
  String get colorClashMatchText => 'Read the TEXT!';

  @override
  String get colorClashRed => 'Red';

  @override
  String get colorClashBlue => 'Blue';

  @override
  String get colorClashGreen => 'Green';

  @override
  String get colorClashYellow => 'Yellow';

  @override
  String get colorClashPink => 'Pink';

  @override
  String get colorClashPurple => 'Purple';

  @override
  String get asteroidOne => 'ONE';

  @override
  String get asteroidTwo => 'TWO';

  @override
  String get asteroidThree => 'THREE';

  @override
  String get asteroidFour => 'FOUR';

  @override
  String get asteroidFive => 'FIVE';

  @override
  String get asteroidSix => 'SIX';

  @override
  String get asteroidSeven => 'SEVEN';

  @override
  String get asteroidEight => 'EIGHT';

  @override
  String get asteroidNine => 'NINE';

  @override
  String get asteroidTen => 'TEN';

  @override
  String get asteroidEleven => 'ELEVEN';

  @override
  String get asteroidTwelve => 'TWELVE';

  @override
  String get asteroidThirteen => 'THIRTEEN';

  @override
  String get asteroidFourteen => 'FOURTEEN';

  @override
  String get asteroidFifteen => 'FIFTEEN';

  @override
  String get asteroidSixteen => 'SIXTEEN';

  @override
  String get asteroidSeventeen => 'SEVENTEEN';

  @override
  String get asteroidEighteen => 'EIGHTEEN';

  @override
  String get asteroidNineteen => 'NINETEEN';

  @override
  String get asteroidTwenty => 'TWENTY';

  @override
  String get hudPauseHome => 'Pause menu';

  @override
  String hudTimePenalty(int seconds) {
    return '-${seconds}s';
  }

  @override
  String get categoryMath => 'Math';

  @override
  String get categoryMemory => 'Memory';

  @override
  String get categoryAnalytic => 'Analytic';

  @override
  String get categoryVisual => 'Visual';

  @override
  String get timesUpTitle => 'Time\'s Up!';

  @override
  String get scoreGameOver => 'Game Over';

  @override
  String get scoreTimeUp => 'Time\'s Up!';

  @override
  String get scoreFinalScore => 'Final Score';

  @override
  String get scorePlayAgain => 'Play Again';

  @override
  String get scoreThisRun => 'This run';

  @override
  String get scoreNewHighScore => 'New high score';

  @override
  String get scoreNewRankUnlocked => 'New Rank Unlocked!';

  @override
  String get scoreYourRank => 'Your Rank This Run';

  @override
  String get scoreNice => 'Continue';

  @override
  String get scoreDismissRankReveal => 'Dismiss rank reveal';

  @override
  String rankOf(int number, int total) {
    return 'Rank $number of $total';
  }

  @override
  String get rankTopReached => 'Top rank reached';

  @override
  String rankNext(String name) {
    return 'Next: $name';
  }

  @override
  String rankScoreRequirement(int score) {
    return 'Score $score+ in one game';
  }

  @override
  String rankThisRunProgress(String runScore, String nextScore) {
    return 'This run: $runScore / $nextScore';
  }

  @override
  String get rankViewAll => 'View All Ranks';

  @override
  String get rankAllRanks => 'All Ranks';

  @override
  String get rankYou => 'YOU';

  @override
  String rankLadderEntry(int number, int score) {
    return 'Rank $number · $score+ pts';
  }

  @override
  String rankLadderExplainer(int days) {
    return 'Train at least once every $days days to keep your rank. Practice games don\'t count.';
  }

  @override
  String get rankDefendToday => 'defend today';

  @override
  String rankDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String rankDefendChipNew(String name) {
    return 'New held rank: $name — defend today!';
  }

  @override
  String rankDefendChipDefend(String name, String status) {
    return '$name — $status';
  }

  @override
  String rankDefendChipDefended(String name, String status) {
    return '$name defended — $status';
  }

  @override
  String rankDefendChipHeld(String name, String status) {
    return 'Held: $name — $status';
  }

  @override
  String get rankRevealPromotionHeading => 'NEW RANK UNLOCKED!';

  @override
  String get rankRevealDefendedHeading => 'RANK DEFENDED!';

  @override
  String get rankRevealSessionHeading => 'YOUR RANK THIS RUN';

  @override
  String get rankDormantMindName => 'Single Brain Cell';

  @override
  String get rankDormantMindDescription => 'One brain cell. Zero backup plans.';

  @override
  String get rankMindApprenticeName => 'Brain Not Found';

  @override
  String get rankMindApprenticeDescription =>
      'Error 404: Intelligence not found.';

  @override
  String get rankActiveNeuronName => 'Caveman Mode';

  @override
  String get rankActiveNeuronDescription =>
      'Discovered fire. Still figuring out the calculator.';

  @override
  String get rankSharpIntellectName => 'Gifted But Lazy';

  @override
  String get rankSharpIntellectDescription =>
      'Your teachers saw potential. Your homework didn\'t.';

  @override
  String get rankAnalyticMindName => 'Mom\'s Little Genius';

  @override
  String get rankAnalyticMindDescription =>
      'Mom says you\'re a genius. She\'s totally unbiased.';

  @override
  String get rankQuantumBrainName => 'Galaxy Brain';

  @override
  String get rankQuantumBrainDescription =>
      'Your brain has officially expanded beyond reasonable limits.';

  @override
  String get rankSynapseLordName => 'NASA Is Calling';

  @override
  String get rankSynapseLordDescription =>
      'They called three times. You were busy solving Sudoku.';

  @override
  String get rankBrainiacName => 'Certified Brainiac';

  @override
  String get rankBrainiacDescription =>
      'AI asks YOU the questions now. We\'re slightly concerned.';

  @override
  String get progressTitle => 'My Progress';

  @override
  String get progressGamesPlayed => 'Games Played';

  @override
  String get progressPersonalBest => 'Personal Best';

  @override
  String get progressLatestScore => 'Latest Score';

  @override
  String get progressAverageScore => 'Average Score';

  @override
  String get progressLast10Runs => 'Last 10 runs';

  @override
  String get progressCategoryRecords => 'Category Records';

  @override
  String get progressRecentPerformance => 'Recent Performance';

  @override
  String get progressEmptyTitle => 'Your progress starts here!';

  @override
  String get progressEmptyBody =>
      'Complete your next New Game session to start building your performance history.';

  @override
  String get progressLegacyNote =>
      'Detailed score tracking starts with your next completed game.';

  @override
  String get progressEmDash => '—';

  @override
  String progressRunLabel(int number) {
    return 'Run $number';
  }

  @override
  String progressDaysStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Days',
      one: '1 Day',
    );
    return '$_temp0';
  }
}
