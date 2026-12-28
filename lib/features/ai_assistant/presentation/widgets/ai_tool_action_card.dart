import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../application/ai_providers.dart';
import '../../domain/ai_tool_call.dart';

class AiToolActionCard extends ConsumerWidget {
  const AiToolActionCard({
    super.key,
    required this.messageId,
    required this.action,
    this.onRequestAdjust,
    this.onActionExecuted,
  });

  final String messageId;
  final ProposedToolAction action;
  final ValueChanged<String>? onRequestAdjust;
  final ValueChanged<AiToolCall>? onActionExecuted;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final call = action.call;

    final (icon, color, title, subtitle, chips, adjustTarget, confirmLabel) =
        switch (call) {
      AddActivityToolCall() => (
          Icons.add_task_rounded,
          const Color(0xFF34C759),
          l10n.aiToolAddActivity(call.title),
          call.projectName != null
              ? l10n.aiToolInProject(call.projectName!)
              : l10n.aiToolSuggestedByAi,
          <String>[
            call.repetition,
            if (call.linkedPrayer != null && call.linkedPrayer!.isNotEmpty)
              call.linkedPrayer!,
            if (call.projectName != null && call.projectName!.isNotEmpty)
              call.projectName!,
          ],
          call.title,
          l10n.aiToolConfirmAndAdd,
        ),
      EditActivityToolCall() => (
          Icons.edit_calendar_rounded,
          const Color(0xFF007AFF),
          l10n.aiToolEditActivity(call.targetTitle),
          call.newTitle != null
              ? l10n.aiToolNewName(call.newTitle!)
              : l10n.aiToolUpdateSchedule,
          <String>[
            if (call.newRepetition != null) call.newRepetition!,
            if (call.newLinkedPrayer != null) call.newLinkedPrayer!,
          ],
          call.targetTitle,
          l10n.aiToolBtnApplyEdit,
        ),
      DeleteActivityToolCall() => (
          Icons.delete_outline_rounded,
          const Color(0xFFFF3B30),
          l10n.aiToolDeleteActivity(call.targetTitle),
          l10n.aiToolDeleteRequiresConfirm,
          const <String>[],
          call.targetTitle,
          l10n.aiToolBtnDelete,
        ),
      CreateProjectToolCall() => (
          Icons.create_new_folder_rounded,
          const Color(0xFFFF9500),
          l10n.aiToolCreateProject(call.name),
          call.tasks.isEmpty
              ? (call.description ?? l10n.aiToolNewProject)
              : l10n.aiToolIncludesTasks(call.tasks.length),
          const <String>[],
          call.name,
          l10n.aiToolBtnCreateProject,
        ),
      CompleteActivityToolCall() => (
          Icons.check_circle_outline_rounded,
          const Color(0xFF00A86B),
          l10n.aiToolCompleteActivity(call.targetTitle),
          l10n.aiToolSuggestedByAi,
          const <String>[],
          call.targetTitle,
          l10n.aiToolBtnComplete,
        ),
      StartFocusSessionToolCall() => (
          Icons.timer_rounded,
          const Color(0xFF5856D6),
          l10n.aiToolStartFocus(call.title),
          l10n.aiToolFocusDuration(call.durationMinutes),
          const <String>[],
          call.title,
          l10n.aiToolBtnStartFocus,
        ),
      AddReflectionToolCall() => (
          Icons.auto_stories_rounded,
          const Color(0xFFAF52DE),
          l10n.aiToolAddReflection,
          call.text,
          <String>[
            if (call.mood != null && call.mood!.isNotEmpty) call.mood!,
          ],
          call.title ?? l10n.aiToolAddReflection,
          l10n.aiToolBtnSaveReflection,
        ),
      ToggleProjectHomeVisibilityToolCall() => (
          call.visible
              ? Icons.visibility_rounded
              : Icons.visibility_off_rounded,
          const Color(0xFF0EA5A4),
          l10n.aiToolToggleProjectHome(call.projectName),
          call.visible
              ? l10n.settingsHomeProjectsStatusShown
              : l10n.settingsHomeProjectsStatusHidden,
          const <String>[],
          call.projectName,
          l10n.aiToolBtnApply,
        ),
      UpdateThemeModeToolCall() => (
          Icons.brightness_6_rounded,
          const Color(0xFF5E5CE6),
          l10n.aiToolUpdateTheme(call.mode),
          l10n.aiToolSuggestedByAi,
          <String>[call.mode],
          call.mode,
          l10n.aiToolBtnApply,
        ),
      UpdateUserStyleToolCall() => (
          Icons.psychology_alt_rounded,
          const Color(0xFF007AFF),
          l10n.aiToolUpdateUserStyle,
          call.preferenceNote ?? l10n.aiToolSuggestedByAi,
          <String>[
            if (call.tone != null) call.tone!,
            if (call.verbosity != null) call.verbosity!,
          ],
          call.preferenceNote ?? l10n.aiToolUpdateUserStyle,
          l10n.aiToolBtnSavePreference,
        ),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF131D30).withValues(alpha: 0.92)
            : Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: isDark ? 0.36 : 0.24),
          width: 0.9,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: isDark ? 0.12 : 0.08),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SquircleIconBadge(
                icon: icon,
                color: color,
                size: 40,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.62),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (chips.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final chip in chips)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3.5,
                    ),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.11),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      chip,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          // Blueprint task list preview for proposed projects
          if (call is CreateProjectToolCall && call.tasks.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: isDark ? 0.10 : 0.06),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < call.tasks.length; i++)
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: i == call.tasks.length - 1 ? 0 : 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.radio_button_unchecked_rounded,
                            size: 14,
                            color: color,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              call.tasks[i],
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: AppDesignTokens.normal,
            child: switch (action.status) {
              ToolActionStatus.pending => Column(
                  key: const ValueKey('pending'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SoftActionButton(
                      label: confirmLabel,
                      icon: call is StartFocusSessionToolCall
                          ? Icons.play_arrow_rounded
                          : Icons.check_rounded,
                      color: color,
                      filled: true,
                      height: 40,
                      onTap: () async {
                        HapticFeedback.lightImpact();
                        try {
                          await ref
                              .read(aiChatProvider.notifier)
                              .executeProposedAction(messageId, action.id);
                          onActionExecuted?.call(call);
                        } catch (e) {
                          if (context.mounted) {
                            appSnack(context, AppFailure.from(e).userMessage);
                          }
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (onRequestAdjust != null) ...[
                          Expanded(
                            child: SoftActionButton(
                              label: l10n.aiToolAdjustBtn,
                              icon: Icons.edit_outlined,
                              color: color,
                              height: 36,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                onRequestAdjust!(
                                  l10n.aiToolAdjustPrompt(adjustTarget),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: SoftActionButton(
                            label: l10n.aiToolIgnore,
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                            height: 36,
                            onTap: () => ref
                                .read(aiChatProvider.notifier)
                                .dismissProposedAction(messageId, action.id),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ToolActionStatus.executed => Container(
                  key: const ValueKey('executed'),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_rounded, size: 17, color: color),
                      const SizedBox(width: 6),
                      Text(
                        l10n.aiToolExecuted,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              ToolActionStatus.dismissed => Align(
                  key: const ValueKey('dismissed'),
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    l10n.aiToolDismissed,
                    style: TextStyle(
                      fontSize: 12,
                      color: colorScheme.onSurface.withValues(alpha: 0.48),
                    ),
                  ),
                ),
            },
          ),
        ],
      ),
    );
  }
}

/// Compact "Apply All" bar shown automatically when a reply proposes 2+ actions.
class AiToolBatchBar extends ConsumerWidget {
  const AiToolBatchBar({
    super.key,
    required this.messageId,
    required this.pendingCount,
    required this.accent,
  });

  final String messageId;
  final int pendingCount;
  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (pendingCount < 2) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SoftActionButton(
        label: l10n.aiToolExecuteAllBtn(pendingCount),
        icon: Icons.done_all_rounded,
        color: accent,
        filled: true,
        height: 40,
        onTap: () async {
          HapticFeedback.mediumImpact();
          try {
            await ref
                .read(aiChatProvider.notifier)
                .executeAllPendingActions(messageId);
          } catch (e) {
            if (context.mounted) {
              appSnack(context, AppFailure.from(e).userMessage);
            }
          }
        },
      ),
    );
  }
}
