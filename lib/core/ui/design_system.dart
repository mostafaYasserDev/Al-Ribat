import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';

/// Grouped rounded surface with subtle hairline border and optional soft shadow.
/// Prefer this over flat Material [Card]s or raw [ListTile] lists.
class InsetGroupedCard extends StatelessWidget {
  const InsetGroupedCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = AppDesignTokens.radiusCard,
    this.borderColor,
    this.color,
    this.gradient,
    this.elevationShadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? borderColor;
  final Color? color;
  final Gradient? gradient;
  final bool elevationShadow;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = color ?? AppDesignTokens.cardColor(context);

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? bg : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(
          color: borderColor ?? AppDesignTokens.hairlineColor(context),
          width: AppDesignTokens.hairline,
        ),
        boxShadow: (isDark || !elevationShadow)
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.025),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

/// Tinted squircle icon container used in headers, cards, and settings rows.
class SquircleIconBadge extends StatelessWidget {
  const SquircleIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.iconSize = 20,
    this.radius,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double iconSize;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final alpha = AppDesignTokens.tintAlpha(context) + 0.01;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(radius ?? (size * 0.31)),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: color),
    );
  }
}

/// Soft-tinted selectable pill replacing Material [ChoiceChip] / [FilterChip].
class SelectablePill extends StatelessWidget {
  const SelectablePill({
    super.key,
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    this.icon,
    this.selectedIcon = Icons.check_circle_rounded,
    this.compact = false,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  final IconData? icon;
  final IconData selectedIcon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: AnimatedContainer(
        duration: AppDesignTokens.fast,
        curve: AppDesignTokens.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 11 : 12.5,
          vertical: compact ? 6 : 7,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: isDark ? 0.24 : 0.13)
              : colorScheme.surfaceContainerHighest
                  .withValues(alpha: isDark ? 0.35 : 0.55),
          borderRadius: BorderRadius.circular(
            compact ? 11 : AppDesignTokens.radiusBadge,
          ),
          border: Border.all(
            color: selected
                ? color.withValues(alpha: 0.52)
                : colorScheme.onSurface.withValues(alpha: 0.06),
            width: selected ? 1.1 : AppDesignTokens.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                selected ? selectedIcon : icon,
                size: 14.5,
                color: selected
                    ? color
                    : colorScheme.onSurface.withValues(alpha: 0.58),
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: compact ? 12 : 12.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: selected
                    ? color
                    : colorScheme.onSurface.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tactile Apple-style action button (soft-tinted or filled) with press scale.
class SoftActionButton extends StatefulWidget {
  const SoftActionButton({
    super.key,
    required this.label,
    required this.color,
    required this.onTap,
    this.icon,
    this.filled = false,
    this.height = 44,
    this.radius = AppDesignTokens.radiusControl,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;
  final IconData? icon;
  final bool filled;
  final double height;
  final double radius;

  @override
  State<SoftActionButton> createState() => _SoftActionButtonState();
}

class _SoftActionButtonState extends State<SoftActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.filled
        ? widget.color
        : widget.color.withValues(alpha: AppDesignTokens.tintAlpha(context));
    final fg = widget.filled ? Colors.white : widget.color;

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: AppDesignTokens.easeOut,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(widget.radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(widget.radius),
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap();
          },
          child: Container(
            height: widget.height,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(widget.radius),
              border: widget.filled
                  ? null
                  : Border.all(
                      color: widget.color.withValues(alpha: 0.18),
                      width: AppDesignTokens.hairline,
                    ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null) ...[
                  Icon(widget.icon, size: 18, color: fg),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Animated circular check indicator replacing square Material [Checkbox].
class CircularCheckToggle extends StatelessWidget {
  const CircularCheckToggle({
    super.key,
    required this.checked,
    required this.color,
    this.size = 23,
  });

  final bool checked;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return AnimatedContainer(
      duration: AppDesignTokens.fast,
      curve: AppDesignTokens.easeOut,
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: checked ? color : Colors.transparent,
        shape: BoxShape.circle,
        border: Border.all(
          color: checked ? color : onSurface.withValues(alpha: 0.25),
          width: 1.5,
        ),
      ),
      child: checked
          ? Icon(
              Icons.check_rounded,
              size: size * 0.62,
              color: Colors.white,
            )
          : null,
    );
  }
}

/// Horizontal scrolling strip with soft edge fade so pills never clip sharply.
class EdgeFadeHorizontalList extends StatelessWidget {
  const EdgeFadeHorizontalList({
    super.key,
    required this.children,
    this.height = 36,
    this.padding = const EdgeInsets.symmetric(horizontal: 16),
    this.spacing = 8,
  });

  final List<Widget> children;
  final double height;
  final EdgeInsetsGeometry padding;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.04, 0.96, 1.0],
        ).createShader(bounds),
        blendMode: BlendMode.dstIn,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: padding,
          itemCount: children.length,
          separatorBuilder: (_, __) => SizedBox(width: spacing),
          itemBuilder: (_, i) => children[i],
        ),
      ),
    );
  }
}

/// Subtle staggered entrance animation (Fade + Slide + Scale) for cards/lists.
class StaggeredEntrance extends StatelessWidget {
  const StaggeredEntrance({
    super.key,
    required this.index,
    required this.child,
    this.stepMs = 45,
    this.maxDelayMs = 270,
  });

  final int index;
  final Widget child;
  final int stepMs;
  final int maxDelayMs;

  @override
  Widget build(BuildContext context) {
    final delayMs = (index * stepMs).clamp(0, maxDelayMs);
    const baseMs = 300;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: baseMs + delayMs),
      curve: AppDesignTokens.easeOut,
      builder: (context, value, c) {
        final t = delayMs == 0
            ? value
            : ((value * (baseMs + delayMs) - delayMs) / baseMs).clamp(0.0, 1.0);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - t)),
            child: Transform.scale(
              scale: 0.96 + (0.04 * t),
              child: c,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// Standard drag handle + squircle icon + title/subtitle + soft close button.
class AppSheetHeader extends StatelessWidget {
  const AppSheetHeader({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.color,
    this.onClose,
    this.showDragHandle = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? color;
  final VoidCallback? onClose;
  final bool showDragHandle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = color ?? colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showDragHandle)
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 10, bottom: 8),
              width: 38,
              height: 4.5,
              decoration: BoxDecoration(
                color: colorScheme.onSurface.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: Row(
            children: [
              SquircleIconBadge(
                icon: icon,
                color: accent,
                size: 40,
                iconSize: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          color: colorScheme.onSurface.withValues(alpha: 0.58),
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onClose ?? () => Navigator.of(context).pop(),
                icon: Icon(
                  Icons.close_rounded,
                  color: colorScheme.onSurface.withValues(alpha: 0.55),
                ),
                style: IconButton.styleFrom(
                  backgroundColor: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
