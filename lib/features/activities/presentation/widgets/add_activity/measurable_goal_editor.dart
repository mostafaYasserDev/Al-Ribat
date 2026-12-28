import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';

class MeasurableGoalEditor extends StatelessWidget {
  const MeasurableGoalEditor({
    super.key,
    required this.targetController,
    required this.unitController,
    required this.onChanged,
  });

  final TextEditingController targetController;
  final TextEditingController unitController;
  final VoidCallback onChanged;

  static const _defaultUnits = ['صفحة', 'دقيقة', 'مرة'];

  void _step(int delta) {
    final current = double.tryParse(targetController.text.trim()) ?? 0.0;
    final next = (current + delta).clamp(0.5, 9999.0);
    final isWhole = (next - next.roundToDouble()).abs() < 1e-6;
    targetController.text =
        isWhole ? next.round().toString() : next.toStringAsFixed(1);
    HapticFeedback.selectionClick();
    onChanged();
  }

  void _openCustomUnitPopover(BuildContext anchorContext) {
    HapticFeedback.selectionClick();
    final current = unitController.text.trim();
    final ctrl = TextEditingController(
      text: _defaultUnits.contains(current) ? '' : current,
    );

    showAnchoredPopover(
      anchorContext,
      width: 248,
      preferAbove: true,
      anchorRadius: 10,
      builder: (popCtx) {
        final l10n = AppLocalizations.of(popCtx);
        final theme = Theme.of(popCtx);
        final colorScheme = theme.colorScheme;
        return Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.addActCustomUnitTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: ctrl,
                autofocus: true,
                textInputAction: TextInputAction.done,
                onSubmitted: (val) {
                  final trimmed = val.trim();
                  if (trimmed.isNotEmpty) {
                    unitController.text = trimmed;
                    onChanged();
                  }
                  Navigator.pop(popCtx);
                },
                decoration: InputDecoration(
                  hintText: l10n.addActCustomUnitHint,
                  hintStyle: TextStyle(
                    fontSize: 12.5,
                    color: colorScheme.onSurface.withValues(alpha: 0.36),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              FilledButton(
                onPressed: () {
                  final trimmed = ctrl.text.trim();
                  if (trimmed.isNotEmpty) {
                    unitController.text = trimmed;
                    onChanged();
                  }
                  Navigator.pop(popCtx);
                },
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  l10n.actionSave,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final innerBg = colorScheme.surfaceContainerHighest.withValues(alpha: 0.42);
    final trackColor = isDark
        ? const Color(0xFF0A101D)
        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7);
    final pillColor = isDark ? const Color(0xFF1D2C46) : Colors.white;
    final currentUnit = unitController.text.trim();
    final isCustomActive =
        currentUnit.isNotEmpty && !_defaultUnits.contains(currentUnit);
    final selectedIdx =
        isCustomActive ? 3 : _defaultUnits.indexOf(currentUnit).clamp(0, 2);
    final customBtnKey = GlobalKey();

    final unitLabels = [
      l10n.addActUnitPage,
      l10n.addActUnitMinute,
      l10n.addActUnitTime,
      isCustomActive ? currentUnit : l10n.addActCustomShort,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Target stepper row (supports +/- and direct number input)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: innerBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Text(
                  l10n.addActGoalLabel,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(width: 8),
                _StepperBtn(
                  icon: Icons.remove_rounded,
                  onTap: () => _step(-1),
                ),
                Expanded(
                  child: TextField(
                    controller: targetController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    onChanged: (_) => onChanged(),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: colorScheme.primary,
                    ),
                    decoration: InputDecoration(
                      hintText: '1',
                      hintStyle: TextStyle(
                        color: colorScheme.onSurface.withValues(alpha: 0.35),
                        fontWeight: FontWeight.w600,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                _StepperBtn(
                  icon: Icons.add_rounded,
                  onTap: () => _step(1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Segmented bar for top 3 units + 4th button launching AnchoredPopover
          Container(
            height: 40,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth / 4;
                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      start: selectedIdx * w,
                      top: 0,
                      bottom: 0,
                      width: w,
                      child: Container(
                        decoration: BoxDecoration(
                          color: pillColor,
                          borderRadius: BorderRadius.circular(9.5),
                        ),
                      ),
                    ),
                    Row(
                      children: List.generate(4, (i) {
                        final isCustomBtn = i == 3;
                        final isSel = selectedIdx == i;
                        return Expanded(
                          child: GestureDetector(
                            key: isCustomBtn ? customBtnKey : null,
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              if (isCustomBtn) {
                                _openCustomUnitPopover(
                                  customBtnKey.currentContext ?? context,
                                );
                              } else {
                                HapticFeedback.selectionClick();
                                unitController.text = _defaultUnits[i];
                                onChanged();
                              }
                            },
                            child: Center(
                              child: Text(
                                unitLabels[i],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight:
                                      isSel ? FontWeight.w700 : FontWeight.w500,
                                  color: isCustomBtn && isCustomActive
                                      ? colorScheme.primary
                                      : null,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StepperBtn extends StatelessWidget {
  const _StepperBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: colorScheme.primary),
      ),
    );
  }
}
