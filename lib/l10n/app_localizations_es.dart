// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Sand Sort : Puzzle Game';

  @override
  String get homeTitle => 'SAND SORT';

  @override
  String get homeSubtitle => 'PUZLE DE TUBOS';

  @override
  String homePlay(int level) {
    return 'JUGAR · NIVEL $level';
  }

  @override
  String homeContinue(int level) {
    return 'CONTINUAR · NIVEL $level';
  }

  @override
  String get homeLevels => 'NIVELES';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$solved de $total niveles resueltos';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get back => 'Atrás';

  @override
  String get close => 'Cerrar';

  @override
  String get home => 'Inicio';

  @override
  String get next => 'Siguiente';

  @override
  String get skip => 'Omitir';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get selectLevel => 'ELIGE NIVEL';

  @override
  String levelBand(String name, int from, int to) {
    return '$name · $from-$to';
  }

  @override
  String levelTile(int level) {
    return 'Nivel $level';
  }

  @override
  String levelTileCompleted(int level, int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars estrellas',
      one: '1 estrella',
    );
    return 'Nivel $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'Nivel $level bloqueado';
  }

  @override
  String get hintMystery => 'misterio';

  @override
  String get hintSpecial => 'especial';

  @override
  String get difficultyTutorial => 'Tutorial';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Medio';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get difficultyExpert => 'Experto';

  @override
  String get difficultyMaster => 'Maestro';

  @override
  String get difficultyChallenge => 'Desafío';

  @override
  String get difficultyLegend => 'Leyenda';

  @override
  String get difficultyMythic => 'Mítico';

  @override
  String get difficultyImmortal => 'Inmortal';

  @override
  String levelLabel(int level) {
    return 'NIVEL $level';
  }

  @override
  String movesLabel(int moves) {
    return 'JUGADAS $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'JUGADAS $moves / $target';
  }

  @override
  String get restartLevel => 'Reiniciar nivel';

  @override
  String newMechanic(String text) {
    return 'NUEVO: $text';
  }

  @override
  String get mechanicPour => 'Toca un tubo y luego otro para verter su arena';

  @override
  String get mechanicSameColor => 'Solo se apilan colores iguales';

  @override
  String get mechanicPowerUps => 'Deshacer, Mezclar y Añadir tubo';

  @override
  String get mechanicPlanAhead => 'Planea varios movimientos por adelantado';

  @override
  String get mechanicOneSpareTube => '¡Solo un tubo libre!';

  @override
  String get mechanicBiggerBoards => 'Tableros más grandes';

  @override
  String get mechanicScattered =>
      'Un color está repartido por casi todos los tubos';

  @override
  String get mechanicMystery =>
      'Arena misteriosa: los colores ocultos se revelan al llegar arriba';

  @override
  String get mechanicTallTubes => 'Nivel especial: tubos más altos';

  @override
  String get mechanicMoveTargets =>
      'Objetivo de movimientos: termina dentro del objetivo para 3 estrellas';

  @override
  String get mechanicLegend =>
      'Niveles Leyenda: tableros brutales, poco margen de error';

  @override
  String get mechanicMythic =>
      'Niveles Míticos: toda la paleta, casi sin respiro';

  @override
  String get mechanicImmortal => 'Niveles Inmortales: cada tablero al límite';

  @override
  String get restartTitle => '¿REINICIAR?';

  @override
  String get restartBody =>
      '¿Empezar este nivel de nuevo?\nTus niveles desbloqueados se conservan.';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get restart => 'REINICIAR';

  @override
  String get noMovesTitle => 'SIN MOVIMIENTOS';

  @override
  String get noMovesBody =>
      'No quedan movimientos válidos. Usa un potenciador o reinicia.';

  @override
  String get undo => 'DESHACER';

  @override
  String get shuffle => 'MEZCLAR';

  @override
  String get addTube => 'AÑADIR TUBO';

  @override
  String get timeUpTitle => '¡SE ACABÓ EL TIEMPO!';

  @override
  String get timeUpBody => 'Se acabó el reloj. ¡Inténtalo otra vez!';

  @override
  String get retry => 'REINTENTAR';

  @override
  String get homeButton => 'INICIO';

  @override
  String get specialLevelTitle => 'NIVEL ESPECIAL';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'En los tubos altos caben $capacity capas de arena.\nOrdena $colors colores.';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'En los tubos altos caben $capacity capas de arena.\nOrdena $colors colores, ¡y cuidado con la arena misteriosa!';
  }

  @override
  String get play => 'JUGAR';

  @override
  String get levelCompleteTitle => '¡NIVEL COMPLETADO!';

  @override
  String levelSolvedIn(int level) {
    return 'Nivel $level resuelto en';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count JUGADAS',
      one: '1 JUGADA',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return '¡Objetivo de $target cumplido!';
  }

  @override
  String goalMoves(int target) {
    return 'Objetivo: $target jugadas';
  }

  @override
  String get continueButton => 'CONTINUAR';

  @override
  String get allLevelsDone => '¡TODOS LOS NIVELES!';

  @override
  String get replayLevel => 'Repetir nivel';

  @override
  String get noUndosLeft =>
      'No quedan deshacer: reinicia el nivel para recargar los potenciadores.';

  @override
  String get noShufflesLeft =>
      'No quedan mezclas: reinicia el nivel para recargar los potenciadores.';

  @override
  String get noExtraTubesLeft =>
      'No quedan tubos extra: reinicia el nivel para recargar los potenciadores.';

  @override
  String get nothingToUndo => 'Aún no hay nada que deshacer.';

  @override
  String get watchAdTitle => '¿VER ANUNCIO?';

  @override
  String get watchAdBodyUndo =>
      'Mira un anuncio corto para obtener 1 deshacer extra.';

  @override
  String get watchAdBodyShuffle =>
      'Mira un anuncio corto para obtener 1 mezcla extra.';

  @override
  String get watchAdBodyAddTube =>
      'Mira un anuncio corto para obtener 1 tubo extra.';

  @override
  String get watchAdConfirm => 'VER ANUNCIO';

  @override
  String get watchAdUnavailable =>
      'El anuncio aún no está listo. Inténtalo de nuevo en un momento.';

  @override
  String get watchAdUndo => 'VER ANUNCIO: DESHACER';

  @override
  String get watchAdShuffle => 'VER ANUNCIO: MEZCLAR';

  @override
  String get watchAdAddTube => 'VER ANUNCIO: TUBO EXTRA';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, quedan $count';
  }

  @override
  String get tutorialTapTube => 'Toca un tubo para levantarlo';

  @override
  String get tutorialTapAnother => 'Toca otro tubo para verter en él';

  @override
  String get tutorialSameColor => 'Solo se puede verter arena del mismo color.';

  @override
  String get tutorialSameColorIntro =>
      'Toca un tubo para levantarlo\n¡Solo se apilan colores iguales!';

  @override
  String get skipTutorial => 'Omitir tutorial';

  @override
  String get tutorialUndoBody => 'Deshaz tu último movimiento.';

  @override
  String get tutorialShuffleBody =>
      'Mezcla la arena en un puzle nuevo que se puede resolver.';

  @override
  String get tutorialAddTubeBody =>
      'Consigue un tubo vacío extra para este nivel.';

  @override
  String get settingsTitle => 'AJUSTES';

  @override
  String get sectionAudio => 'AUDIO';

  @override
  String get sectionAppearance => 'APARIENCIA';

  @override
  String get sectionGeneral => 'GENERAL';

  @override
  String get soundEffects => 'Efectos de sonido';

  @override
  String get music => 'Música';

  @override
  String get vibration => 'Vibración';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get language => 'Idioma';

  @override
  String get languageTitle => 'IDIOMA';

  @override
  String get howToPlay => 'Cómo jugar';

  @override
  String get resume => 'CONTINUAR';

  @override
  String get restartLevelButton => 'REINICIAR NIVEL';

  @override
  String get exitToHome => 'SALIR AL INICIO';

  @override
  String get done => 'LISTO';

  @override
  String get howToPlayTitle => 'CÓMO JUGAR';

  @override
  String get htpGoalTitle => 'Ordena la arena';

  @override
  String get htpGoalBody =>
      'Llena cada tubo con un solo color de arena para superar el nivel.';

  @override
  String get htpPourTitle => 'Toca para verter';

  @override
  String get htpPourBody =>
      'Toca un tubo para levantarlo y luego toca otro para verter la arena de arriba.';

  @override
  String get htpMatchTitle => 'Combina colores';

  @override
  String get htpMatchBody =>
      'La arena solo puede ir a un tubo vacío o sobre el mismo color, y solo si hay espacio.';

  @override
  String get htpPowerUpsTitle => 'Usa potenciadores';

  @override
  String get htpPowerUpsBody =>
      '¿Atascado? Deshaz un movimiento, mezcla la arena o añade un tubo extra. Reiniciar el nivel los recarga.';

  @override
  String get htpStarsTitle => 'Gana estrellas';

  @override
  String get htpStarsBody =>
      'Termina con menos movimientos para conseguir 3 estrellas. ¡Cuidado con la arena misteriosa, los niveles con tiempo y los tubos altos!';

  @override
  String pageIndicator(int current, int total) {
    return 'Paso $current de $total';
  }
}
