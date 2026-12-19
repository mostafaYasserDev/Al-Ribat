import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';

import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import '../../data/location_search_service.dart';

Future<(Location, String)?> showManualLocationPickerDialog(
    BuildContext context) {
  return showGeneralDialog<(Location, String)>(
    context: context,
    barrierDismissible: true,
    barrierLabel: AppLocalizations.of(context).locManualTitle,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    transitionDuration: const Duration(milliseconds: 240),
    pageBuilder: (ctx, _, __) => const _ManualLocationDialog(),
    transitionBuilder: (ctx, anim, _, child) {
      final curved = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10 * anim.value,
          sigmaY: 10 * anim.value,
        ),
        child: FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}

class _ManualLocationDialog extends StatefulWidget {
  const _ManualLocationDialog();

  @override
  State<_ManualLocationDialog> createState() => _ManualLocationDialogState();
}

class _ManualLocationDialogState extends State<_ManualLocationDialog> {
  late final TextEditingController _controller;
  bool _loading = false;
  bool _searchedOnce = false;
  List<LocationSearchResult> _results = const [];

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    setState(() {
      _loading = true;
      _searchedOnce = true;
    });
    try {
      final found = await LocationSearchService.searchPlaces(q);
      if (mounted) setState(() => _results = found);
    } catch (e) {
      if (mounted) {
        setState(() => _results = const []);
        appError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<Widget> _buildResultTiles(BuildContext context) {
    if (_results.isEmpty) {
      if (!_searchedOnce || _loading) return const [];
      return [
        const SizedBox(height: 12),
        Text(
          AppLocalizations.of(context).locNoResults,
          style: const TextStyle(fontSize: 12.5, color: Colors.orange),
        ),
      ];
    }

    return [
      const SizedBox(height: 10),
      ..._results.map(
        (r) => ListTile(
          dense: true,
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.place_outlined),
          title: Text(
            r.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            r.subtitle.isNotEmpty
                ? r.subtitle
                : '${r.latitude.toStringAsFixed(4)}, ${r.longitude.toStringAsFixed(4)}',
          ),
          onTap: () {
            final loc = Location(
              latitude: r.latitude,
              longitude: r.longitude,
              timestamp: DateTime.now(),
            );
            Navigator.pop(context, (loc, r.fullLabel));
          },
        ),
      ),
    ];
  }

  Widget _buildContent(BuildContext context) {
    return SizedBox(
      width: 440,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppLocalizations.of(context).locPopularCities,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: LocationSearchService.popularCities.map((city) {
                return ActionChip(
                  avatar: const Icon(Icons.location_city, size: 16),
                  label: Text(city.name),
                  onPressed: () {
                    final loc = Location(
                      latitude: city.latitude,
                      longitude: city.longitude,
                      timestamp: DateTime.now(),
                    );
                    Navigator.pop(
                        context, (loc, '${city.name}، ${city.country}'));
                  },
                );
              }).toList(),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(),
            ),
            Text(
              AppLocalizations.of(context).locOrSearchHint,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: AppLocalizations.of(context).locSearchExample,
                suffixIcon: IconButton(
                  icon: _loading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.search),
                  onPressed: _loading ? null : _search,
                ),
              ),
              onSubmitted: (_) => _search(),
            ),
            ..._buildResultTiles(context),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor =
        isDark ? const Color(0xFF162032) : theme.colorScheme.surface;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            24,
            20,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: Material(
            color: cardColor,
            elevation: 16,
            shadowColor: Colors.black.withValues(alpha: 0.25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
              ),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.locManualTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close_rounded, size: 20),
                          tooltip: l10n.actionCancel,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Flexible(child: _buildContent(context)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
