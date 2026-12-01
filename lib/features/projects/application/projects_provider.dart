import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import '../data/project_metadata_service.dart';
import '../domain/project_aggregate.dart';
import '../domain/project_models.dart';

/// Incremented whenever project metadata (groups, colors, icons, empty projects)
/// changes in Hive so [projectsProvider] recomputes reactively.
final projectsMetadataRevisionProvider = StateProvider<int>((ref) => 0);

final projectsProvider = Provider<AsyncValue<List<ProjectAggregate>>>((ref) {
  ref.watch(projectsMetadataRevisionProvider);
  final activitiesAsync = ref.watch(activitiesProvider);
  return activitiesAsync.whenData((activities) {
    final savedNames = ProjectGroupsService.getAllProjectNames();
    final projectInfos = <String, ProjectDetailsInfo?>{};
    for (final name in savedNames) {
      projectInfos[name] = ProjectGroupsService.getProjectInfo(name);
    }
    for (final act in activities) {
      final p = act.projectName?.trim();
      if (p != null && p.isNotEmpty && !projectInfos.containsKey(p)) {
        projectInfos[p] = ProjectGroupsService.getProjectInfo(p);
      }
    }
    return ProjectAggregate.buildAggregates(
      activities,
      savedProjectNames: savedNames,
      projectInfos: projectInfos,
    );
  });
});
