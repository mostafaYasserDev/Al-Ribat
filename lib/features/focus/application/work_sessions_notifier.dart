import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/providers/repository_providers.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/focus/domain/work_session_repository.dart';

final workSessionsProvider =
    AsyncNotifierProvider<WorkSessionsNotifier, List<WorkSessionItem>>(
  WorkSessionsNotifier.new,
);

class WorkSessionsNotifier extends AsyncNotifier<List<WorkSessionItem>> {
  WorkSessionRepository get _repo => ref.read(workSessionRepositoryProvider);

  @override
  Future<List<WorkSessionItem>> build() async {
    return ref.watch(workSessionRepositoryProvider).loadAll();
  }

  Future<void> addSession(WorkSessionItem session) async {
    await _repo.save(session);
    state = AsyncData(await _repo.loadAll());
  }

  Future<void> updateSession(WorkSessionItem session) async {
    await _repo.save(session);
    state = AsyncData(await _repo.loadAll());
  }

  Future<void> deleteSession(String id) async {
    await _repo.delete(id);
    state = AsyncData(await _repo.loadAll());
  }
}
