import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'project_models.dart';

class ProjectAggregate {
  final String name;
  final int colorArgb;
  final String? iconName;
  final Map<String, List<ActivityItem>> groups;

  /// Activities linked to this project without any specific group/aspect.
  final List<ActivityItem> generalTasks;

  const ProjectAggregate({
    required this.name,
    required this.colorArgb,
    this.iconName,
    required this.groups,
    this.generalTasks = const [],
  });

  int get totalTasks =>
      groups.values.fold(0, (sum, l) => sum + l.length) + generalTasks.length;

  static int _countDone(List<ActivityItem> items, String todayStr) {
    return items.where((a) {
      return a.isSingleCompletion
          ? a.historyDates.isNotEmpty
          : a.isDoneOn(todayStr);
    }).length;
  }

  int completedTasksFor(DateTime date) {
    final dateStr =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final groupedDone = groups.values.fold<int>(
      0,
      (sum, l) => sum + _countDone(l, dateStr),
    );
    return groupedDone + _countDone(generalTasks, dateStr);
  }

  int get completedTasks => completedTasksFor(DateTime.now());

  double progressFor(DateTime date) => totalTasks > 0
      ? (completedTasksFor(date) / totalTasks).clamp(0.0, 1.0)
      : 0.0;

  double get progress => progressFor(DateTime.now());

  bool isCompletedFor(DateTime date) =>
      totalTasks > 0 && completedTasksFor(date) == totalTasks;

  bool get isCompleted => isCompletedFor(DateTime.now());

  static const List<int> _defaultPaletteArgb = [
    0xFF009688, // teal
    0xFF3F51B5, // indigo
    0xFFFF5722, // deepOrange
    0xFF9C27B0, // purple
    0xFFFF8F00, // amber.shade800
    0xFF607D8B, // blueGrey
  ];

  static int? parseHexColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    final clean = hex.replaceFirst('#', '');
    if (clean.length == 6) {
      return int.tryParse('FF$clean', radix: 16);
    }
    if (clean.length == 8) {
      return int.tryParse(clean, radix: 16);
    }
    return null;
  }

  static List<ProjectAggregate> buildAggregates(
    List<ActivityItem> activities, {
    List<String> savedProjectNames = const [],
    Map<String, ProjectDetailsInfo?> projectInfos = const {},
  }) {
    final map = <String, Map<String, List<ActivityItem>>>{};
    final generalMap = <String, List<ActivityItem>>{};

    for (final act in activities) {
      final p = act.projectName?.trim();
      if (p == null || p.isEmpty) continue;
      map.putIfAbsent(p, () => {});
      generalMap.putIfAbsent(p, () => []);
      final g = act.groupName?.trim();
      if (g != null && g.isNotEmpty) {
        map[p]!.putIfAbsent(g, () => []);
        map[p]![g]!.add(act);
      } else {
        generalMap[p]!.add(act);
      }
    }

    for (final savedName in savedProjectNames) {
      map.putIfAbsent(savedName, () => {});
      generalMap.putIfAbsent(savedName, () => []);
    }

    return map.entries.map((e) {
      final pName = e.key;
      final groups = e.value;
      final generalTasks = generalMap[pName] ?? const <ActivityItem>[];
      int? colorArgb;
      String? iconName;

      final info = projectInfos[pName];
      if (info?.colorHex != null) {
        colorArgb = parseHexColor(info!.colorHex);
      }
      if (info?.iconName != null) {
        iconName = info!.iconName;
      }

      for (final acts in [...groups.values, generalTasks]) {
        for (final a in acts) {
          colorArgb ??= parseHexColor(a.colorHex);
          iconName ??= a.iconName;
        }
      }

      return ProjectAggregate(
        name: pName,
        colorArgb: colorArgb ??
            _defaultPaletteArgb[
                pName.hashCode.abs() % _defaultPaletteArgb.length],
        iconName: iconName,
        groups: groups,
        generalTasks: generalTasks,
      );
    }).toList();
  }
}
