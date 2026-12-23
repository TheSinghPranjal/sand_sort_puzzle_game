// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sand Sort : Puzzle Game';

  @override
  String get homeTitle => 'SAND SORT';

  @override
  String get homeSubtitle => 'TEST TUBE PUZZLE';

  @override
  String homePlay(int level) {
    return 'PLAY · LEVEL $level';
  }

  @override
  String homeContinue(int level) {
    return 'CONTINUE · LEVEL $level';
  }

  @override
  String get homeLevels => 'LEVELS';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$solved of $total levels solved';
  }

  @override
  String get settings => 'Settings';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get home => 'Home';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get gotIt => 'Got it!';

  @override
  String get selectLevel => 'SELECT LEVEL';

  @override
  String levelBand(String name, int from, int to) {
    return '$name · $from-$to';
  }

  @override
  String levelTile(int level) {
    return 'Level $level';
  }

  @override
  String levelTileCompleted(int level, int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars stars',
      one: '1 star',
    );
    return 'Level $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'Level $level locked';
  }

  @override
  String get hintMystery => 'mystery';

  @override
  String get hintSpecial => 'special';

  @override
  String get difficultyTutorial => 'Tutorial';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get difficultyExpert => 'Expert';

  @override
  String get difficultyMaster => 'Master';

  @override
  String get difficultyChallenge => 'Challenge';

  @override
  String get difficultyLegend => 'Legend';

  @override
  String get difficultyMythic => 'Mythic';

  @override
  String get difficultyImmortal => 'Immortal';

  @override
  String levelLabel(int level) {
    return 'LEVEL $level';
  }

  @override
  String movesLabel(int moves) {
    return 'MOVES $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'MOVES $moves / $target';
  }

  @override
  String get restartLevel => 'Restart level';

  @override
  String newMechanic(String text) {
    return 'NEW: $text';
  }

  @override
  String get mechanicPour => 'Tap a tube, then tap another to pour its sand';

  @override
  String get mechanicSameColor => 'Only matching colors stack';

  @override
  String get mechanicPowerUps => 'Undo, Shuffle and Add Tube';

  @override
  String get mechanicPlanAhead => 'Plan several moves ahead';

  @override
  String get mechanicOneSpareTube => 'Only one spare tube!';

  @override
  String get mechanicBiggerBoards => 'Bigger boards';

  @override
  String get mechanicScattered =>
      'One color is scattered through nearly every tube';

  @override
  String get mechanicMystery =>
      'Mystery sand: hidden colors reveal when they reach the top';

  @override
  String get mechanicTallTubes => 'Special level: taller tubes';

  @override
  String get mechanicMoveTargets =>
      'Move targets: finish within the goal for 3 stars';

  @override
  String get mechanicLegend =>
      'Legend levels: brutal boards, little room for mistakes';

  @override
  String get mechanicMythic =>
      'Mythic levels: the full palette, almost no room to breathe';

  @override
  String get mechanicImmortal =>
      'Immortal levels: every board pushed to the limit';

  @override
  String get restartTitle => 'RESTART?';

  @override
  String get restartBody =>
      'Start this level over?\nYour unlocked levels are kept.';

  @override
  String get cancel => 'CANCEL';

  @override
  String get restart => 'RESTART';

  @override
  String get noMovesTitle => 'NO MOVES LEFT';

  @override
  String get noMovesBody =>
      'There are no legal moves. Try a power-up or restart.';

  @override
  String get undo => 'UNDO';

  @override
  String get shuffle => 'SHUFFLE';

  @override
  String get addTube => 'ADD TUBE';

  @override
  String get timeUpTitle => 'TIME\'S UP!';

  @override
  String get timeUpBody => 'The clock ran out. Give it another go!';

  @override
  String get retry => 'RETRY';

  @override
  String get homeButton => 'HOME';

  @override
  String get specialLevelTitle => 'SPECIAL LEVEL';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'Taller tubes hold $capacity layers of sand each.\nSort $colors colors.';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'Taller tubes hold $capacity layers of sand each.\nSort $colors colors - and watch out for mystery sand!';
  }

  @override
  String get play => 'PLAY';

  @override
  String get levelCompleteTitle => 'LEVEL COMPLETE!';

  @override
  String levelSolvedIn(int level) {
    return 'Level $level solved in';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MOVES',
      one: '1 MOVE',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return 'Goal of $target reached!';
  }

  @override
  String goalMoves(int target) {
    return 'Goal: $target moves';
  }

  @override
  String get continueButton => 'CONTINUE';

  @override
  String get allLevelsDone => 'ALL LEVELS DONE!';

  @override
  String get replayLevel => 'Replay level';

  @override
  String get noUndosLeft =>
      'No undos left - restart the level to refill power-ups.';

  @override
  String get noShufflesLeft =>
      'No shuffles left - restart the level to refill power-ups.';

  @override
  String get noExtraTubesLeft =>
      'No extra tubes left - restart the level to refill power-ups.';

  @override
  String get nothingToUndo => 'Nothing to undo yet.';

  @override
  String get watchAdTitle => 'WATCH AD?';

  @override
  String get watchAdBodyUndo => 'Watch a short ad to get 1 extra undo.';

  @override
  String get watchAdBodyShuffle => 'Watch a short ad to get 1 extra shuffle.';

  @override
  String get watchAdBodyAddTube => 'Watch a short ad to get 1 extra tube.';

  @override
  String get watchAdConfirm => 'WATCH AD';

  @override
  String get watchAdUnavailable =>
      'The ad is not ready yet. Try again in a moment.';

  @override
  String get watchAdUndo => 'WATCH AD: UNDO';

  @override
  String get watchAdShuffle => 'WATCH AD: SHUFFLE';

  @override
  String get watchAdAddTube => 'WATCH AD: EXTRA TUBE';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, $count left';
  }

  @override
  String get tutorialTapTube => 'Tap a Tube to Pick It Up';

  @override
  String get tutorialTapAnother => 'Tap another tube to pour into it';

  @override
  String get tutorialSameColor =>
      'Only sand of the same color can be poured together.';

  @override
  String get tutorialSameColorIntro =>
      'Tap a Tube to Pick It Up\nOnly matching colors can stack!';

  @override
  String get skipTutorial => 'Skip tutorial';

  @override
  String get tutorialUndoBody => 'Take back your last move.';

  @override
  String get tutorialShuffleBody =>
      'Remix the sand into a new, still-solvable puzzle.';

  @override
  String get tutorialAddTubeBody => 'Get an extra empty tube for this level.';

  @override
  String get settingsTitle => 'SETTINGS';

  @override
  String get sectionAudio => 'AUDIO';

  @override
  String get sectionAppearance => 'APPEARANCE';

  @override
  String get sectionGeneral => 'GENERAL';

  @override
  String get soundEffects => 'Sound Effects';

  @override
  String get music => 'Music';

  @override
  String get vibration => 'Vibration';

  @override
  String get theme => 'Theme';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get language => 'Language';

  @override
  String get languageTitle => 'LANGUAGE';

  @override
  String get howToPlay => 'How to Play';

  @override
  String get resume => 'RESUME';

  @override
  String get restartLevelButton => 'RESTART LEVEL';

  @override
  String get exitToHome => 'EXIT TO HOME';

  @override
  String get done => 'DONE';

  @override
  String get howToPlayTitle => 'HOW TO PLAY';

  @override
  String get htpGoalTitle => 'Sort the sand';

  @override
  String get htpGoalBody =>
      'Fill every tube with a single color of sand to clear the level.';

  @override
  String get htpPourTitle => 'Tap to pour';

  @override
  String get htpPourBody =>
      'Tap a tube to pick it up, then tap another tube to pour the top sand into it.';

  @override
  String get htpMatchTitle => 'Match colors';

  @override
  String get htpMatchBody =>
      'Sand can only go into an empty tube or onto the same color - and only if there is room.';

  @override
  String get htpPowerUpsTitle => 'Use power-ups';

  @override
  String get htpPowerUpsBody =>
      'Stuck? Undo a move, shuffle the sand or add an extra tube. Restarting a level refills them.';

  @override
  String get htpStarsTitle => 'Earn stars';

  @override
  String get htpStarsBody =>
      'Finish in fewer moves for 3 stars. Watch out for mystery sand, timed levels and taller tubes!';

  @override
  String pageIndicator(int current, int total) {
    return 'Step $current of $total';
  }
}
