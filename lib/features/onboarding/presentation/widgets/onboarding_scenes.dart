import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Scene 1: Breathing geometric halo around the Al-Ribat emblem.
class OnboardingLogoScene extends StatelessWidget {
  const OnboardingLogoScene({
    super.key,
    required this.pulse,
    required this.accent,
  });

  final double pulse;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final breathe = 0.94 + (0.06 * math.sin(pulse * math.pi * 2));
    final ringAngle = pulse * math.pi * 2;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.scale(
            scale: breathe,
            child: Container(
              width: 210,
              height: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: isDark ? 0.14 : 0.08),
              ),
            ),
          ),
          Transform.rotate(
            angle: ringAngle,
            child: Container(
              width: 162,
              height: 162,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(52),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.30 : 0.20),
                  width: 1.2,
                ),
              ),
            ),
          ),
          Transform.rotate(
            angle: -ringAngle * 0.6 + math.pi / 4,
            child: Container(
              width: 146,
              height: 146,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(46),
                border: Border.all(
                  color: accent.withValues(alpha: isDark ? 0.22 : 0.14),
                  width: 1.0,
                ),
              ),
            ),
          ),
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: [
                  Color.lerp(accent, const Color(0xFF10B981), 0.35)!,
                  accent,
                ],
              ),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: isDark ? 0.40 : 0.30),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: const Icon(
              Icons.mosque_rounded,
              color: Colors.white,
              size: 46,
            ),
          ),
        ],
      ),
    );
  }
}

/// Scene 2: Live animated 5-prayer rhythm card cycling gently through phases.
class OnboardingPrayerScene extends StatelessWidget {
  const OnboardingPrayerScene({
    super.key,
    required this.pulse,
  });

  final double pulse;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final activeIdx = (pulse * 5).floor() % 5;

    final phases = [
      (l10n.prayerFajr, Icons.wb_twilight_rounded, const Color(0xFF0A84FF)),
      (l10n.prayerDhuhr, Icons.wb_sunny_rounded, const Color(0xFFFF9500)),
      (l10n.prayerAsr, Icons.light_mode_rounded, const Color(0xFFF59E0B)),
      (l10n.prayerMaghrib, Icons.nights_stay_rounded, const Color(0xFFF43F5E)),
      (l10n.prayerIsha, Icons.dark_mode_rounded, const Color(0xFF5856D6)),
    ];

    final active = phases[activeIdx];

    return InsetGroupedCard(
      borderRadius: 26,
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              SquircleIconBadge(
                icon: active.$2,
                color: active.$3,
                size: 42,
                iconSize: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      active.$1,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: ((pulse * 5) % 1.0).clamp(0.08, 1.0),
                        minHeight: 5,
                        color: active.$3,
                        backgroundColor: active.$3.withValues(alpha: 0.14),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < phases.length; i++)
                AnimatedContainer(
                  duration: AppDesignTokens.fast,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: i == activeIdx
                        ? phases[i].$3
                        : (isDark
                            ? Colors.white.withValues(alpha: 0.04)
                            : Colors.black.withValues(alpha: 0.035)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        phases[i].$2,
                        size: 18,
                        color: i == activeIdx
                            ? Colors.white
                            : phases[i].$3.withValues(alpha: 0.78),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        phases[i].$1,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: i == activeIdx
                              ? Colors.white
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Scene 3: Overlapping Focus Timer & Project card with real Parallax shift.
class OnboardingFocusProjectsScene extends StatelessWidget {
  const OnboardingFocusProjectsScene({
    super.key,
    required this.pageDelta,
    required this.pulse,
  });

  final double pageDelta;
  final double pulse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final sec = ((pulse * 60).floor() % 60).toString().padLeft(2, '0');

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: Offset(pageDelta * 44 - 26, -34),
            child: Transform.rotate(
              angle: -0.05,
              child: SizedBox(
                width: 240,
                child: InsetGroupedCard(
                  borderRadius: 22,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const SquircleIconBadge(
                        icon: Icons.folder_special_rounded,
                        color: Color(0xFF5856D6),
                        size: 38,
                        iconSize: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.projectsTitle,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: const LinearProgressIndicator(
                                value: 0.68,
                                minHeight: 5,
                                color: Color(0xFF5856D6),
                                backgroundColor: Color(0x245856D6),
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
          ),
          Transform.translate(
            offset: Offset(pageDelta * -28 + 22, 34),
            child: Transform.rotate(
              angle: 0.03,
              child: SizedBox(
                width: 240,
                child: InsetGroupedCard(
                  borderRadius: 24,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  child: Row(
                    children: [
                      const SquircleIconBadge(
                        icon: Icons.center_focus_strong_rounded,
                        color: Color(0xFF1F6F4A),
                        size: 40,
                        iconSize: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '24:$sec',
                          textDirection: TextDirection.ltr,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            color: const Color(0xFF1F6F4A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Scene 4: Reflection sanctuary card + 3 serene privacy trust pills.
class OnboardingPrivacyScene extends StatelessWidget {
  const OnboardingPrivacyScene({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InsetGroupedCard(
          borderRadius: 24,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SquircleIconBadge(
                icon: Icons.lock_rounded,
                color: Color(0xFF7C3AED),
                size: 56,
                iconSize: 28,
              ),
              const SizedBox(height: 14),
              Text(
                l10n.onboardingS4Title,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  _TrustChip(
                    icon: Icons.cloud_off_rounded,
                    label: l10n.onboardingPillOffline,
                    color: const Color(0xFF10B981),
                  ),
                  _TrustChip(
                    icon: Icons.block_rounded,
                    label: l10n.onboardingPillNoAds,
                    color: const Color(0xFF0A84FF),
                  ),
                  _TrustChip(
                    icon: Icons.verified_user_rounded,
                    label: l10n.onboardingPillPrivate,
                    color: const Color(0xFF7C3AED),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TrustChip extends StatelessWidget {
  const _TrustChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Scene 5: Optional quick setup (location & notifications).
class OnboardingSetupScene extends StatelessWidget {
  const OnboardingSetupScene({
    super.key,
    required this.locationDone,
    required this.notifDone,
    required this.onTapLocation,
    required this.onTapNotif,
  });

  final bool locationDone;
  final bool notifDone;
  final VoidCallback onTapLocation;
  final VoidCallback onTapNotif;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return InsetGroupedCard(
      borderRadius: 22,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SetupActionRow(
            icon: locationDone
                ? Icons.check_circle_rounded
                : Icons.my_location_rounded,
            color: locationDone
                ? const Color(0xFF10B981)
                : const Color(0xFF0A84FF),
            label: locationDone
                ? l10n.onboardingEnableLocationDone
                : l10n.onboardingEnableLocation,
            done: locationDone,
            onTap: onTapLocation,
          ),
          Divider(
            height: AppDesignTokens.hairline,
            thickness: AppDesignTokens.hairline,
            indent: 64,
            color: AppDesignTokens.hairlineColor(context),
          ),
          _SetupActionRow(
            icon: notifDone
                ? Icons.check_circle_rounded
                : Icons.notifications_active_rounded,
            color:
                notifDone ? const Color(0xFF10B981) : const Color(0xFFFF9500),
            label: notifDone
                ? l10n.onboardingEnableNotifDone
                : l10n.onboardingEnableNotif,
            done: notifDone,
            onTap: onTapNotif,
          ),
        ],
      ),
    );
  }
}

class _SetupActionRow extends StatelessWidget {
  const _SetupActionRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.done,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: done ? null : onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              SquircleIconBadge(
                icon: icon,
                color: color,
                size: 40,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
              ),
              if (!done)
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
