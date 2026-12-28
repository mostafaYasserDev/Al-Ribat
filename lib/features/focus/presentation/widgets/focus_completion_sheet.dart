import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_moods.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../application/active_focus_notifier.dart';
import '../../domain/focus_time_formatter.dart';
import '../../domain/work_session_item.dart';
import 'focus_linked_task_card.dart';

class FocusCompletionSheet extends ConsumerStatefulWidget {
  const FocusCompletionSheet({super.key, required this.session});

  final WorkSessionItem session;

  static void show(BuildContext context, WorkSessionItem session) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      builder: (_) => FocusCompletionSheet(session: session),
    );
  }

  @override
  ConsumerState<FocusCompletionSheet> createState() =>
      _FocusCompletionSheetState();
}

class _FocusCompletionSheetState extends ConsumerState<FocusCompletionSheet> {
  static const _celebrationColor = Color(0xFF1F7A52);
  static const _celebrationLight = Color(0xFF2EA570);

  late final ConfettiController _confettiController;
  final _reflectionController = TextEditingController();
  bool _confettiTriggered = false;
  bool _showReflection = false;
  String? _selectedMood;
  ActivityItem? _postLinkedActivity;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(milliseconds: 1800));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_confettiTriggered) {
      _confettiTriggered = true;
      if (!MediaQuery.disableAnimationsOf(context)) {
        _confettiController.play();
      }
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _reflectionController.dispose();
    super.dispose();
  }

  Future<void> _saveReflection() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _saving = true);
    try {
      if (_postLinkedActivity != null &&
          widget.session.linkedActivityTitle == null) {
        await ref
            .read(activeFocusProvider.notifier)
            .linkActivityToCompletedSession(
              widget.session,
              _postLinkedActivity!,
            );
      }

      final text = _reflectionController.text.trim();
      if (text.isNotEmpty || _selectedMood != null) {
        final phase = ref.read(dayStateProvider).currentPrayerPhase;
        final prayerName = switch (phase) {
          PrayerPhase.fajr => l10n.prayerFajr,
          PrayerPhase.dhuhr => l10n.prayerDhuhr,
          PrayerPhase.asr => l10n.prayerAsr,
          PrayerPhase.maghrib => l10n.prayerMaghrib,
          PrayerPhase.isha => l10n.prayerIsha,
        };
        await ref.read(reflectionsProvider.notifier).add(
              text.isEmpty ? l10n.focusCompleteAutoNote : text,
              mood: _selectedMood,
              prayerPhaseName: prayerName,
              linkedContextTitle:
                  l10n.focusCompleteContextPrefix(widget.session.name),
            );
      }
      if (mounted) {
        Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final s = widget.session;
    final actualSec = s.endedAt.difference(s.startedAt).inSeconds;
    final durationLabel = FocusTimeFormatter.formatSecondsReadable(actualSec);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final accent = isDark ? _celebrationLight : _celebrationColor;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          if (!disableAnimations)
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 16,
              emissionFrequency: 0.04,
              gravity: 0.25,
              maxBlastForce: 14,
              minBlastForce: 6,
              colors: const [
                Color(0xFF2EA570),
                Color(0xFF1F7A52),
                Color(0xFF26A69A),
                Color(0xFFE6B655),
              ],
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 8,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    Center(
                      child: _CelebrationBadge(
                        color: accent,
                        disableAnimations: disableAnimations,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      s.completed
                          ? l10n.focusCompleteTitleTarget
                          : l10n.focusCompleteTitleSaved,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _SummaryCapsule(
                          icon: Icons.timer_outlined,
                          label: durationLabel,
                          color: accent,
                          highlighted: true,
                        ),
                        if (s.linkedActivityTitle != null)
                          _SummaryCapsule(
                            icon: Icons.task_alt_rounded,
                            label: s.linkedActivityTitle!,
                            color: accent,
                            highlighted: false,
                          )
                        else
                          _SummaryCapsule(
                            icon: Icons.center_focus_strong_rounded,
                            label: s.name,
                            color: colorScheme.onSurfaceVariant,
                            highlighted: false,
                          ),
                      ],
                    ),
                    if (s.linkedActivityTitle == null) ...[
                      const SizedBox(height: 16),
                      FocusLinkedTaskCard(
                        selectedActivity: _postLinkedActivity,
                        buttonLabel: l10n.focusCompleteLinkButton,
                        onSelectActivity: (act) =>
                            setState(() => _postLinkedActivity = act),
                        onClearActivity: () =>
                            setState(() => _postLinkedActivity = null),
                      ),
                      if (_postLinkedActivity != null &&
                          _postLinkedActivity!.isMeasurable &&
                          !ActiveFocusNotifier.isTimeMeasuredActivity(
                              _postLinkedActivity!)) ...[
                        const SizedBox(height: 6),
                        Text(
                          l10n.focusCompleteMeasurableNote(
                            _postLinkedActivity!.goalUnit ?? '',
                          ),
                          style: TextStyle(
                            fontSize: 11.5,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                    const SizedBox(height: 20),
                    _SecondaryReflectionSection(
                      expanded: _showReflection,
                      selectedMood: _selectedMood,
                      controller: _reflectionController,
                      accentColor: accent,
                      onToggleExpanded: () {
                        HapticFeedback.selectionClick();
                        setState(() => _showReflection = !_showReflection);
                      },
                      onSelectMood: (label) => setState(
                        () => _selectedMood =
                            _selectedMood == label ? null : label,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _saving
                        ? Container(
                            height: 50,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(
                                AppDesignTokens.radiusControl,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.4,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                          )
                        : SoftActionButton(
                            label: l10n.focusEndSave,
                            icon: Icons.check_rounded,
                            color: accent,
                            filled: true,
                            height: 50,
                            onTap: _saveReflection,
                          ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CelebrationBadge extends StatefulWidget {
  const _CelebrationBadge({
    required this.color,
    required this.disableAnimations,
  });

  final Color color;
  final bool disableAnimations;

  @override
  State<_CelebrationBadge> createState() => _CelebrationBadgeState();
}

class _CelebrationBadgeState extends State<_CelebrationBadge>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulseController;

  @override
  void initState() {
    super.initState();
    if (!widget.disableAnimations) {
      _pulseController = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2200),
      )..repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color;
    final core = Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(color, Colors.white, 0.14)!,
            color,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(
        Icons.check_rounded,
        color: Colors.white,
        size: 38,
      ),
    );

    if (widget.disableAnimations || _pulseController == null) {
      return SizedBox(
        width: 108,
        height: 108,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 102,
              height: 102,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.08),
              ),
            ),
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.14),
              ),
            ),
            core,
          ],
        ),
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.55, end: 1.0),
      duration: AppDesignTokens.entrance,
      curve: AppDesignTokens.springOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: AnimatedBuilder(
        animation: _pulseController!,
        builder: (context, child) {
          final t = Curves.easeInOut.transform(_pulseController!.value);
          return SizedBox(
            width: 112,
            height: 112,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 96 + (t * 14),
                  height: 96 + (t * 14),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: 0.06 + (0.04 * (1 - t))),
                  ),
                ),
                Container(
                  width: 80 + (t * 6),
                  height: 80 + (t * 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: 0.12 + (0.05 * (1 - t))),
                  ),
                ),
                child!,
              ],
            ),
          );
        },
        child: core,
      ),
    );
  }
}

