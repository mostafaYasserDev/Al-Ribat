import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../settings/presentation/widgets/settings_ui_components.dart';
import '../../application/ai_providers.dart';
import '../../domain/ai_message.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/ai_tool_call.dart';

class AiChatBubble extends StatelessWidget {
  const AiChatBubble({
    super.key,
    required this.message,
    required this.isStreaming,
  });

  final AiMessage message;
  final bool isStreaming;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isUser = message.role == AiRole.user;

    final bgColor = message.isError
        ? const Color(0xFFFF3B30).withValues(alpha: 0.11)
        : (isUser ? colorScheme.primary : theme.cardColor);
    final textColor = message.isError
        ? const Color(0xFFFF3B30)
        : (isUser ? colorScheme.onPrimary : colorScheme.onSurface);

    return Align(
      alignment: isUser
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.80,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(18),
          border: isUser || message.isError
              ? null
              : Border.all(
                  color: colorScheme.onSurface.withValues(alpha: 0.08),
                ),
        ),
        child: message.content.isEmpty && isStreaming
            ? Text(
                l10n.aiTyping,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              )
            : isUser || message.isError
                ? SelectableText(
                    message.content,
                    textDirection: Directionality.of(context),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: textColor,
                      height: 1.5,
                    ),
                  )
                : Directionality(
                    textDirection: Directionality.of(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MarkdownBody(
                          data: message.content,
                          selectable: true,
                          styleSheet:
                              MarkdownStyleSheet.fromTheme(theme).copyWith(
                            textAlign: WrapAlignment.start,
                            unorderedListAlign: WrapAlignment.start,
                            orderedListAlign: WrapAlignment.start,
                            p: theme.textTheme.bodyMedium?.copyWith(
                              color: textColor,
                              height: 1.55,
                            ),
                            h1: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                            h2: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                            h3: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                            listBullet: theme.textTheme.bodyMedium?.copyWith(
                              color: textColor,
                            ),
                          ),
                        ),
                        if (!isStreaming) ...[
                          const SizedBox(height: 6),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(8),
                              onTap: () {
                                HapticFeedback.selectionClick();
                                Clipboard.setData(
                                  ClipboardData(text: message.content),
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(l10n.aiReplyCopied),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.copy_rounded,
                                      size: 13,
                                      color: colorScheme.onSurface
                                          .withValues(alpha: 0.48),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      l10n.aiCopyBtn,
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.48),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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

class ToolActionCard extends ConsumerWidget {
  const ToolActionCard({
    super.key,
    required this.messageId,
    required this.action,
  });

  final String messageId;
  final ProposedToolAction action;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final call = action.call;

    final (icon, color, title, subtitle) = switch (call) {
      AddActivityToolCall() => (
          Icons.add_task_rounded,
          const Color(0xFF34C759),
          l10n.aiToolAddActivity(call.title),
          call.projectName != null
              ? l10n.aiToolInProject(call.projectName!)
              : l10n.aiToolSuggestedByAi,
        ),
      EditActivityToolCall() => (
          Icons.edit_calendar_rounded,
          const Color(0xFF007AFF),
          l10n.aiToolEditActivity(call.targetTitle),
          call.newTitle != null
              ? l10n.aiToolNewName(call.newTitle!)
              : l10n.aiToolUpdateSchedule,
        ),
      DeleteActivityToolCall() => (
          Icons.delete_outline_rounded,
          const Color(0xFFFF3B30),
          l10n.aiToolDeleteActivity(call.targetTitle),
          l10n.aiToolDeleteRequiresConfirm,
        ),
      CreateProjectToolCall() => (
          Icons.create_new_folder_rounded,
          const Color(0xFFFF9500),
          l10n.aiToolCreateProject(call.name),
          call.tasks.isEmpty
              ? (call.description ?? l10n.aiToolNewProject)
              : l10n.aiToolIncludesTasks(call.tasks.length),
        ),
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withValues(alpha: 0.30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SettingsIconBadge(icon: icon, color: color),
              const SizedBox(width: 10),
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
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.62),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          switch (action.status) {
            ToolActionStatus.pending => Row(
                children: [
                  Expanded(
                    child: PressableScale(
                      onTap: () => ref
                          .read(aiChatProvider.notifier)
                          .dismissProposedAction(messageId, action.id),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: colorScheme.onSurface.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(
                          child: Text(
                            l10n.aiToolIgnore,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: PressableScale(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        ref
                            .read(aiChatProvider.notifier)
                            .executeProposedAction(messageId, action.id);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Center(
                          child: Text(
                            l10n.aiToolConfirmAndAdd,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ToolActionStatus.executed => Row(
                children: [
                  Icon(Icons.check_circle_rounded, size: 16, color: color),
                  const SizedBox(width: 6),
                  Text(
                    l10n.aiToolExecuted,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                ],
              ),
            ToolActionStatus.dismissed => Text(
                l10n.aiToolDismissed,
                style: TextStyle(
                  fontSize: 12,
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
          },
        ],
      ),
    );
  }
}
