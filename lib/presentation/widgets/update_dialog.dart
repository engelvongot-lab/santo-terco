import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app_info.dart';
import '../../data/update_checker.dart';

/// Avisa que há uma versão nova e oferece o download do arquivo.
Future<void> showUpdateDialog(BuildContext context, AvailableUpdate update) {
  final isAndroid = defaultTargetPlatform == TargetPlatform.android;
  final howTo = isAndroid
      ? 'Toque em "Baixar" e, quando o download terminar, abra o arquivo '
            'para instalar. Se o celular pedir, permita a instalação.'
      : 'Clique em "Baixar" e, quando o download terminar, abra o arquivo '
            'para instalar. Feche o Santo Terço antes de instalar.';

  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final theme = Theme.of(ctx);
      return AlertDialog(
        icon: Icon(
          Icons.system_update,
          size: 36,
          color: theme.colorScheme.primary,
        ),
        title: const Text('Nova versão disponível'),
        content: SingleChildScrollView(
          child: Text(
            'Já está disponível a versão ${update.version} do Santo Terço. '
            'Você está usando a versão ${AppInfo.appVersion}.\n\n'
            '$howTo\n\n'
            'Seu progresso e suas preferências continuam guardados.',
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Agora não'),
          ),
          FilledButton.icon(
            onPressed: () async {
              Navigator.of(ctx).pop();
              final ok = await launchUrl(
                Uri.parse(update.downloadUrl),
                mode: LaunchMode.externalApplication,
              ).catchError((_) => false);
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Não foi possível abrir o download. Tente de novo '
                      'mais tarde.',
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.download),
            label: const Text('Baixar'),
          ),
        ],
      );
    },
  );
}