class _SummaryCapsule extends StatelessWidget {
  const _SummaryCapsule({
    required this.icon,
    required this.label,
    required this.color,
    required this.highlighted,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = highlighted
        ? color.withValues(alpha: isDark ? 0.22 : 0.11)
        : Theme.of(context)
            .colorScheme
            .surfaceContainerHighest
            .withValues(alpha: isDark ? 0.35 : 0.6);

    return Container(
      constraints: const BoxConstraints(maxWidth: 260),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppDesignTokens.radiusBadge),
        border: Border.all(
          color: highlighted
              ? color.withValues(alpha: 0.22)
              : AppDesignTokens.hairlineColor(context),
          width: AppDesignTokens.hairline,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: highlighted ? FontWeight.w700 : FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SecondaryReflectionSection extends StatelessWidget {
  const _SecondaryReflectionSection({
    required this.expanded,
    required this.selectedMood,
    required this.controller,
    required this.accentColor,
    required this.onToggleExpanded,
    required this.onSelectMood,
  });

  final bool expanded;
  final String? selectedMood;
  final TextEditingController controller;
  final Color accentColor;
  final VoidCallback onToggleExpanded;
  final ValueChanged<String> onSelectMood;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final moodOpt = AppMoods.find(selectedMood);

    return InsetGroupedCard(
      elevationShadow: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onToggleExpanded,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    SquircleIconBadge(
                      icon: moodOpt?.icon ?? Icons.edit_note_rounded,
                      color: moodOpt?.color ?? colorScheme.onSurfaceVariant,
                      size: 32,
                      iconSize: 17,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.focusCompleteAddReflection,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (moodOpt != null && !expanded) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: moodOpt.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          AppMoods.localizedLabel(context, moodOpt.label),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: moodOpt.color,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(width: 6),
                    AnimatedRotation(
                      turns: expanded ? 0.5 : 0.0,
                      duration: AppDesignTokens.fast,
                      curve: AppDesignTokens.easeOut,
                      child: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: AppDesignTokens.normal,
            curve: AppDesignTokens.easeOut,
            alignment: Alignment.topCenter,
            child: expanded
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        EdgeFadeHorizontalList(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          children: AppMoods.options.take(5).map((m) {
                            return Padding(
                              padding: const EdgeInsetsDirectional.only(end: 6),
                              child: SelectablePill(
                                label: AppMoods.localizedLabel(
                                  context,
                                  m.label,
                                ),
                                icon: m.icon,
                                selectedIcon: m.icon,
                                color: m.color,
                                selected: selectedMood == m.label,
                                compact: true,
                                onTap: () => onSelectMood(m.label),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: TextField(
                            controller: controller,
                            minLines: 1,
                            maxLines: 3,
                            textInputAction: TextInputAction.newline,
                            decoration: InputDecoration(
                              hintText: l10n.focusCompleteNoteHint,
                              filled: false,
                              fillColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 8,
                              ),
                              hintStyle: TextStyle(
                                fontSize: 13.5,
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.72),
                              ),
                            ),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
