import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:al_ribat/core/ui/design_system.dart';
import '../../domain/project_share_package.dart';

class ShareGroupedTextFieldRow extends StatelessWidget {
  const ShareGroupedTextFieldRow({
    super.key,
    required this.controller,
    required this.icon,
    required this.accent,
    required this.label,
    required this.hint,
    required this.maxLength,
    required this.maxLines,
    required this.onChanged,
  });

  final TextEditingController controller;
  final IconData icon;
  final Color accent;
  final String label;
  final String hint;
  final int maxLength;
  final int maxLines;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        crossAxisAlignment:
            maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: maxLines > 1 ? 6 : 0),
            child: SquircleIconBadge(
              icon: icon,
              color: accent,
              size: 32,
              iconSize: 17,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.56),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextField(
                  controller: controller,
                  maxLength: maxLength,
                  maxLines: maxLines,
                  minLines: 1,
                  onChanged: onChanged,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.36),
                      fontWeight: FontWeight.w400,
                    ),
                    filled: false,
                    fillColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    counterText: '',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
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

class TelegramStyleQrCard extends StatefulWidget {
  const TelegramStyleQrCard({
    super.key,
    required this.qrData,
    required this.projectName,
    required this.statsText,
    required this.projectIcon,
    required this.accent,
  });

  final String qrData;
  final String projectName;
  final String statsText;
  final IconData projectIcon;
  final Color accent;

  @override
  State<TelegramStyleQrCard> createState() => TelegramStyleQrCardState();
}

class TelegramStyleQrCardState extends State<TelegramStyleQrCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _auraCtrl;
  bool _animationsDisabled = false;

  @override
  void initState() {
    super.initState();
    _auraCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (disabled != _animationsDisabled) {
      _animationsDisabled = disabled;
      if (disabled) {
        _auraCtrl.stop();
        _auraCtrl.value = 0.5;
      } else if (!_auraCtrl.isAnimating) {
        _auraCtrl.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _auraCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    final hsl = HSLColor.fromColor(accent);
    final darker =
        hsl.withLightness((hsl.lightness - 0.14).clamp(0.18, 0.50)).toColor();
    final warmer =
        hsl.withHue((hsl.hue + 18) % 360).withLightness(0.58).toColor();

    return AnimatedBuilder(
      animation: _auraCtrl,
      builder: (context, child) {
        final t = Curves.easeInOutSine.transform(_auraCtrl.value);
        final pulse = 0.96 + (t * 0.08);
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1.0 + t * 0.8, -1.0),
              end: Alignment(1.0 - t * 0.6, 1.0),
              colors: [
                Color.lerp(
                  accent.withValues(alpha: 0.14),
                  warmer.withValues(alpha: 0.22),
                  t,
                )!,
                Color.lerp(
                  darker.withValues(alpha: 0.22),
                  accent.withValues(alpha: 0.14),
                  t,
                )!,
              ],
            ),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: accent.withValues(alpha: 0.18 + t * 0.14),
              width: 0.9,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.08 + t * 0.08),
                blurRadius: 18 + t * 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.14 + t * 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                // Fixed dimensions so updating tasks/groups never causes the
                // card height or QR frame size to jump around.
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.95, end: 1.0)
                                .animate(anim),
                            child: child,
                          ),
                        ),
                        child: QrImageView(
                          key: ValueKey(widget.qrData),
                          data: widget.qrData,
                          version: QrVersions.auto,
                          size: 200,
                          gapless: false,
                          backgroundColor: Colors.white,
                          errorCorrectionLevel: QrErrorCorrectLevel.L,
                          eyeStyle: QrEyeStyle(
                            eyeShape: QrEyeShape.circle,
                            color: darker,
                          ),
                          dataModuleStyle: QrDataModuleStyle(
                            dataModuleShape: QrDataModuleShape.circle,
                            color: accent,
                          ),
                        ),
                      ),
                      // Softly breathing centered project icon badge
                      Transform.scale(
                        scale: _animationsDisabled ? 1.0 : pulse,
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.22),
                                blurRadius: 8 + t * 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(3),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [accent, darker],
                              ),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              widget.projectIcon,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              child!,
            ],
          ),
        );
      },
      child: Column(
        children: [
          const SizedBox(height: 14),
          Text(
            widget.projectName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: darker,
              letterSpacing: -0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.statsText,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: darker,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ShareMessagePreviewBubble extends StatelessWidget {
  const ShareMessagePreviewBubble({
    super.key,
    required this.package,
    required this.code,
    required this.headerLine,
    required this.authorLine,
    required this.statsLine,
    required this.ctaLine,
    required this.accent,
  });

  final ProjectSharePackage package;
  final String code;
  final String headerLine;
  final String? authorLine;
  final String statsLine;
  final String ctaLine;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final previewCode = code.length > 52
        ? '${code.substring(0, 40)}…${code.substring(code.length - 8)}'
        : code;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            isDark ? const Color(0xFF1A2938) : accent.withValues(alpha: 0.07),
        borderRadius: const BorderRadiusDirectional.only(
          topStart: Radius.circular(18),
          topEnd: Radius.circular(18),
          bottomEnd: Radius.circular(18),
          bottomStart: Radius.circular(6),
        ),
        border: Border.all(
          color: accent.withValues(alpha: isDark ? 0.25 : 0.16),
          width: 0.7,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📌 $headerLine',
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          if (authorLine != null) ...[
            const SizedBox(height: 2),
            Text(
              '👤 $authorLine',
              style: theme.textTheme.bodySmall,
            ),
          ],
          if (package.note != null && package.note!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              '📝 ${package.note!}',
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 2),
          Text(
            '📦 $statsLine',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Text(
            ctaLine,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.35)
                  : Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: accent.withValues(alpha: 0.18),
                width: 0.6,
              ),
            ),
            child: Text(
              previewCode,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: accent,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class ShareGroupToggleRow extends StatelessWidget {
  const ShareGroupToggleRow({
    super.key,
    required this.label,
    required this.count,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CircularCheckToggle(
              checked: selected,
              color: color,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
