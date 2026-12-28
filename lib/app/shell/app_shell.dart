import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/ui/responsive_layout.dart';
import 'package:al_ribat/features/ai_assistant/presentation/widgets/ai_download_floating_pill.dart';
import 'package:al_ribat/features/brain_dump/presentation/brain_dump_sheet.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/focus/presentation/widgets/focus_completion_sheet.dart';
import 'package:al_ribat/features/focus/presentation/widgets/focus_mini_player.dart';
import 'package:al_ribat/features/focus/presentation/focus_sessions_screen.dart';
import 'package:al_ribat/features/reflections/presentation/reflection_history_screen.dart';
import 'package:al_ribat/features/home/presentation/home_screen.dart';
import 'package:al_ribat/features/projects/projects.dart';
import 'package:al_ribat/features/settings/presentation/settings_screen.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/services/notification_service.dart';

import 'app_shell_location_dialog.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell>
    with WidgetsBindingObserver {
  int _index = 2;
  final GlobalKey<HomeScreenState> _homeKey = GlobalKey<HomeScreenState>();
  StreamSubscription<NotificationTapEvent>? _notifSub;

  late final List<Widget> _screens = [
    const ProjectsScreen(),
    const FocusSessionsScreen(),
    HomeScreen(
      key: _homeKey,
      onSwitchTab: (index) {
        if (!mounted || index == _index) return;
        setState(() => _index = index);
      },
    ),
    const ReflectionHistoryScreen(),
    const SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notifSub = NotificationService.actionStreamController.stream.listen(
      _handleNotificationTap,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        IncomingProjectFileService.attach(() => context);
      }
      await _maybeAskLocationMode();
    });
  }

  void _handleNotificationTap(NotificationTapEvent event) {
    if (!mounted) return;
    final action = event.actionId;
    final payload = event.payload ?? '';
    int? targetTab;
    if (action == NotificationActions.focusStartBreak ||
        action == NotificationActions.focusOpenReflection) {
      targetTab = action == NotificationActions.focusStartBreak ? 1 : 3;
    } else if (action == NotificationActions.summaryOpenReflection ||
        payload.startsWith('reflection')) {
      targetTab = 3;
    } else if (action == NotificationActions.summaryOpenHome ||
        payload.startsWith('prayer') ||
        payload.startsWith('activity') ||
        payload.startsWith('task|')) {
      targetTab = 2;
    }
    if (targetTab != null && targetTab != _index) {
      setState(() => _index = targetTab!);
    }
  }

  @override
  void dispose() {
    _notifSub?.cancel();
    IncomingProjectFileService.detach();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _maybeAskLocationMode() async {
    if (!mounted) return;
    await showLocationModeDialog(context, ref);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<WorkSessionItem?>(lastCompletedSessionProvider, (prev, next) {
      if (next != null) {
        FocusCompletionSheet.show(context, next);
        ref.read(lastCompletedSessionProvider.notifier).state = null;
      }
    });

    final isTablet = ResponsiveBreakpoints.isTabletOrLarger(context);

    final bottomOverlay = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AiDownloadFloatingPill(),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 340),
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, anim) {
            return SizeTransition(
              sizeFactor: anim,
              alignment: AlignmentDirectional.topCenter,
              child: FadeTransition(
                opacity: anim,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.35),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                ),
              ),
            );
          },
          child: _index != 1
              ? (isTablet
                  ? Center(
                      key: const ValueKey('mini_player'),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 460),
                        child: const FocusMiniPlayer(),
                      ),
                    )
                  : const FocusMiniPlayer(key: ValueKey('mini_player')))
              : const SizedBox.shrink(key: ValueKey('mini_player_hidden')),
        ),
      ],
    );

    void onTabSelected(int value) {
      if (value != _index) {
        HapticFeedback.selectionClick();
        setState(() => _index = value);
      }
    }

    void onCenterAdd(BuildContext orbContext) {
      HapticFeedback.lightImpact();
      _homeKey.currentState?.openAddActivityFromShell(
        sourceContext: orbContext,
        sourceColor: Theme.of(context).colorScheme.primary,
        sourceRadius: 27,
      );
    }

    final dock = _FloatingNotchedNavBar(
      selectedIndex: _index,
      onSelect: onTabSelected,
      onCenterAddTap: onCenterAdd,
    );

    final bgColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _index,
        children: _screens,
      ),
      bottomNavigationBar: IgnorePointer(
        ignoring: false,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                bgColor.withValues(alpha: 0.0),
                bgColor.withValues(alpha: 0.72),
                bgColor,
              ],
              stops: const [0.0, 0.55, 1.0],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              bottomOverlay,
              if (isTablet)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: dock,
                    ),
                  ),
                )
              else
                dock,
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTabItem {
  const _NavTabItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _FloatingNotchedNavBar extends StatelessWidget {
  const _FloatingNotchedNavBar({
    required this.selectedIndex,
    required this.onSelect,
    required this.onCenterAddTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final void Function(BuildContext orbContext) onCenterAddTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final dockColor = isDark ? const Color(0xFF10192B) : Colors.white;
    final borderColor =
        colorScheme.onSurface.withValues(alpha: isDark ? 0.1 : 0.07);
    final inactiveColor = colorScheme.onSurface.withValues(alpha: 0.52);
    final isHomeSelected = selectedIndex == 2;
    final items = [
      _NavTabItem(
        icon: Icons.folder_outlined,
        selectedIcon: Icons.folder_rounded,
        label: l10n.navProjects,
      ),
      _NavTabItem(
        icon: Icons.center_focus_strong_outlined,
        selectedIcon: Icons.center_focus_strong_rounded,
        label: l10n.navFocus,
      ),
      _NavTabItem(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home_rounded,
        label: l10n.navToday,
      ),
      _NavTabItem(
        icon: Icons.menu_book_outlined,
        selectedIcon: Icons.menu_book_rounded,
        label: l10n.navReflections,
      ),
      _NavTabItem(
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings_rounded,
        label: l10n.navSettings,
      ),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
        child: SizedBox(
          height: 78,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              // Floating curved notched dock
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 62,
                child: CustomPaint(
                  painter: _NotchedDockPainter(
                    fillColor: dockColor,
                    borderColor: borderColor,
                    shadowColor: Colors.black.withValues(
                      alpha: isDark ? 0.42 : 0.10,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SideNavTab(
                          item: items[0],
                          selected: selectedIndex == 0,
                          activeColor: colorScheme.primary,
                          inactiveColor: inactiveColor,
                          onTap: () => onSelect(0),
                        ),
                      ),
                      Expanded(
                        child: _SideNavTab(
                          item: items[1],
                          selected: selectedIndex == 1,
                          activeColor: colorScheme.primary,
                          inactiveColor: inactiveColor,
                          onTap: () => onSelect(1),
                        ),
                      ),
                      const SizedBox(width: 74),
                      Expanded(
                        child: _SideNavTab(
                          item: items[3],
                          selected: selectedIndex == 3,
                          activeColor: colorScheme.primary,
                          inactiveColor: inactiveColor,
                          onTap: () => onSelect(3),
                        ),
                      ),
                      Expanded(
                        child: _SideNavTab(
                          item: items[4],
                          selected: selectedIndex == 4,
                          activeColor: colorScheme.primary,
                          inactiveColor: inactiveColor,
                          onTap: () => onSelect(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Elevated Center Orb: "إضافة نشاط" when on Home, "اليوم" otherwise.
              // Long-press charges a glowing ring and blooms directly into Brain Dump.
              Positioned(
                top: 0,
                child: _CenterOrbButton(
                  isHomeSelected: isHomeSelected,
                  homeIcon: items[2].icon,
                  homeLabel: items[2].label,
                  inactiveColor: inactiveColor,
                  onTap: (orbCtx) =>
                      isHomeSelected ? onCenterAddTap(orbCtx) : onSelect(2),
                  onLongPressBrainDump: (orbCtx) {
                    BrainDumpSheet.open(
                      context,
                      sourceContext: orbCtx,
                      sourceColor: const Color(0xFF5856D6),
                      sourceRadius: 27,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Center floating orb with a tactile long-press charge ring that morphs
/// directly into the full-screen Brain Dump workspace.
class _CenterOrbButton extends StatefulWidget {
  const _CenterOrbButton({
    required this.isHomeSelected,
    required this.homeIcon,
    required this.homeLabel,
    required this.inactiveColor,
    required this.onTap,
    required this.onLongPressBrainDump,
  });

  final bool isHomeSelected;
  final IconData homeIcon;
  final String homeLabel;
  final Color inactiveColor;
  final ValueChanged<BuildContext> onTap;
  final ValueChanged<BuildContext> onLongPressBrainDump;

  @override
  State<_CenterOrbButton> createState() => _CenterOrbButtonState();
}

class _CenterOrbButtonState extends State<_CenterOrbButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _chargeCtrl;
  bool _pressing = false;

  @override
  void initState() {
    super.initState();
    _chargeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
  }

  @override
  void dispose() {
    _chargeCtrl.dispose();
    super.dispose();
  }

  void _startCharge() {
    if (_pressing) return;
    setState(() => _pressing = true);
    _chargeCtrl.forward(from: 0);
  }

  void _resetCharge() {
    if (!_pressing && _chargeCtrl.value == 0) return;
    setState(() => _pressing = false);
    _chargeCtrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    const dumpAccent = Color(0xFF5856D6);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _startCharge(),
      onTapUp: (_) => _resetCharge(),
      onTapCancel: _resetCharge,
      onTap: () {
        _resetCharge();
        widget.onTap(context);
      },
      onLongPress: () {
        HapticFeedback.heavyImpact();
        _chargeCtrl.value = 1.0;
        widget.onLongPressBrainDump(context);
        Future<void>.delayed(const Duration(milliseconds: 220), () {
          if (mounted) _resetCharge();
        });
      },
      child: AnimatedBuilder(
        animation: _chargeCtrl,
        builder: (context, _) {
          final charge = Curves.easeOutCubic.transform(_chargeCtrl.value);
          final showDumpMorph = charge > 0.28;
          final baseColor = widget.isHomeSelected
              ? colorScheme.primary
              : (isDark ? const Color(0xFF1A2842) : const Color(0xFFEAF0ED));
          final activeColor =
              Color.lerp(baseColor, dumpAccent, charge) ?? baseColor;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.scale(
                scale: (widget.isHomeSelected ? 1.06 : 0.96) *
                    (1.0 + 0.08 * charge),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (charge > 0.01)
                      SizedBox(
                        width: 64,
                        height: 64,
                        child: CircularProgressIndicator(
                          value: charge,
                          strokeWidth: 2.6,
                          backgroundColor:
                              dumpAccent.withValues(alpha: 0.14 * charge),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(dumpAccent),
                        ),
                      ),
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: (widget.isHomeSelected || charge > 0.2)
                            ? LinearGradient(
                                colors: [
                                  activeColor,
                                  Color.lerp(
                                        activeColor,
                                        showDumpMorph
                                            ? const Color(0xFF7C3AED)
                                            : Colors.teal,
                                        0.38,
                                      ) ??
                                      activeColor,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: (widget.isHomeSelected || charge > 0.2)
                            ? null
                            : baseColor,
                        boxShadow: [
                          BoxShadow(
                            color: (showDumpMorph
                                    ? dumpAccent
                                    : (widget.isHomeSelected
                                        ? colorScheme.primary
                                        : Colors.black))
                                .withValues(
                              alpha: showDumpMorph
                                  ? 0.42
                                  : (widget.isHomeSelected ? 0.36 : 0.12),
                            ),
                            blurRadius: showDumpMorph
                                ? 20
                                : (widget.isHomeSelected ? 16 : 8),
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 180),
                        switchInCurve: Curves.easeOutBack,
                        transitionBuilder: (child, anim) => ScaleTransition(
                          scale: anim,
                          child: FadeTransition(opacity: anim, child: child),
                        ),
                        child: Icon(
                          showDumpMorph
                              ? Icons.psychology_alt_rounded
                              : (widget.isHomeSelected
                                  ? Icons.add_rounded
                                  : widget.homeIcon),
                          key: ValueKey(
                            showDumpMorph
                                ? 'dump'
                                : (widget.isHomeSelected ? 'add' : 'home'),
                          ),
                          size: showDumpMorph
                              ? 26
                              : (widget.isHomeSelected ? 28 : 26),
                          color: (showDumpMorph || widget.isHomeSelected)
                              ? (showDumpMorph
                                  ? Colors.white
                                  : colorScheme.onPrimary)
                              : colorScheme.onSurface.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 160),
                child: Text(
                  showDumpMorph
                      ? AppLocalizations.of(context).brainDumpTitle
                      : (widget.isHomeSelected
                          ? AppLocalizations.of(context).navAddActivity
                          : widget.homeLabel),
                  key: ValueKey(
                    showDumpMorph
                        ? 'dump_lbl'
                        : (widget.isHomeSelected ? 'add_lbl' : 'home_lbl'),
                  ),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: (showDumpMorph || widget.isHomeSelected)
                        ? FontWeight.w800
                        : FontWeight.w600,
                    color: showDumpMorph
                        ? dumpAccent
                        : (widget.isHomeSelected
                            ? colorScheme.primary
                            : widget.inactiveColor),
                    height: 1.1,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SideNavTab extends StatelessWidget {
  const _SideNavTab({
    required this.item,
    required this.selected,
    required this.activeColor,
    required this.inactiveColor,
    required this.onTap,
  });

  final _NavTabItem item;
  final bool selected;
  final Color activeColor;
  final Color inactiveColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? activeColor : inactiveColor;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: selected ? 1.14 : 1.0,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutBack,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: Icon(
                selected ? item.selectedIcon : item.icon,
                key: ValueKey(selected),
                size: 22,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              color: color,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotchedDockPainter extends CustomPainter {
  const _NotchedDockPainter({
    required this.fillColor,
    required this.borderColor,
    required this.shadowColor,
  });

  final Color fillColor;
  final Color borderColor;
  final Color shadowColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    const r = 26.0;
    const notchHalf = 42.0;
    const notchDepth = 26.0;

    final path = Path()
      ..moveTo(r, 0)
      ..lineTo(cx - notchHalf - 10, 0)
      ..cubicTo(
        cx - notchHalf + 4,
        0,
        cx - 32,
        notchDepth,
        cx,
        notchDepth,
      )
      ..cubicTo(
        cx + 32,
        notchDepth,
        cx + notchHalf - 4,
        0,
        cx + notchHalf + 10,
        0,
      )
      ..lineTo(w - r, 0)
      ..quadraticBezierTo(w, 0, w, r)
      ..lineTo(w, h - r)
      ..quadraticBezierTo(w, h, w - r, h)
      ..lineTo(r, h)
      ..quadraticBezierTo(0, h, 0, h - r)
      ..lineTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..close();

    canvas.drawShadow(path, shadowColor, 14, false);
    canvas.drawPath(path, Paint()..color = fillColor);
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );
  }

  @override
  bool shouldRepaint(_NotchedDockPainter oldDelegate) =>
      oldDelegate.fillColor != fillColor ||
      oldDelegate.borderColor != borderColor ||
      oldDelegate.shadowColor != shadowColor;
}
