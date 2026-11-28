import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/features/stats/application/stats_calculation.dart';
import 'package:al_ribat/features/stats/domain/stats_snapshot.dart';

final statsProvider = Provider<StatsSnapshot>((ref) {
  return buildStatsSnapshot(ref);
});
