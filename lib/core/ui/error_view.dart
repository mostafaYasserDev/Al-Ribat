import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../errors/app_failure.dart';

/// شكل موحّد لعرض حالات الفشل داخل الشاشات.
class AppErrorView extends StatelessWidget {
  const AppErrorView({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final failure = AppFailure.from(error);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded,
                size: 42, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 12),
            Text(failure.userMessage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(AppLocalizations.of(context).actionRetry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
