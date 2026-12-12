import 'package:flutter/material.dart';
import 'package:wikidata_catalog/l10n/app_localizations.dart';

class CachedDataBanner extends StatelessWidget {
  const CachedDataBanner({super.key, this.onRetry});
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          spacing: 8,
          children: [
            Icon(Icons.cloud_off, color: colors.onSecondaryContainer, size: 20),
            Expanded(
              child: Text(
                l10n.cachedData,
                style: TextStyle(color: colors.onSecondaryContainer),
              ),
            ),
            if (onRetry case final retry?)
              TextButton(onPressed: retry, child: Text(l10n.actionRetry)),
          ],
        ),
      ),
    );
  }
}
