import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/ai_message.dart';
import 'ai_typing_indicator.dart';

export 'ai_tool_action_card.dart';

class AiChatBubble extends StatelessWidget {
  const AiChatBubble({
    super.key,
    required this.message,
    required this.isStreaming,
    this.accent = const Color(0xFF5856D6),
  });

  final AiMessage message;
  final bool isStreaming;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isUser = message.role == AiRole.user;

    final userGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        colorScheme.primary,
        HSLColor.fromColor(colorScheme.primary)
            .withLightness(
              (HSLColor.fromColor(colorScheme.primary).lightness - 0.08)
                  .clamp(0.18, 0.6),
            )
            .toColor(),
      ],
    );

    final textColor = message.isError
        ? const Color(0xFFFF3B30)
        : (isUser ? Colors.white : colorScheme.onSurface);

    final bubbleRadius = BorderRadiusDirectional.only(
      topStart: const Radius.circular(20),
      topEnd: const Radius.circular(20),
      bottomStart: Radius.circular(isUser ? 20 : 6),
      bottomEnd: Radius.circular(isUser ? 6 : 20),
    );

    final Widget contentWidget = message.content.isEmpty && isStreaming
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
            child: AiTypingIndicator(accent: accent),
          )
        : isUser || message.isError
            ? SelectableText(
                message.content,
                textDirection: Directionality.of(context),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: textColor,
                  height: 1.5,
                  fontWeight: isUser ? FontWeight.w500 : FontWeight.w400,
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
                      styleSheet: MarkdownStyleSheet.fromTheme(theme).copyWith(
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
                          color: accent,
                          fontWeight: FontWeight.w700,
                        ),
                        code: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12.5,
                          color: accent,
                          backgroundColor: accent.withValues(alpha: 0.10),
                        ),
                      ),
                    ),
                    if (!isStreaming) ...[
                      const SizedBox(height: 6),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            HapticFeedback.selectionClick();
                            Clipboard.setData(
                              ClipboardData(text: message.content),
                            );
                            appSnack(context, l10n.aiReplyCopied);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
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
              );

    return AiMessageEntrance(
      fromUser: isUser,
      child: Align(
        alignment: isUser
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (!isUser && !message.isError) ...[
                Container(
                  width: 26,
                  height: 26,
                  margin: const EdgeInsetsDirectional.only(end: 7, bottom: 2),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        accent,
                        accent.withValues(alpha: 0.72),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ],
              Flexible(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.78,
                  ),
                  child: isUser
                      ? Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            gradient: userGradient,
                            borderRadius: bubbleRadius,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.24),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: contentWidget,
                        )
                      : ClipRRect(
                          borderRadius: bubbleRadius,
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 11,
                              ),
                              decoration: BoxDecoration(
                                color: message.isError
                                    ? const Color(0xFFFF3B30)
                                        .withValues(alpha: 0.14)
                                    : (isDark
                                        ? const Color(0xFF141E32)
                                            .withValues(alpha: 0.78)
                                        : Colors.white.withValues(alpha: 0.82)),
                                borderRadius: bubbleRadius,
                                border: Border.all(
                                  color: message.isError
                                      ? const Color(0xFFFF3B30)
                                          .withValues(alpha: 0.28)
                                      : (isDark
                                          ? Colors.white.withValues(alpha: 0.10)
                                          : accent.withValues(alpha: 0.14)),
                                  width: 0.8,
                                ),
                                boxShadow: isDark
                                    ? null
                                    : [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.03),
                                          blurRadius: 12,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                              ),
                              child: contentWidget,
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
