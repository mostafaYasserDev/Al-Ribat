import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import '../application/brain_dump_provider.dart';
import '../data/smart_triage_service.dart';
import '../domain/brain_dump_item.dart';

/// Zero-friction brain-dump & smart-triage sheet.
/// Lets users dump raw messy thoughts in seconds and organize them in 1 tap.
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
  bool _applying = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _analyzeText(String raw, {String? dumpId}) {
    final clean = raw.trim();
    if (clean.isEmpty) {
      appSnack(context, 'اكتب ما في ذهنك أولاً ولو بكلمة واحدة.');
      return;
    }
    final parsed = SmartTriageService.analyzeOffline(clean);
    HapticFeedback.selectionClick();
    setState(() {
      _suggestions = parsed;
      _activeDumpId = dumpId;
    });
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final inbox = ref.watch(brainDumpProvider);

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
              const SizedBox(height: 14),
              TextField(
                controller: _ctrl,
                maxLines: 4,
                minLines: 2,
                autofocus: true,
                decoration: InputDecoration(
                  hintText:
                      'مثال: اكلم أحمد على العصر، فكرة مشروع جديد، اشتري شاحن…',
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
                      icon: const Icon(Icons.inbox_rounded, size: 18),
                      label: const Text('احفظ لاحقاً'),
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
                      onPressed: () => _analyzeText(_ctrl.text),
                      icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                      label: const Text(
                        'فرز وتنظيم الآن',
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
                    onKindChanged: (nextKind) {
                      setState(() {
                        _suggestions![i] =
                            _suggestions![i].copyWith(kind: nextKind);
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
                              _analyzeText(item.rawText, dumpId: item.id),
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
    required this.onKindChanged,
    required this.onRemove,
  });

  final TriageSuggestion suggestion;
  final ValueChanged<BrainDumpKind> onKindChanged;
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
                child: Text(
                  suggestion.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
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
            children: [
              for (final k in BrainDumpKind.values)
                ChoiceChip(
                  label: Text(
                    k == BrainDumpKind.task
                        ? (suggestion.linkedPrayer != null &&
                                suggestion.kind == BrainDumpKind.task
                            ? label
                            : 'مهمة')
                        : k == BrainDumpKind.contact
                            ? 'تواصل'
                            : 'خاطرة',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  selected: suggestion.kind == k,
                  visualDensity: VisualDensity.compact,
                  onSelected: (_) => onKindChanged(k),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
