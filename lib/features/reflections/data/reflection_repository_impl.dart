import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/errors/error_reporter.dart';
import '../domain/reflection_entry.dart';
import '../domain/reflection_repository.dart';
import 'reflection_entry_model.dart';

class ReflectionRepositoryImpl implements ReflectionRepository {
  ReflectionRepositoryImpl(this._box);

  final Box<String> _box;

  @override
  Future<List<ReflectionEntry>> loadAll() async {
    final all = <ReflectionEntry>[];
    for (final raw in _box.values) {
      try {
        all.add(ReflectionEntryModel.fromJson(raw));
      } catch (e, st) {
        reportError('ReflectionRepositoryImpl.loadAll', e, st);
      }
    }
    all.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all;
  }

  @override
  Future<void> add(ReflectionEntry entry) async {
    await _box.put(entry.id, ReflectionEntryModel.fromEntity(entry).toJson());
  }

  @override
  Future<void> update(ReflectionEntry entry) async {
    await _box.put(entry.id, ReflectionEntryModel.fromEntity(entry).toJson());
  }

  @override
  Future<void> delete(String id) async {
    await _box.delete(id);
  }
}
