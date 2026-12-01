import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/features/activities/data/activity_repository_impl.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/focus/data/work_session_repository_impl.dart';
import 'package:al_ribat/features/focus/domain/work_session_repository.dart';
import 'package:al_ribat/features/prayer/data/prayer_repository_impl.dart';
import 'package:al_ribat/features/prayer/domain/prayer_repository.dart';
import 'package:al_ribat/features/reflections/data/reflection_repository_impl.dart';
import 'package:al_ribat/features/reflections/domain/reflection_repository.dart';
import 'package:al_ribat/features/settings/data/settings_repository_impl.dart';
import 'package:al_ribat/features/settings/domain/settings_repository.dart';
import 'package:al_ribat/services/notification_service.dart';

final metaBoxProvider = Provider<Box<String>>((ref) {
  return Hive.box<String>('meta_box');
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  final box = Hive.box<String>('activities_box');
  return ActivityRepositoryImpl(box);
});

final workSessionRepositoryProvider = Provider<WorkSessionRepository>((ref) {
  final box = Hive.box<String>('work_sessions_box');
  return WorkSessionRepositoryImpl(box);
});

final prayerRepositoryProvider = Provider<PrayerRepository>((ref) {
  return PrayerRepositoryImpl();
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final box = ref.watch(metaBoxProvider);
  return SettingsRepositoryImpl(box);
});

final reflectionRepositoryProvider = Provider<ReflectionRepository>((ref) {
  final box = Hive.box<String>('reflections_box');
  return ReflectionRepositoryImpl(box);
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});
