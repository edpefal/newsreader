import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:newsreader/features/inbox/presentation/cubit/inbox_cubit.dart';
import 'package:newsreader/l10n/app_localizations.dart';

/// Sincroniza las fuentes y los datos de la nube y avisa con un SnackBar si
/// falla (sin red, o alguna fuente sin poder sincronizarse). Es el único
/// camino de la sincronización manual: lo usan el pull-to-refresh del Inbox y
/// el atajo `⌘R` de macOS, para que ambos muestren los mismos avisos.
Future<void> refreshInbox(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final result = await context.read<InboxCubit>().syncAndReload();
  if (!context.mounted) return;
  if (result.isNetworkError) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.inboxOfflineSyncMessage)));
  } else if (result.failedSourceIds.isNotEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          l10n.inboxSourcesFailedToSync(result.failedSourceIds.length),
        ),
      ),
    );
  }
}
