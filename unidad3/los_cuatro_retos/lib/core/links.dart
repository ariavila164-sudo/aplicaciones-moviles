import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'widgets.dart';

/// Abre un enlace externo y avisa si el sistema no puede manejarlo.
Future<void> openExternalLink(
  BuildContext context,
  String? url, {
  String emptyMessage = 'Este enlace no está disponible.',
}) async {
  if (url == null || url.trim().isEmpty) {
    showAppSnackBar(context, emptyMessage, icon: Icons.link_off_rounded);
    return;
  }

  final uri = Uri.tryParse(url.trim());
  if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
    showAppSnackBar(context, emptyMessage, icon: Icons.link_off_rounded);
    return;
  }

  try {
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      showAppSnackBar(
        context,
        'No pudimos abrir el enlace. Revisa tu navegador.',
        icon: Icons.open_in_new_rounded,
      );
    }
  } catch (_) {
    if (context.mounted) {
      showAppSnackBar(
        context,
        'No pudimos abrir el enlace. Revisa tu navegador.',
        icon: Icons.open_in_new_rounded,
      );
    }
  }
}
