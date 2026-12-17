import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/standalone.dart';

/// Só no iPhone/iPad, pelo navegador e ainda não instalado na Tela de Início.
bool shouldShowInstallHint() =>
    kIsWeb &&
    defaultTargetPlatform == TargetPlatform.iOS &&
    !isRunningStandalone();

/// Orienta quem abriu o site no Safari a instalá-lo na Tela de Início, onde
/// ele funciona sem internet e o progresso não é apagado pelo Safari.
class InstallHintCard extends StatelessWidget {
  final VoidCallback onDismiss;

  const InstallHintCard({super.key, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.tertiaryContainer,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 4, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(
                Icons.add_to_home_screen,
                color: theme.colorScheme.onTertiaryContainer,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Instale o app no seu iPhone: toque em Compartilhar '
                '(o quadrado com a seta) e depois em "Adicionar à Tela de '
                'Início". Assim ele funciona sem internet e não perde seu '
                'progresso.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onTertiaryContainer,
                  height: 1.4,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Dispensar',
              onPressed: onDismiss,
              icon: const Icon(Icons.close, size: 20),
              color: theme.colorScheme.onTertiaryContainer,
            ),
          ],
        ),
      ),
    );
  }
}
