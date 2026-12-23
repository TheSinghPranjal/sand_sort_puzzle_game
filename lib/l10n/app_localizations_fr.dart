// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Sand Sort : Puzzle Game';

  @override
  String get homeTitle => 'SAND SORT';

  @override
  String get homeSubtitle => 'PUZZLE DE TUBES';

  @override
  String homePlay(int level) {
    return 'JOUER · NIVEAU $level';
  }

  @override
  String homeContinue(int level) {
    return 'CONTINUER · NIVEAU $level';
  }

  @override
  String get homeLevels => 'NIVEAUX';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$solved niveaux résolus sur $total';
  }

  @override
  String get settings => 'Paramètres';

  @override
  String get back => 'Retour';

  @override
  String get close => 'Fermer';

  @override
  String get home => 'Accueil';

  @override
  String get next => 'Suivant';

  @override
  String get skip => 'Passer';

  @override
  String get gotIt => 'Compris !';

  @override
  String get selectLevel => 'CHOISIR UN NIVEAU';

  @override
  String levelBand(String name, int from, int to) {
    return '$name · $from-$to';
  }

  @override
  String levelTile(int level) {
    return 'Niveau $level';
  }

  @override
  String levelTileCompleted(int level, int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars étoiles',
      one: '1 étoile',
    );
    return 'Niveau $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'Niveau $level verrouillé';
  }

  @override
  String get hintMystery => 'mystère';

  @override
  String get hintSpecial => 'spécial';

  @override
  String get difficultyTutorial => 'Tutoriel';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyen';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String get difficultyExpert => 'Expert';

  @override
  String get difficultyMaster => 'Maître';

  @override
  String get difficultyChallenge => 'Défi';

  @override
  String get difficultyLegend => 'Légende';

  @override
  String get difficultyMythic => 'Mythique';

  @override
  String get difficultyImmortal => 'Immortel';

  @override
  String levelLabel(int level) {
    return 'NIVEAU $level';
  }

  @override
  String movesLabel(int moves) {
    return 'COUPS $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'COUPS $moves / $target';
  }

  @override
  String get restartLevel => 'Recommencer le niveau';

  @override
  String newMechanic(String text) {
    return 'NOUVEAU : $text';
  }

  @override
  String get mechanicPour =>
      'Touchez un tube, puis un autre pour y verser son sable';

  @override
  String get mechanicSameColor => 'Seules les couleurs identiques s\'empilent';

  @override
  String get mechanicPowerUps => 'Annuler, Mélanger et Ajouter un tube';

  @override
  String get mechanicPlanAhead => 'Prévoyez plusieurs coups d\'avance';

  @override
  String get mechanicOneSpareTube => 'Un seul tube libre !';

  @override
  String get mechanicBiggerBoards => 'Plateaux plus grands';

  @override
  String get mechanicScattered =>
      'Une couleur est dispersée dans presque tous les tubes';

  @override
  String get mechanicMystery =>
      'Sable mystère : les couleurs cachées se révèlent en haut du tube';

  @override
  String get mechanicTallTubes => 'Niveau spécial : tubes plus hauts';

  @override
  String get mechanicMoveTargets =>
      'Objectif de coups : finissez dans l\'objectif pour 3 étoiles';

  @override
  String get mechanicLegend =>
      'Niveaux Légende : plateaux redoutables, peu de marge d\'erreur';

  @override
  String get mechanicMythic =>
      'Niveaux Mythiques : toute la palette, presque aucun répit';

  @override
  String get mechanicImmortal =>
      'Niveaux Immortels : chaque plateau poussé à l\'extrême';

  @override
  String get restartTitle => 'RECOMMENCER ?';

  @override
  String get restartBody =>
      'Recommencer ce niveau ?\nVos niveaux débloqués sont conservés.';

  @override
  String get cancel => 'ANNULER';

  @override
  String get restart => 'RECOMMENCER';

  @override
  String get noMovesTitle => 'PLUS DE COUPS';

  @override
  String get noMovesBody =>
      'Aucun coup possible. Essayez un bonus ou recommencez.';

  @override
  String get undo => 'ANNULER';

  @override
  String get shuffle => 'MÉLANGER';

  @override
  String get addTube => 'AJOUTER TUBE';

  @override
  String get timeUpTitle => 'TEMPS ÉCOULÉ !';

  @override
  String get timeUpBody => 'Le temps est écoulé. Retentez votre chance !';

  @override
  String get retry => 'RÉESSAYER';

  @override
  String get homeButton => 'ACCUEIL';

  @override
  String get specialLevelTitle => 'NIVEAU SPÉCIAL';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'Les grands tubes contiennent $capacity couches de sable.\nTriez $colors couleurs.';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'Les grands tubes contiennent $capacity couches de sable.\nTriez $colors couleurs, et attention au sable mystère !';
  }

  @override
  String get play => 'JOUER';

  @override
  String get levelCompleteTitle => 'NIVEAU TERMINÉ !';

  @override
  String levelSolvedIn(int level) {
    return 'Niveau $level résolu en';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count COUPS',
      one: '1 COUP',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return 'Objectif de $target atteint !';
  }

  @override
  String goalMoves(int target) {
    return 'Objectif : $target coups';
  }

  @override
  String get continueButton => 'CONTINUER';

  @override
  String get allLevelsDone => 'TOUS LES NIVEAUX FINIS !';

  @override
  String get replayLevel => 'Rejouer le niveau';

  @override
  String get noUndosLeft =>
      'Plus d\'annulations - recommencez le niveau pour recharger les bonus.';

  @override
  String get noShufflesLeft =>
      'Plus de mélanges - recommencez le niveau pour recharger les bonus.';

  @override
  String get noExtraTubesLeft =>
      'Plus de tubes en plus - recommencez le niveau pour recharger les bonus.';

  @override
  String get nothingToUndo => 'Rien à annuler pour l\'instant.';

  @override
  String get watchAdTitle => 'VOIR LA PUB ?';

  @override
  String get watchAdBodyUndo =>
      'Regardez une courte pub pour obtenir 1 annulation en plus.';

  @override
  String get watchAdBodyShuffle =>
      'Regardez une courte pub pour obtenir 1 mélange en plus.';

  @override
  String get watchAdBodyAddTube =>
      'Regardez une courte pub pour obtenir 1 tube en plus.';

  @override
  String get watchAdConfirm => 'VOIR LA PUB';

  @override
  String get watchAdUnavailable =>
      'La pub n\'est pas encore prête. Réessayez dans un instant.';

  @override
  String get watchAdUndo => 'PUB : ANNULER';

  @override
  String get watchAdShuffle => 'PUB : MÉLANGER';

  @override
  String get watchAdAddTube => 'PUB : TUBE EN PLUS';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, $count restants';
  }

  @override
  String get tutorialTapTube => 'Touchez un tube pour le soulever';

  @override
  String get tutorialTapAnother => 'Touchez un autre tube pour y verser';

  @override
  String get tutorialSameColor =>
      'Seul le sable de même couleur peut être versé ensemble.';

  @override
  String get tutorialSameColorIntro =>
      'Touchez un tube pour le soulever\nSeules les couleurs identiques s\'empilent !';

  @override
  String get skipTutorial => 'Passer le tutoriel';

  @override
  String get tutorialUndoBody => 'Annulez votre dernier coup.';

  @override
  String get tutorialShuffleBody =>
      'Mélangez le sable en un nouveau puzzle toujours soluble.';

  @override
  String get tutorialAddTubeBody =>
      'Obtenez un tube vide en plus pour ce niveau.';

  @override
  String get settingsTitle => 'PARAMÈTRES';

  @override
  String get sectionAudio => 'AUDIO';

  @override
  String get sectionAppearance => 'APPARENCE';

  @override
  String get sectionGeneral => 'GÉNÉRAL';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get music => 'Musique';

  @override
  String get vibration => 'Vibration';

  @override
  String get theme => 'Thème';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeSystem => 'Système';

  @override
  String get language => 'Langue';

  @override
  String get languageTitle => 'LANGUE';

  @override
  String get howToPlay => 'Comment jouer';

  @override
  String get resume => 'REPRENDRE';

  @override
  String get restartLevelButton => 'RECOMMENCER';

  @override
  String get exitToHome => 'RETOUR À L\'ACCUEIL';

  @override
  String get done => 'OK';

  @override
  String get howToPlayTitle => 'COMMENT JOUER';

  @override
  String get htpGoalTitle => 'Triez le sable';

  @override
  String get htpGoalBody =>
      'Remplissez chaque tube d\'une seule couleur de sable pour finir le niveau.';

  @override
  String get htpPourTitle => 'Touchez pour verser';

  @override
  String get htpPourBody =>
      'Touchez un tube pour le soulever, puis touchez un autre tube pour y verser le sable du dessus.';

  @override
  String get htpMatchTitle => 'Assortissez les couleurs';

  @override
  String get htpMatchBody =>
      'Le sable ne va que dans un tube vide ou sur la même couleur, et seulement s\'il reste de la place.';

  @override
  String get htpPowerUpsTitle => 'Utilisez les bonus';

  @override
  String get htpPowerUpsBody =>
      'Bloqué ? Annulez un coup, mélangez le sable ou ajoutez un tube. Recommencer le niveau les recharge.';

  @override
  String get htpStarsTitle => 'Gagnez des étoiles';

  @override
  String get htpStarsBody =>
      'Finissez en moins de coups pour 3 étoiles. Attention au sable mystère, aux niveaux chronométrés et aux grands tubes !';

  @override
  String pageIndicator(int current, int total) {
    return 'Étape $current sur $total';
  }
}
