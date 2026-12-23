// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Sand Sort : Puzzle Game';

  @override
  String get homeTitle => 'SAND SORT';

  @override
  String get homeSubtitle => 'REAGENZGLAS-PUZZLE';

  @override
  String homePlay(int level) {
    return 'SPIELEN · LEVEL $level';
  }

  @override
  String homeContinue(int level) {
    return 'WEITER · LEVEL $level';
  }

  @override
  String get homeLevels => 'LEVEL';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$solved von $total Leveln gelöst';
  }

  @override
  String get settings => 'Einstellungen';

  @override
  String get back => 'Zurück';

  @override
  String get close => 'Schließen';

  @override
  String get home => 'Start';

  @override
  String get next => 'Weiter';

  @override
  String get skip => 'Überspringen';

  @override
  String get gotIt => 'Verstanden!';

  @override
  String get selectLevel => 'LEVEL WÄHLEN';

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
      other: '$stars Sterne',
      one: '1 Stern',
    );
    return 'Level $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'Level $level gesperrt';
  }

  @override
  String get hintMystery => 'Rätsel';

  @override
  String get hintSpecial => 'Spezial';

  @override
  String get difficultyTutorial => 'Tutorial';

  @override
  String get difficultyEasy => 'Leicht';

  @override
  String get difficultyMedium => 'Mittel';

  @override
  String get difficultyHard => 'Schwer';

  @override
  String get difficultyExpert => 'Experte';

  @override
  String get difficultyMaster => 'Meister';

  @override
  String get difficultyChallenge => 'Herausforderung';

  @override
  String get difficultyLegend => 'Legende';

  @override
  String get difficultyMythic => 'Mythisch';

  @override
  String get difficultyImmortal => 'Unsterblich';

  @override
  String levelLabel(int level) {
    return 'LEVEL $level';
  }

  @override
  String movesLabel(int moves) {
    return 'ZÜGE $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'ZÜGE $moves / $target';
  }

  @override
  String get restartLevel => 'Level neu starten';

  @override
  String newMechanic(String text) {
    return 'NEU: $text';
  }

  @override
  String get mechanicPour =>
      'Tippe ein Glas an, dann ein anderes, um den Sand umzufüllen';

  @override
  String get mechanicSameColor => 'Nur gleiche Farben lassen sich stapeln';

  @override
  String get mechanicPowerUps => 'Rückgängig, Mischen und Glas hinzufügen';

  @override
  String get mechanicPlanAhead => 'Plane mehrere Züge voraus';

  @override
  String get mechanicOneSpareTube => 'Nur ein freies Glas!';

  @override
  String get mechanicBiggerBoards => 'Größere Spielfelder';

  @override
  String get mechanicScattered =>
      'Eine Farbe ist über fast alle Gläser verteilt';

  @override
  String get mechanicMystery =>
      'Rätselsand: Verdeckte Farben erscheinen, sobald sie oben liegen';

  @override
  String get mechanicTallTubes => 'Speziallevel: höhere Gläser';

  @override
  String get mechanicMoveTargets => 'Zugziel: Bleib im Ziel für 3 Sterne';

  @override
  String get mechanicLegend =>
      'Legenden-Level: harte Felder, kaum Raum für Fehler';

  @override
  String get mechanicMythic =>
      'Mythische Level: alle Farben, kaum Luft zum Atmen';

  @override
  String get mechanicImmortal => 'Unsterbliche Level: jedes Feld am Limit';

  @override
  String get restartTitle => 'NEU STARTEN?';

  @override
  String get restartBody =>
      'Dieses Level neu beginnen?\nFreigeschaltete Level bleiben erhalten.';

  @override
  String get cancel => 'ABBRECHEN';

  @override
  String get restart => 'NEU STARTEN';

  @override
  String get noMovesTitle => 'KEINE ZÜGE MEHR';

  @override
  String get noMovesBody =>
      'Es gibt keine gültigen Züge mehr. Nutze ein Power-up oder starte neu.';

  @override
  String get undo => 'ZURÜCK';

  @override
  String get shuffle => 'MISCHEN';

  @override
  String get addTube => 'GLAS DAZU';

  @override
  String get timeUpTitle => 'ZEIT ABGELAUFEN!';

  @override
  String get timeUpBody => 'Die Zeit ist um. Versuch es noch einmal!';

  @override
  String get retry => 'NOCHMAL';

  @override
  String get homeButton => 'START';

  @override
  String get specialLevelTitle => 'SPEZIALLEVEL';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'Hohe Gläser fassen je $capacity Schichten Sand.\nSortiere $colors Farben.';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'Hohe Gläser fassen je $capacity Schichten Sand.\nSortiere $colors Farben - und achte auf Rätselsand!';
  }

  @override
  String get play => 'SPIELEN';

  @override
  String get levelCompleteTitle => 'LEVEL GESCHAFFT!';

  @override
  String levelSolvedIn(int level) {
    return 'Level $level gelöst in';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ZÜGEN',
      one: '1 ZUG',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return 'Ziel von $target erreicht!';
  }

  @override
  String goalMoves(int target) {
    return 'Ziel: $target Züge';
  }

  @override
  String get continueButton => 'WEITER';

  @override
  String get allLevelsDone => 'ALLE LEVEL GESCHAFFT!';

  @override
  String get replayLevel => 'Level wiederholen';

  @override
  String get noUndosLeft =>
      'Kein Rückgängig mehr - starte das Level neu, um Power-ups aufzufüllen.';

  @override
  String get noShufflesLeft =>
      'Kein Mischen mehr - starte das Level neu, um Power-ups aufzufüllen.';

  @override
  String get noExtraTubesLeft =>
      'Keine Extra-Gläser mehr - starte das Level neu, um Power-ups aufzufüllen.';

  @override
  String get nothingToUndo => 'Noch nichts rückgängig zu machen.';

  @override
  String get watchAdTitle => 'WERBUNG ANSEHEN?';

  @override
  String get watchAdBodyUndo =>
      'Sieh dir eine kurze Werbung an, um 1 extra Rückgängig zu erhalten.';

  @override
  String get watchAdBodyShuffle =>
      'Sieh dir eine kurze Werbung an, um 1 extra Mischen zu erhalten.';

  @override
  String get watchAdBodyAddTube =>
      'Sieh dir eine kurze Werbung an, um 1 extra Glas zu erhalten.';

  @override
  String get watchAdConfirm => 'WERBUNG ANSEHEN';

  @override
  String get watchAdUnavailable =>
      'Die Werbung ist noch nicht bereit. Versuche es gleich noch einmal.';

  @override
  String get watchAdUndo => 'WERBUNG: RÜCKGÄNGIG';

  @override
  String get watchAdShuffle => 'WERBUNG: MISCHEN';

  @override
  String get watchAdAddTube => 'WERBUNG: EXTRA-GLAS';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, noch $count';
  }

  @override
  String get tutorialTapTube => 'Tippe ein Glas an, um es anzuheben';

  @override
  String get tutorialTapAnother => 'Tippe ein anderes Glas an, um umzufüllen';

  @override
  String get tutorialSameColor =>
      'Nur Sand derselben Farbe kann zusammen umgefüllt werden.';

  @override
  String get tutorialSameColorIntro =>
      'Tippe ein Glas an, um es anzuheben\nNur gleiche Farben lassen sich stapeln!';

  @override
  String get skipTutorial => 'Tutorial überspringen';

  @override
  String get tutorialUndoBody => 'Nimm deinen letzten Zug zurück.';

  @override
  String get tutorialShuffleBody =>
      'Mische den Sand zu einem neuen, lösbaren Rätsel.';

  @override
  String get tutorialAddTubeBody =>
      'Erhalte ein zusätzliches leeres Glas für dieses Level.';

  @override
  String get settingsTitle => 'EINSTELLUNGEN';

  @override
  String get sectionAudio => 'AUDIO';

  @override
  String get sectionAppearance => 'DARSTELLUNG';

  @override
  String get sectionGeneral => 'ALLGEMEIN';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get music => 'Musik';

  @override
  String get vibration => 'Vibration';

  @override
  String get theme => 'Design';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get language => 'Sprache';

  @override
  String get languageTitle => 'SPRACHE';

  @override
  String get howToPlay => 'Spielanleitung';

  @override
  String get resume => 'FORTSETZEN';

  @override
  String get restartLevelButton => 'LEVEL NEU STARTEN';

  @override
  String get exitToHome => 'ZUM STARTBILDSCHIRM';

  @override
  String get done => 'FERTIG';

  @override
  String get howToPlayTitle => 'SPIELANLEITUNG';

  @override
  String get htpGoalTitle => 'Sortiere den Sand';

  @override
  String get htpGoalBody =>
      'Fülle jedes Glas mit nur einer Sandfarbe, um das Level zu schaffen.';

  @override
  String get htpPourTitle => 'Tippen zum Umfüllen';

  @override
  String get htpPourBody =>
      'Tippe ein Glas an, um es anzuheben, und dann ein anderes, um den obersten Sand hineinzufüllen.';

  @override
  String get htpMatchTitle => 'Farben kombinieren';

  @override
  String get htpMatchBody =>
      'Sand passt nur in ein leeres Glas oder auf dieselbe Farbe - und nur, wenn Platz ist.';

  @override
  String get htpPowerUpsTitle => 'Power-ups nutzen';

  @override
  String get htpPowerUpsBody =>
      'Festgefahren? Mach einen Zug rückgängig, mische den Sand oder füge ein Glas hinzu. Ein Neustart füllt sie wieder auf.';

  @override
  String get htpStarsTitle => 'Sterne sammeln';

  @override
  String get htpStarsBody =>
      'Schaffe es in weniger Zügen für 3 Sterne. Achte auf Rätselsand, Zeitlevel und hohe Gläser!';

  @override
  String pageIndicator(int current, int total) {
    return 'Schritt $current von $total';
  }
}
