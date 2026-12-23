import 'package:sand_sort_puzzle_game/features/game/data/level_repository.dart';
import 'package:sand_sort_puzzle_game/features/game/domain/models/sand.dart';
import 'package:sand_sort_puzzle_game/features/game/domain/models/tube.dart';
import 'package:sand_sort_puzzle_game/shared/ads/ads_service.dart';
import 'package:sand_sort_puzzle_game/shared/audio/audio_service.dart';
import 'package:sand_sort_puzzle_game/storage/local_storage_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Builds tubes from color lists (bottom -> top) with unique sand ids.
List<Tube> tubes(List<List<int>> colors, {int capacity = 4}) {
  var id = 0;
  return [
    for (var i = 0; i < colors.length; i++)
      Tube(
        id: i,
        capacity: capacity,
        layers: [for (final c in colors[i]) Sand(id: id++, colorId: c)],
      ),
  ];
}

Future<List<Override>> testOverrides({
  Map<String, Object> prefs = const {},
  AdsService? ads,
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final p = await SharedPreferences.getInstance();
  return [
    localStorageProvider.overrideWithValue(LocalStorageService(p)),
    audioServiceProvider.overrideWithValue(SilentAudioService()),
    backgroundRunnerProvider.overrideWithValue(const SyncRunner()),
    adsServiceProvider.overrideWithValue(ads ?? NoOpAdsService()),
  ];
}

Future<ProviderContainer> testContainer({
  Map<String, Object> prefs = const {},
}) async {
  final c = ProviderContainer(overrides: await testOverrides(prefs: prefs));
  return c;
}
