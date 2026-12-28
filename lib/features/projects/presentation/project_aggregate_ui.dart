import 'package:flutter/material.dart';

import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import '../application/project_metadata_facade.dart';
import '../domain/project_aggregate.dart';
import '../domain/project_models.dart';

extension ProjectAggregateUiX on ProjectAggregate {
  Color get color => Color(colorArgb);

  IconData get icon => iconName == null
      ? Icons.folder_special_rounded
      : AppIcons.getIconData(iconName);
}

List<ProjectAggregate> buildProjectAggregates(List<ActivityItem> activities) {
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
}
