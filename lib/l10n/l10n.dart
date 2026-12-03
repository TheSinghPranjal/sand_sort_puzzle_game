import 'package:flutter/widgets.dart';

import '../features/game/domain/models/level_config.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  /// Shorthand for `AppLocalizations.of(context)`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension DifficultyL10n on Difficulty {
  String localized(AppLocalizations l) => switch (this) {
    Difficulty.tutorial => l.difficultyTutorial,
    Difficulty.easy => l.difficultyEasy,
    Difficulty.medium => l.difficultyMedium,
    Difficulty.hard => l.difficultyHard,
    Difficulty.expert => l.difficultyExpert,
    Difficulty.master => l.difficultyMaster,
    Difficulty.legend => l.difficultyLegend,
    Difficulty.mythic => l.difficultyMythic,
    Difficulty.immortal => l.difficultyImmortal,
  };
}

extension MechanicL10n on Mechanic {
  String localized(AppLocalizations l) => switch (this) {
    Mechanic.pour => l.mechanicPour,
    Mechanic.sameColor => l.mechanicSameColor,
    Mechanic.powerUps => l.mechanicPowerUps,
    Mechanic.planAhead => l.mechanicPlanAhead,
    Mechanic.oneSpareTube => l.mechanicOneSpareTube,
    Mechanic.biggerBoards => l.mechanicBiggerBoards,
    Mechanic.scatteredColor => l.mechanicScattered,
    Mechanic.mystery => l.mechanicMystery,
    Mechanic.tallTubes => l.mechanicTallTubes,
    Mechanic.moveTargets => l.mechanicMoveTargets,
    Mechanic.legend => l.mechanicLegend,
    Mechanic.mythic => l.mechanicMythic,
    Mechanic.immortal => l.mechanicImmortal,
  };
}
