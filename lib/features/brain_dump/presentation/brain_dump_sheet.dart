import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';
import '../application/brain_dump_provider.dart';
import '../data/smart_triage_service.dart';
import '../domain/brain_dump_item.dart';

/// Zero-friction brain-dump & smart-triage sheet.
/// Accessible right under the thumb (Home bottom bar or long-press Center Orb).
class BrainDumpSheet extends ConsumerStatefulWidget {
  const BrainDumpSheet({super.key});

  static Future<void> open(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => const BrainDumpSheet(),
    );
  }

  @override
  ConsumerState<BrainDumpSheet> createState() => _BrainDumpSheetState();
}

class _BrainDumpSheetState extends ConsumerState<BrainDumpSheet> {
  final _ctrl = TextEditingController();
  List<TriageSuggestion>? _suggestions;
  String? _activeDumpId;
  bool _analyzingAi = false;
  bool _applying = false;

  static const _mindSweepPrompts = [
    ('👥 تواصل:', 'اكلم '),
    ('🛒 مشوار:', 'اشتري '),
    ('💡 فكرة:', 'فكرة: '),
    ('🧠 قراءة/بحث:', 'قراءة وبحث: '),
  ];

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<String> _knownProjectNames() {
    final acts =
        ref.read(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    return <String>{
      ...ProjectGroupsService.getAllProjectNames(),
      for (final a in acts)
        if ((a.projectName ?? '').trim().isNotEmpty) a.projectName!.trim(),
    }.toList();
  }

  void _insertPromptPrefix(String prefix) {
    final cur = _ctrl.text;
    final needsNewline = cur.isNotEmpty && !cur.endsWith('\n');
    final next = '$cur${needsNewline ? '\n' : ''}$prefix';
    _ctrl.text = next;
    _ctrl.selection = TextSelection.collapsed(offset: next.length);
    HapticFeedback.selectionClick();
  }

  void _analyzeOffline(String raw, {String? dumpId}) {
    final clean = raw.trim();
    if (clean.isEmpty) {
      appSnack(context, 'اكتب ما في ذهنك أولاً ولو بكلمة واحدة.');
      return;
    }
    final parsed = SmartTriageService.analyzeOffline(
      clean,
      knownProjects: _knownProjectNames(),
    );
    if (parsed.isEmpty) {
      appSnack(context, 'اكتب نصاً واضحاً للفرز بدلاً من الفواصل فقط.');
      return;
    }
    HapticFeedback.selectionClick();
    setState(() {
      _suggestions = parsed;
      _activeDumpId = dumpId;
    });
  }

  Future<void> _analyzeWithAi(String raw, {String? dumpId}) async {
    final clean = raw.trim();
    if (clean.isEmpty) {
      appSnack(context, 'اكتب ما في ذهنك أولاً.');
      return;
    }
    setState(() => _analyzingAi = true);
    try {
      final parsed = await SmartTriageService.analyzeWithAi(
        rawText: clean,
        config: ref.read(aiConfigProvider),
        groqClient: ref.read(groqClientProvider),
        localClient: ref.read(localLlmClientProvider),
        knownProjects: _knownProjectNames(),
      );
      if (!mounted) return;
      HapticFeedback.selectionClick();
      setState(() {
        _suggestions = parsed;
        _activeDumpId = dumpId;
      });
    } finally {
      if (mounted) setState(() => _analyzingAi = false);
    }
  }

  Future<void> _saveForLater() async {
    final clean = _ctrl.text.trim();
    if (clean.isEmpty) return;
    await ref.read(brainDumpProvider.notifier).addDump(clean);
    _ctrl.clear();
    HapticFeedback.lightImpact();
    if (mounted) {
      appSnack(context, 'حُفظت في صندوق تفريغ الذهن.');
    }
  }

  Future<void> _applyAll() async {
    final list = _suggestions;
    if (list == null || list.isEmpty) return;
    setState(() => _applying = true);
    try {
      await ref.read(brainDumpProvider.notifier).applySuggestions(
            list,
            removeDumpId: _activeDumpId,
          );
      _ctrl.clear();
      HapticFeedback.mediumImpact();
      if (mounted) {
        Navigator.pop(context);
        appSnack(context, 'تم فرز وتوزيع ${list.length} عناصر بنجاح ✨');
      }
    } finally {
      if (mounted) setState(() => _applying = false);
    }
  }

  Future<void> _editSuggestionTitle(int index) async {
    final item = _suggestions![index];
    final editCtrl = TextEditingController(text: item.title);
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تعديل النص'),
          content: TextField(
            controller: editCtrl,
            autofocus: true,
            maxLines: 3,
            minLines: 1,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, editCtrl.text.trim()),
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
    editCtrl.dispose();
    if (updated != null && updated.isNotEmpty && mounted) {
      setState(() {
        _suggestions![index] = item.copyWith(title: updated);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final inbox = ref.watch(brainDumpProvider);
    final aiConfigured = ref.watch(aiConfigProvider).isConfigured;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          MediaQuery.of(context).viewInsets.bottom + 18,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF5856D6).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.psychology_alt_rounded,
                      color: Color(0xFF5856D6),
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'تفريغ الذهن الفوري',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'اكتب كل ما يدور في رأسك بلا ترتيب، والرباط يفرزه لك',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final (label, prefix) in _mindSweepPrompts) ...[
                      ActionChip(
                        label: Text(
                          label,
                          style: const TextStyle(fontSize: 12),
                        ),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => _insertPromptPrefix(prefix),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _ctrl,
                maxLines: 4,
                minLines: 2,
                autofocus: true,
                decoration: InputDecoration(
                  hintText:
                      'مثال: اكلم أحمد على العصر، فكرة فيديو، اشتري شاحن بكرة…',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: colorScheme.onSurface.withValues(alpha: 0.42),
                  ),
                  filled: true,
                  fillColor: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.35),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _saveForLater,
                      icon: const Icon(Icons.inbox_rounded, size: 17),
                      label: const Text('لاحقاً'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: () => _analyzeOffline(_ctrl.text),
                      icon: const Icon(Icons.bolt_rounded, size: 18),
                      label: const Text(
                        'فرز فوري',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                  if (aiConfigured) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: FilledButton.tonalIcon(
                        onPressed: _analyzingAi
                            ? null
                            : () => _analyzeWithAi(_ctrl.text),
                        icon: _analyzingAi
                            ? const SizedBox(
                                width: 15,
                                height: 15,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.auto_awesome_rounded, size: 17),
                        label: const Text(
                          'فرز بـ AI',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              if (_suggestions != null && _suggestions!.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  'مقترح التوزيع (${_suggestions!.length}):',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                for (var i = 0; i < _suggestions!.length; i++)
                  _SuggestionCard(
                    suggestion: _suggestions![i],
                    onEditTitle: () => _editSuggestionTitle(i),
                    onKindChanged: (nextKind) {
                      setState(() {
                        _suggestions![i] =
                            _suggestions![i].copyWith(kind: nextKind);
                      });
                    },
                    onToggleTomorrow: () {
                      setState(() {
                        _suggestions![i] = _suggestions![i].copyWith(
                          isTomorrow: !_suggestions![i].isTomorrow,
                        );
                      });
                    },
                    onRemove: () {
                      setState(() => _suggestions!.removeAt(i));
                    },
                  ),
                const SizedBox(height: 10),
                FilledButton(
                  onPressed: _applying ? null : _applyAll,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F3D2E),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    _applying
                        ? 'جاري التوزيع…'
                        : 'اعتماد وتوزيع (${_suggestions!.length})',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
              if (inbox.isNotEmpty) ...[
                const SizedBox(height: 18),
                Text(
                  'في صندوق الانتظار (${inbox.length})',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                for (final item in inbox)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.rawText,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13.5),
                          ),
                        ),
                        TextButton(
                          onPressed: () =>
                              _analyzeOffline(item.rawText, dumpId: item.id),
                          child: const Text('فرز'),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded, size: 18),
                          onPressed: () => ref
                              .read(brainDumpProvider.notifier)
                              .removeDump(item.id),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({
    required this.suggestion,
    required this.onEditTitle,
    required this.onKindChanged,
    required this.onToggleTomorrow,
    required this.onRemove,
  });

  final TriageSuggestion suggestion;
  final VoidCallback onEditTitle;
  final ValueChanged<BrainDumpKind> onKindChanged;
  final VoidCallback onToggleTomorrow;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final (label, color, icon) = switch (suggestion.kind) {
      BrainDumpKind.task => (
          suggestion.linkedPrayer != null
              ? 'مهمة · ${suggestion.linkedPrayer!.arabicName}'
              : 'مهمة',
          const Color(0xFF007AFF),
          Icons.check_circle_outline_rounded,
        ),
      BrainDumpKind.contact => (
          suggestion.linkedPrayer != null
              ? 'تواصل · ${suggestion.linkedPrayer!.arabicName}'
              : 'تواصل',
          const Color(0xFFFF9500),
          Icons.phone_in_talk_rounded,
        ),
      BrainDumpKind.thought => (
          'خاطرة / فكرة',
          const Color(0xFF5856D6),
          Icons.lightbulb_outline_rounded,
        ),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2), width: 0.7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: color),
              const SizedBox(width: 7),
              Expanded(
                child: InkWell(
                  onTap: onEditTitle,
                  child: Text(
                    suggestion.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                onPressed: onEditTitle,
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                icon: Icon(
                  Icons.close_rounded,
                  size: 17,
                  color: colorScheme.onSurface.withValues(alpha: 0.45),
                ),
                onPressed: onRemove,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final k in BrainDumpKind.values)
                ChoiceChip(
                  label: Text(
                    k == BrainDumpKind.task
                        ? (suggestion.kind == BrainDumpKind.task
                            ? label
                            : 'مهمة')
                        : k == BrainDumpKind.contact
                            ? (suggestion.kind == BrainDumpKind.contact
                                ? label
                                : 'تواصل')
                            : 'خاطرة',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  selected: suggestion.kind == k,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => onKindChanged(k),
                ),
              if (suggestion.kind != BrainDumpKind.thought)
                FilterChip(
                  label: Text(
                    suggestion.isTomorrow ? 'غداً' : 'اليوم',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  selected: suggestion.isTomorrow,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => onToggleTomorrow(),
                ),
              if (suggestion.projectName != null)
                Chip(
                  label: Text(
                    '📁 ${suggestion.projectName}',
                    style: const TextStyle(fontSize: 11),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
