// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Sand Sort : Puzzle Game';

  @override
  String get homeTitle => 'SAND SORT';

  @override
  String get homeSubtitle => 'QUEBRA-CABEÇA DE TUBOS';

  @override
  String homePlay(int level) {
    return 'JOGAR · NÍVEL $level';
  }

  @override
  String homeContinue(int level) {
    return 'CONTINUAR · NÍVEL $level';
  }

  @override
  String get homeLevels => 'NÍVEIS';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$solved de $total níveis resolvidos';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get back => 'Voltar';

  @override
  String get close => 'Fechar';

  @override
  String get home => 'Início';

  @override
  String get next => 'Próximo';

  @override
  String get skip => 'Pular';

  @override
  String get gotIt => 'Entendi!';

  @override
  String get selectLevel => 'ESCOLHA O NÍVEL';

  @override
  String levelBand(String name, int from, int to) {
    return '$name · $from-$to';
  }

  @override
  String levelTile(int level) {
    return 'Nível $level';
  }

  @override
  String levelTileCompleted(int level, int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars estrelas',
      one: '1 estrela',
    );
    return 'Nível $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'Nível $level bloqueado';
  }

  @override
  String get hintMystery => 'mistério';

  @override
  String get hintSpecial => 'especial';

  @override
  String get difficultyTutorial => 'Tutorial';

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Médio';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get difficultyExpert => 'Especialista';

  @override
  String get difficultyMaster => 'Mestre';

  @override
  String get difficultyChallenge => 'Desafio';

  @override
  String get difficultyLegend => 'Lenda';

  @override
  String get difficultyMythic => 'Mítico';

  @override
  String get difficultyImmortal => 'Imortal';

  @override
  String levelLabel(int level) {
    return 'NÍVEL $level';
  }

  @override
  String movesLabel(int moves) {
    return 'JOGADAS $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'JOGADAS $moves / $target';
  }

  @override
  String get restartLevel => 'Reiniciar nível';

  @override
  String newMechanic(String text) {
    return 'NOVO: $text';
  }

  @override
  String get mechanicPour =>
      'Toque em um tubo e depois em outro para despejar a areia';

  @override
  String get mechanicSameColor => 'Só cores iguais se empilham';

  @override
  String get mechanicPowerUps => 'Desfazer, Embaralhar e Adicionar tubo';

  @override
  String get mechanicPlanAhead => 'Planeje várias jogadas à frente';

  @override
  String get mechanicOneSpareTube => 'Só um tubo livre!';

  @override
  String get mechanicBiggerBoards => 'Tabuleiros maiores';

  @override
  String get mechanicScattered =>
      'Uma cor está espalhada por quase todos os tubos';

  @override
  String get mechanicMystery =>
      'Areia misteriosa: as cores ocultas aparecem ao chegar ao topo';

  @override
  String get mechanicTallTubes => 'Nível especial: tubos mais altos';

  @override
  String get mechanicMoveTargets =>
      'Meta de jogadas: termine dentro da meta para 3 estrelas';

  @override
  String get mechanicLegend =>
      'Níveis Lenda: tabuleiros brutais, pouca margem para erros';

  @override
  String get mechanicMythic =>
      'Níveis Míticos: a paleta completa, quase sem respiro';

  @override
  String get mechanicImmortal =>
      'Níveis Imortais: cada tabuleiro levado ao limite';

  @override
  String get restartTitle => 'REINICIAR?';

  @override
  String get restartBody =>
      'Começar este nível de novo?\nSeus níveis desbloqueados são mantidos.';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get restart => 'REINICIAR';

  @override
  String get noMovesTitle => 'SEM JOGADAS';

  @override
  String get noMovesBody =>
      'Não há jogadas válidas. Use um power-up ou reinicie.';

  @override
  String get undo => 'DESFAZER';

  @override
  String get shuffle => 'EMBARALHAR';

  @override
  String get addTube => 'NOVO TUBO';

  @override
  String get timeUpTitle => 'TEMPO ESGOTADO!';

  @override
  String get timeUpBody => 'O tempo acabou. Tente de novo!';

  @override
  String get retry => 'TENTAR DE NOVO';

  @override
  String get homeButton => 'INÍCIO';

  @override
  String get specialLevelTitle => 'NÍVEL ESPECIAL';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'Os tubos altos comportam $capacity camadas de areia.\nOrganize $colors cores.';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'Os tubos altos comportam $capacity camadas de areia.\nOrganize $colors cores e cuidado com a areia misteriosa!';
  }

  @override
  String get play => 'JOGAR';

  @override
  String get levelCompleteTitle => 'NÍVEL CONCLUÍDO!';

  @override
  String levelSolvedIn(int level) {
    return 'Nível $level resolvido em';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count JOGADAS',
      one: '1 JOGADA',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return 'Meta de $target alcançada!';
  }

  @override
  String goalMoves(int target) {
    return 'Meta: $target jogadas';
  }

  @override
  String get continueButton => 'CONTINUAR';

  @override
  String get allLevelsDone => 'TODOS OS NÍVEIS CONCLUÍDOS!';

  @override
  String get replayLevel => 'Jogar nível de novo';

  @override
  String get noUndosLeft =>
      'Sem desfazer - reinicie o nível para recarregar os power-ups.';

  @override
  String get noShufflesLeft =>
      'Sem embaralhar - reinicie o nível para recarregar os power-ups.';

  @override
  String get noExtraTubesLeft =>
      'Sem tubos extras - reinicie o nível para recarregar os power-ups.';

  @override
  String get nothingToUndo => 'Nada para desfazer ainda.';

  @override
  String get watchAdTitle => 'VER ANÚNCIO?';

  @override
  String get watchAdBodyUndo =>
      'Assista a um anúncio curto para ganhar 1 desfazer extra.';

  @override
  String get watchAdBodyShuffle =>
      'Assista a um anúncio curto para ganhar 1 embaralhar extra.';

  @override
  String get watchAdBodyAddTube =>
      'Assista a um anúncio curto para ganhar 1 tubo extra.';

  @override
  String get watchAdConfirm => 'VER ANÚNCIO';

  @override
  String get watchAdUnavailable =>
      'O anúncio ainda não está pronto. Tente de novo em instantes.';

  @override
  String get watchAdUndo => 'VER ANÚNCIO: DESFAZER';

  @override
  String get watchAdShuffle => 'VER ANÚNCIO: EMBARALHAR';

  @override
  String get watchAdAddTube => 'VER ANÚNCIO: TUBO EXTRA';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, restam $count';
  }

  @override
  String get tutorialTapTube => 'Toque em um tubo para pegá-lo';

  @override
  String get tutorialTapAnother => 'Toque em outro tubo para despejar nele';

  @override
  String get tutorialSameColor =>
      'Só areia da mesma cor pode ser despejada junta.';

  @override
  String get tutorialSameColorIntro =>
      'Toque em um tubo para pegá-lo\nSó cores iguais se empilham!';

  @override
  String get skipTutorial => 'Pular tutorial';

  @override
  String get tutorialUndoBody => 'Desfaça sua última jogada.';

  @override
  String get tutorialShuffleBody =>
      'Misture a areia em um novo quebra-cabeça que ainda tem solução.';

  @override
  String get tutorialAddTubeBody =>
      'Ganhe um tubo vazio extra para este nível.';

  @override
  String get settingsTitle => 'CONFIGURAÇÕES';

  @override
  String get sectionAudio => 'ÁUDIO';

  @override
  String get sectionAppearance => 'APARÊNCIA';

  @override
  String get sectionGeneral => 'GERAL';

  @override
  String get soundEffects => 'Efeitos sonoros';

  @override
  String get music => 'Música';

  @override
  String get vibration => 'Vibração';

  @override
  String get theme => 'Tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get language => 'Idioma';

  @override
  String get languageTitle => 'IDIOMA';

  @override
  String get howToPlay => 'Como jogar';

  @override
  String get resume => 'CONTINUAR';

  @override
  String get restartLevelButton => 'REINICIAR NÍVEL';

  @override
  String get exitToHome => 'VOLTAR AO INÍCIO';

  @override
  String get done => 'PRONTO';

  @override
  String get howToPlayTitle => 'COMO JOGAR';

  @override
  String get htpGoalTitle => 'Organize a areia';

  @override
  String get htpGoalBody =>
      'Encha cada tubo com uma única cor de areia para passar de nível.';

  @override
  String get htpPourTitle => 'Toque para despejar';

  @override
  String get htpPourBody =>
      'Toque em um tubo para pegá-lo e depois toque em outro para despejar a areia de cima.';

  @override
  String get htpMatchTitle => 'Combine as cores';

  @override
  String get htpMatchBody =>
      'A areia só vai para um tubo vazio ou sobre a mesma cor - e só se houver espaço.';

  @override
  String get htpPowerUpsTitle => 'Use power-ups';

  @override
  String get htpPowerUpsBody =>
      'Travou? Desfaça uma jogada, embaralhe a areia ou adicione um tubo. Reiniciar o nível recarrega tudo.';

  @override
  String get htpStarsTitle => 'Ganhe estrelas';

  @override
  String get htpStarsBody =>
      'Termine com menos jogadas para 3 estrelas. Cuidado com a areia misteriosa, os níveis cronometrados e os tubos altos!';

  @override
  String pageIndicator(int current, int total) {
    return 'Passo $current de $total';
  }
}
