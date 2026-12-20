import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Scene 1: Breathing emblem orbited by the 5 prayer-phase stars + Hadith pill.
class OnboardingLogoScene extends StatelessWidget {
  const OnboardingLogoScene({
    super.key,
    required this.pulse,
    required this.accent,
  });

  final double pulse;
  final Color accent;

  static const _orbitColors = [
    Color(0xFF3B82F6), // Fajr
    Color(0xFFF59E0B), // Dhuhr
    Color(0xFFFF9500), // Asr
    Color(0xFFF43F5E), // Maghrib
    Color(0xFF7C3AED), // Isha
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final breathe = 0.94 + (0.06 * math.sin(pulse * math.pi * 2));
    final ringAngle = pulse * math.pi * 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 230,
          height: 230,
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
                      color: accent.withValues(alpha: isDark ? 0.28 : 0.18),
                      width: 1.2,
                    ),
                  ),
                ),
              ),
              // 5 orbiting prayer-phase dots symbolizing prayer at the center
              for (var i = 0; i < _orbitColors.length; i++)
                Transform.translate(
                  offset: Offset(
                    96 * math.cos(ringAngle + i * (2 * math.pi / 5)),
                    96 * math.sin(ringAngle + i * (2 * math.pi / 5)),
                  ),
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: _orbitColors[i],
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: _orbitColors[i].withValues(alpha: 0.45),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ),
              Container(
                width: 92,
                height: 92,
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
                  size: 44,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: isDark ? 0.16 : 0.09),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: accent.withValues(alpha: isDark ? 0.25 : 0.16),
              width: 0.7,
            ),
          ),
          child: Text(
            l10n.onboardingS1Hadith,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: isDark ? const Color(0xFF6EE7B7) : accent,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

/// Scene 2: Overlapping Deep Focus Timer + Reflections card with live Parallax.
class OnboardingFocusAndReflectionsScene extends StatelessWidget {
  const OnboardingFocusAndReflectionsScene({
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
    final bob = math.sin(pulse * math.pi * 2) * 5;

    return SizedBox(
      height: 230,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: Offset(pageDelta * 40 - 20, -40 + bob * 0.6),
            child: Transform.rotate(
              angle: -0.04,
              child: SizedBox(
                width: 250,
                child: InsetGroupedCard(
                  borderRadius: 24,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const SquircleIconBadge(
                        icon: Icons.center_focus_strong_rounded,
                        color: Color(0xFF1F6F4A),
                        size: 42,
                        iconSize: 21,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '24:$sec',
                              textDirection: TextDirection.ltr,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF1F6F4A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: ((pulse * 3) % 1.0).clamp(0.15, 1.0),
                                minHeight: 5,
                                color: const Color(0xFF1F6F4A),
                                backgroundColor: const Color(0x221F6F4A),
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
            offset: Offset(pageDelta * -28 + 20, 40 - bob),
            child: Transform.rotate(
              angle: 0.03,
              child: SizedBox(
                width: 250,
                child: InsetGroupedCard(
                  borderRadius: 24,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const SquircleIconBadge(
                        icon: Icons.auto_stories_rounded,
                        color: Color(0xFF7C3AED),
                        size: 42,
                        iconSize: 21,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.navReflections,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 6,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xFF7C3AED)
                                    .withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Container(
                              height: 6,
                              width: 110,
                              decoration: BoxDecoration(
                                color: const Color(0xFF7C3AED)
                                    .withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(4),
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
        ],
      ),
    );
  }
}

/// Scene 3: Projects hierarchy card with animated task checks + `.ribat / QR` badge.
class OnboardingProjectsShareScene extends StatelessWidget {
  const OnboardingProjectsShareScene({
    super.key,
    required this.pageDelta,
    required this.pulse,
  });

  final double pageDelta;
  final double pulse;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final step = ((pulse * 4).floor() % 4);
    final floatY = math.sin(pulse * math.pi * 2) * 4;

    return SizedBox(
      height: 230,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: Offset(pageDelta * 20, -6),
            child: SizedBox(
              width: 270,
              child: InsetGroupedCard(
                borderRadius: 24,
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const SquircleIconBadge(
                          icon: Icons.folder_special_rounded,
                          color: Color(0xFF5856D6),
                          size: 40,
                          iconSize: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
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
                                child: LinearProgressIndicator(
                                  value: (step / 3.0).clamp(0.12, 1.0),
                                  minHeight: 5,
                                  color: const Color(0xFF5856D6),
                                  backgroundColor: const Color(0x225856D6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < 3; i++) ...[
                      if (i > 0) const SizedBox(height: 8),
                      Row(
                        children: [
                          CircularCheckToggle(
                            checked: i < step,
                            color: const Color(0xFF5856D6),
                            size: 18,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: (i < step
                                        ? const Color(0xFF5856D6)
                                        : theme.colorScheme.onSurface)
                                    .withValues(alpha: i < step ? 0.28 : 0.10),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          PositionedDirectional(
            end: 8,
            bottom: 18 + floatY,
            child: Transform.translate(
              offset: Offset(pageDelta * -32, 0),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF007AFF),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF007AFF).withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.qr_code_2_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.onboardingS3SharePill,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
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

/// Scene 4: Privacy, zero ads, offline, 6 languages, light & dark preview.
class OnboardingPrivacyScene extends StatelessWidget {
  const OnboardingPrivacyScene({
    super.key,
    required this.pulse,
  });

  final double pulse;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showMoon = math.sin(pulse * math.pi * 2) > 0;

    return InsetGroupedCard(
      borderRadius: 26,
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            child: SquircleIconBadge(
              key: ValueKey(showMoon),
              icon:
                  showMoon ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              color:
                  showMoon ? const Color(0xFF7C3AED) : const Color(0xFFF59E0B),
              size: 56,
              iconSize: 28,
            ),
          ),
          const SizedBox(height: 16),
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
              _TrustChip(
                icon: Icons.translate_rounded,
                label: l10n.onboardingPillLanguages,
                color: const Color(0xFFFF9500),
              ),
              _TrustChip(
                icon: Icons.contrast_rounded,
                label: l10n.onboardingPillTheme,
                color: const Color(0xFF5856D6),
              ),
            ],
          ),
        ],
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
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

/// Scene 5: Optional quick setup (auto GPS / manual city + notifications).
class OnboardingSetupScene extends StatelessWidget {
  const OnboardingSetupScene({
    super.key,
    required this.locationDone,
    required this.notifDone,
    required this.onTapLocationAuto,
    required this.onTapLocationManual,
    required this.onTapNotif,
  });

  final bool locationDone;
  final bool notifDone;
  final VoidCallback onTapLocationAuto;
  final VoidCallback onTapLocationManual;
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
            onTap: onTapLocationAuto,
          ),
          Divider(
            height: AppDesignTokens.hairline,
            thickness: AppDesignTokens.hairline,
            indent: 64,
            color: AppDesignTokens.hairlineColor(context),
          ),
          _SetupActionRow(
            icon: Icons.location_city_rounded,
            color: const Color(0xFF5856D6),
            label: l10n.onboardingEnableLocationManual,
            done: false,
            onTap: onTapLocationManual,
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
