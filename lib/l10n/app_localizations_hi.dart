// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'सैंड सॉर्ट पज़ल';

  @override
  String get homeTitle => 'सैंड सॉर्ट';

  @override
  String get homeSubtitle => 'टेस्ट ट्यूब पज़ल';

  @override
  String homePlay(int level) {
    return 'खेलें · लेवल $level';
  }

  @override
  String homeContinue(int level) {
    return 'जारी रखें · लेवल $level';
  }

  @override
  String get homeLevels => 'लेवल';

  @override
  String homeLevelsSolved(int solved, int total) {
    return '$total में से $solved लेवल पूरे';
  }

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get back => 'वापस';

  @override
  String get close => 'बंद करें';

  @override
  String get home => 'होम';

  @override
  String get next => 'आगे';

  @override
  String get skip => 'छोड़ें';

  @override
  String get gotIt => 'समझ गया!';

  @override
  String get selectLevel => 'लेवल चुनें';

  @override
  String levelBand(String name, int from, int to) {
    return '$name · $from-$to';
  }

  @override
  String levelTile(int level) {
    return 'लेवल $level';
  }

  @override
  String levelTileCompleted(int level, int stars) {
    String _temp0 = intl.Intl.pluralLogic(
      stars,
      locale: localeName,
      other: '$stars स्टार',
      one: '1 स्टार',
    );
    return 'लेवल $level, $_temp0';
  }

  @override
  String levelTileLocked(int level) {
    return 'लेवल $level लॉक है';
  }

  @override
  String get hintMystery => 'रहस्य';

  @override
  String get hintSpecial => 'खास';

  @override
  String get difficultyTutorial => 'ट्यूटोरियल';

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyMedium => 'मध्यम';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String get difficultyExpert => 'विशेषज्ञ';

  @override
  String get difficultyMaster => 'मास्टर';

  @override
  String get difficultyChallenge => 'चुनौती';

  @override
  String get difficultyLegend => 'लीजेंड';

  @override
  String get difficultyMythic => 'मिथिक';

  @override
  String get difficultyImmortal => 'अमर';

  @override
  String levelLabel(int level) {
    return 'लेवल $level';
  }

  @override
  String movesLabel(int moves) {
    return 'चालें $moves';
  }

  @override
  String movesWithTarget(int moves, int target) {
    return 'चालें $moves / $target';
  }

  @override
  String get restartLevel => 'लेवल फिर से शुरू करें';

  @override
  String newMechanic(String text) {
    return 'नया: $text';
  }

  @override
  String get mechanicPour =>
      'एक ट्यूब पर टैप करें, फिर रेत डालने के लिए दूसरी पर टैप करें';

  @override
  String get mechanicSameColor => 'सिर्फ़ एक जैसे रंग ही ऊपर रखे जा सकते हैं';

  @override
  String get mechanicPowerUps => 'पूर्ववत करें, मिलाएँ और ट्यूब जोड़ें';

  @override
  String get mechanicPlanAhead => 'कई चालें पहले से सोचें';

  @override
  String get mechanicOneSpareTube => 'सिर्फ़ एक खाली ट्यूब!';

  @override
  String get mechanicBiggerBoards => 'बड़े बोर्ड';

  @override
  String get mechanicScattered => 'एक रंग लगभग हर ट्यूब में बिखरा है';

  @override
  String get mechanicMystery => 'रहस्यमयी रेत: छिपे रंग ऊपर आने पर दिखते हैं';

  @override
  String get mechanicTallTubes => 'खास लेवल: लंबी ट्यूबें';

  @override
  String get mechanicMoveTargets =>
      'चाल लक्ष्य: 3 स्टार के लिए लक्ष्य के अंदर पूरा करें';

  @override
  String get mechanicLegend => 'लीजेंड लेवल: कड़े बोर्ड, गलती की गुंजाइश कम';

  @override
  String get mechanicMythic => 'मिथिक लेवल: सारे रंग, साँस लेने की भी जगह नहीं';

  @override
  String get mechanicImmortal => 'अमर लेवल: हर बोर्ड अपनी सीमा पर';

  @override
  String get restartTitle => 'फिर से शुरू करें?';

  @override
  String get restartBody =>
      'यह लेवल फिर से शुरू करें?\nआपके अनलॉक किए गए लेवल सुरक्षित रहेंगे।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get restart => 'फिर से शुरू';

  @override
  String get noMovesTitle => 'कोई चाल नहीं बची';

  @override
  String get noMovesBody =>
      'कोई सही चाल नहीं बची। पावर-अप आज़माएँ या फिर से शुरू करें।';

  @override
  String get undo => 'पूर्ववत';

  @override
  String get shuffle => 'मिलाएँ';

  @override
  String get addTube => 'ट्यूब जोड़ें';

  @override
  String get timeUpTitle => 'समय खत्म!';

  @override
  String get timeUpBody => 'घड़ी रुक गई। एक बार और कोशिश करें!';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get homeButton => 'होम';

  @override
  String get specialLevelTitle => 'खास लेवल';

  @override
  String specialLevelBody(int capacity, int colors) {
    return 'लंबी ट्यूबों में $capacity परतें रेत आती है।\n$colors रंग छाँटें।';
  }

  @override
  String specialLevelBodyMystery(int capacity, int colors) {
    return 'लंबी ट्यूबों में $capacity परतें रेत आती है।\n$colors रंग छाँटें - और रहस्यमयी रेत से सावधान!';
  }

  @override
  String get play => 'खेलें';

  @override
  String get levelCompleteTitle => 'लेवल पूरा!';

  @override
  String levelSolvedIn(int level) {
    return 'लेवल $level पूरा हुआ';
  }

  @override
  String movesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालों में',
      one: '1 चाल में',
    );
    return '$_temp0';
  }

  @override
  String goalReached(int target) {
    return '$target का लक्ष्य पूरा!';
  }

  @override
  String goalMoves(int target) {
    return 'लक्ष्य: $target चालें';
  }

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get allLevelsDone => 'सभी लेवल पूरे!';

  @override
  String get replayLevel => 'लेवल दोबारा खेलें';

  @override
  String get noUndosLeft =>
      'पूर्ववत खत्म - पावर-अप भरने के लिए लेवल फिर से शुरू करें।';

  @override
  String get noShufflesLeft =>
      'मिलाना खत्म - पावर-अप भरने के लिए लेवल फिर से शुरू करें।';

  @override
  String get noExtraTubesLeft =>
      'अतिरिक्त ट्यूबें खत्म - पावर-अप भरने के लिए लेवल फिर से शुरू करें।';

  @override
  String get nothingToUndo => 'अभी पूर्ववत करने को कुछ नहीं है।';

  @override
  String get watchAdTitle => 'विज्ञापन देखें?';

  @override
  String get watchAdBodyUndo =>
      '1 अतिरिक्त पूर्ववत पाने के लिए छोटा विज्ञापन देखें।';

  @override
  String get watchAdBodyShuffle =>
      '1 अतिरिक्त मिलाना पाने के लिए छोटा विज्ञापन देखें।';

  @override
  String get watchAdBodyAddTube =>
      '1 अतिरिक्त ट्यूब पाने के लिए छोटा विज्ञापन देखें।';

  @override
  String get watchAdConfirm => 'विज्ञापन देखें';

  @override
  String get watchAdUnavailable =>
      'विज्ञापन अभी तैयार नहीं है। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get watchAdUndo => 'विज्ञापन: पूर्ववत';

  @override
  String get watchAdShuffle => 'विज्ञापन: मिलाएँ';

  @override
  String get watchAdAddTube => 'विज्ञापन: अतिरिक्त ट्यूब';

  @override
  String powerUpSemantics(String name, int count) {
    return '$name, $count बचे';
  }

  @override
  String get tutorialTapTube => 'ट्यूब उठाने के लिए उस पर टैप करें';

  @override
  String get tutorialTapAnother => 'रेत डालने के लिए दूसरी ट्यूब पर टैप करें';

  @override
  String get tutorialSameColor =>
      'सिर्फ़ एक ही रंग की रेत एक साथ डाली जा सकती है।';

  @override
  String get tutorialSameColorIntro =>
      'ट्यूब उठाने के लिए उस पर टैप करें\nसिर्फ़ एक जैसे रंग ही ऊपर रखे जा सकते हैं!';

  @override
  String get skipTutorial => 'ट्यूटोरियल छोड़ें';

  @override
  String get tutorialUndoBody => 'अपनी पिछली चाल वापस लें।';

  @override
  String get tutorialShuffleBody =>
      'रेत को मिलाकर एक नई, हल होने लायक पहेली बनाएँ।';

  @override
  String get tutorialAddTubeBody =>
      'इस लेवल के लिए एक अतिरिक्त खाली ट्यूब पाएँ।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get sectionAudio => 'ऑडियो';

  @override
  String get sectionAppearance => 'रूप';

  @override
  String get sectionGeneral => 'सामान्य';

  @override
  String get soundEffects => 'साउंड इफ़ेक्ट';

  @override
  String get music => 'संगीत';

  @override
  String get vibration => 'वाइब्रेशन';

  @override
  String get theme => 'थीम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get language => 'भाषा';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get howToPlay => 'कैसे खेलें';

  @override
  String get resume => 'जारी रखें';

  @override
  String get restartLevelButton => 'लेवल फिर से शुरू करें';

  @override
  String get exitToHome => 'होम पर जाएँ';

  @override
  String get done => 'हो गया';

  @override
  String get howToPlayTitle => 'कैसे खेलें';

  @override
  String get htpGoalTitle => 'रेत छाँटें';

  @override
  String get htpGoalBody =>
      'लेवल पूरा करने के लिए हर ट्यूब में सिर्फ़ एक रंग की रेत भरें।';

  @override
  String get htpPourTitle => 'टैप करके डालें';

  @override
  String get htpPourBody =>
      'एक ट्यूब उठाने के लिए उस पर टैप करें, फिर ऊपर की रेत डालने के लिए दूसरी ट्यूब पर टैप करें।';

  @override
  String get htpMatchTitle => 'रंग मिलाएँ';

  @override
  String get htpMatchBody =>
      'रेत सिर्फ़ खाली ट्यूब में या उसी रंग के ऊपर जा सकती है - और तभी जब जगह हो।';

  @override
  String get htpPowerUpsTitle => 'पावर-अप इस्तेमाल करें';

  @override
  String get htpPowerUpsBody =>
      'अटक गए? चाल पूर्ववत करें, रेत मिलाएँ या एक अतिरिक्त ट्यूब जोड़ें। लेवल फिर से शुरू करने पर ये फिर से भर जाते हैं।';

  @override
  String get htpStarsTitle => 'स्टार कमाएँ';

  @override
  String get htpStarsBody =>
      '3 स्टार के लिए कम चालों में पूरा करें। रहस्यमयी रेत, समय वाले लेवल और लंबी ट्यूबों से सावधान!';

  @override
  String pageIndicator(int current, int total) {
    return 'चरण $current / $total';
  }
}
