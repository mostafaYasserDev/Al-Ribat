import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/errors/error_reporter.dart';
import '../domain/work_session_item.dart';
import '../domain/work_session_repository.dart';
import 'work_session_item_model.dart';

class WorkSessionRepositoryImpl implements WorkSessionRepository {
  WorkSessionRepositoryImpl(this._box);

  final Box<String> _box;

  @override
  Future<List<WorkSessionItem>> loadAll() async {
    final list = <WorkSessionItem>[];
    for (final raw in _box.values) {
      try {
        list.add(WorkSessionItemModel.fromJson(raw));
      } catch (e, st) {
        reportError('WorkSessionRepositoryImpl.loadAll', e, st);
      }
    }
    list.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return list;
  }

  @override
  Future<void> save(WorkSessionItem session) async {
    await _box.put(
        session.id, WorkSessionItemModel.fromEntity(session).toJson());
  }

  @override
  Future<void> delete(String id) async {
    await _box.delete(id);
  }
}
