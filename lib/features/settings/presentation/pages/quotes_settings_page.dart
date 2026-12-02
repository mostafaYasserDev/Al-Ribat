import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/services/motivation_quotes.dart';
import '../widgets/settings_ui_components.dart';

class QuotesSettingsPage extends ConsumerStatefulWidget {
  const QuotesSettingsPage({super.key});

  @override
  ConsumerState<QuotesSettingsPage> createState() => _QuotesSettingsPageState();
}

class _QuotesSettingsPageState extends ConsumerState<QuotesSettingsPage> {
  final _quoteCtrl = TextEditingController();

  @override
  void dispose() {
    _quoteCtrl.dispose();
    super.dispose();
  }

  Future<void> _addCustomQuote(AppSettings settings) async {
    final text = _quoteCtrl.text.trim();
    if (text.isEmpty) return;
    if (settings.customQuotes.contains(text)) {
      appSnack(context, 'هذه الجملة موجودة بالفعل في قائمتك.');
      return;
    }
    final nextList = [...settings.customQuotes, text];
    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(customQuotes: nextList),
        );
    _quoteCtrl.clear();
    HapticFeedback.selectionClick();
    if (mounted) {
      appSnack(context, 'تمت إضافة الجملة إلى قائمتك.');
    }
  }

  Future<void> _removeCustomQuote(AppSettings settings, String quote) async {
    final nextList = settings.customQuotes.where((q) => q != quote).toList();
    final clearPinned = settings.pinnedQuote == quote;
    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(
            customQuotes: nextList,
            clearPinnedQuote: clearPinned,
            quoteDisplayMode: clearPinned && nextList.isEmpty
                ? QuoteDisplayMode.rotating
                : null,
          ),
        );
    HapticFeedback.lightImpact();
  }

  Future<void> _pinQuote(AppSettings settings, String quote) async {
    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(
            quoteDisplayMode: QuoteDisplayMode.pinned,
            pinnedQuote: quote,
          ),
        );
    HapticFeedback.selectionClick();
    if (mounted) {
      appSnack(context, 'تم تثبيت الجملة المختارة.');
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'الجمل التحفيزية',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
          children: [
            const SettingsSectionHeader(title: 'العرض والتبديل'),
            SettingsGroupCard(
              children: [
                SwitchListTile.adaptive(
                  value: settings.showHomeQuoteBanner,
                  onChanged: (val) async {
                    HapticFeedback.selectionClick();
                    await ref.read(settingsProvider.notifier).updateSettings(
                          settings.copyWith(showHomeQuoteBanner: val),
                        );
                  },
                  title: const Text(
                    'إظهار جملة تحفيزية في الرئيسية',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text(
                    'بطاقة هادئة أعلى الصفحة الرئيسية تذكّرك بهدفك',
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: AnimatedSegmentedControl<QuoteDisplayMode>(
                    options: const [
                      SegmentOption(
                        value: QuoteDisplayMode.rotating,
                        label: 'تبديل تلقائي',
                        icon: Icons.shuffle_rounded,
                      ),
                      SegmentOption(
                        value: QuoteDisplayMode.pinned,
                        label: 'تثبيت جملة',
                        icon: Icons.push_pin_rounded,
                      ),
                    ],
                    selected: settings.quoteDisplayMode,
                    onChanged: (mode) async {
                      String? pinned = settings.pinnedQuote;
                      if (mode == QuoteDisplayMode.pinned &&
                          (pinned == null || pinned.trim().isEmpty)) {
                        pinned = settings.customQuotes.isNotEmpty
                            ? settings.customQuotes.first
                            : MotivationQuotes.builtInLines.first;
                      }
                      await ref.read(settingsProvider.notifier).updateSettings(
                            settings.copyWith(
                              quoteDisplayMode: mode,
                              pinnedQuote: pinned,
                            ),
                          );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const SettingsSectionHeader(title: 'أضف جملتك الخاصة'),
            SettingsGroupCard(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _quoteCtrl,
                          maxLines: 2,
                          minLines: 1,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _addCustomQuote(settings),
                          decoration: const InputDecoration(
                            hintText: 'اكتب جملة تحفيزية أو عدّل على اقتراح…',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: () => _addCustomQuote(settings),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('إضافة'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (settings.customQuotes.isNotEmpty) ...[
              const SizedBox(height: 18),
              const SettingsSectionHeader(title: 'قائمتك المخصصة'),
              SettingsGroupCard(
                children: [
                  for (final q in settings.customQuotes)
                    ListTile(
                      title: Text(
                        q,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'تثبيت هذه الجملة',
                            icon: Icon(
                              settings.quoteDisplayMode ==
                                          QuoteDisplayMode.pinned &&
                                      settings.pinnedQuote == q
                                  ? Icons.push_pin_rounded
                                  : Icons.push_pin_outlined,
                              size: 19,
                              color: settings.quoteDisplayMode ==
                                          QuoteDisplayMode.pinned &&
                                      settings.pinnedQuote == q
                                  ? colorScheme.primary
                                  : colorScheme.onSurface
                                      .withValues(alpha: 0.45),
                            ),
                            onPressed: () => _pinQuote(settings, q),
                          ),
                          IconButton(
                            tooltip: 'حذف',
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              size: 19,
                              color: const Color(0xFFD92D20)
                                  .withValues(alpha: 0.8),
                            ),
                            onPressed: () => _removeCustomQuote(settings, q),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            const SettingsSectionHeader(
              title: 'اقتراحات جاهزة (اضغط للتعديل أو التثبيت)',
            ),
            SettingsGroupCard(
              children: [
                for (final q in MotivationQuotes.builtInLines)
                  ListTile(
                    title: Text(
                      q,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: colorScheme.onSurface
                            .withValues(alpha: isDark ? 0.85 : 0.82),
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'نسخ للتعديل',
                          icon: Icon(
                            Icons.edit_note_rounded,
                            size: 20,
                            color: colorScheme.primary,
                          ),
                          onPressed: () {
                            _quoteCtrl.text = q;
                            _quoteCtrl.selection = TextSelection.collapsed(
                              offset: q.length,
                            );
                            HapticFeedback.selectionClick();
                          },
                        ),
                        IconButton(
                          tooltip: 'تثبيت',
                          icon: Icon(
                            settings.quoteDisplayMode ==
                                        QuoteDisplayMode.pinned &&
                                    settings.pinnedQuote == q
                                ? Icons.push_pin_rounded
                                : Icons.push_pin_outlined,
                            size: 18,
                            color: settings.quoteDisplayMode ==
                                        QuoteDisplayMode.pinned &&
                                    settings.pinnedQuote == q
                                ? colorScheme.primary
                                : colorScheme.onSurface.withValues(alpha: 0.45),
                          ),
                          onPressed: () => _pinQuote(settings, q),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
