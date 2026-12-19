import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/brain_dump_item.dart';

class BrainDumpInboxCard extends StatelessWidget {
  const BrainDumpInboxCard({
    super.key,
    required this.item,
    required this.relativeTime,
    required this.onApprove,
    required this.onTriage,
    required this.onEdit,
    required this.onDelete,
  });

  final BrainDumpItem item;
  final String relativeTime;
  final VoidCallback onApprove;
  final VoidCallback onTriage;
  final ValueChanged<String> onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.07);
    const indigo = Color(0xFF5856D6);
    const green = Color(0xFF28A745);
    const red = Color(0xFFFF3B30);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: isDark ? 0.09 : 0.07),
          width: 0.7,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Builder(
            builder: (ctx) => InkWell(
              onTap: () => showAnchoredPopover<void>(
                ctx,
                width: 280,
                preferAbove: false,
                builder: (_) => EditBrainDumpInboxTextPopover(
                  initialText: item.rawText,
                  onSave: onEdit,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: indigo.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.sticky_note_2_outlined,
                        size: 17,
                        color: indigo,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.rawText,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            relativeTime,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.48),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(height: 0.6, thickness: 0.6, color: dividerColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: BrainDumpInboxActionPill(
                    icon: Icons.check_rounded,
                    label: l10n.brainDumpInboxApprove,
                    color: green,
                    onTap: onApprove,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: BrainDumpInboxActionPill(
                    icon: Icons.auto_awesome_rounded,
                    label: l10n.brainDumpInboxTriage,
                    color: indigo,
                    onTap: onTriage,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: BrainDumpInboxActionPill(
                    icon: Icons.delete_outline_rounded,
                    label: l10n.actionDelete,
                    color: red,
                    onTap: onDelete,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BrainDumpInboxActionPill extends StatelessWidget {
  const BrainDumpInboxActionPill({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.11),
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15.5, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EditBrainDumpInboxTextPopover extends StatefulWidget {
  const EditBrainDumpInboxTextPopover({
    super.key,
    required this.initialText,
    required this.onSave,
  });

  final String initialText;
  final ValueChanged<String> onSave;

  @override
  State<EditBrainDumpInboxTextPopover> createState() =>
      EditBrainDumpInboxTextPopoverState();
}

class EditBrainDumpInboxTextPopoverState
    extends State<EditBrainDumpInboxTextPopover> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.brainDumpEditSavedTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            autofocus: true,
            maxLines: 4,
            minLines: 1,
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: () {
              final clean = _ctrl.text.trim();
              if (clean.isNotEmpty) widget.onSave(clean);
              Navigator.pop(context);
            },
            child: Text(l10n.brainDumpBtnSave),
          ),
        ],
      ),
    );
  }
}
