import 'package:flutter/material.dart';

Future<void> showObjectiveDialog(BuildContext context) {
  final theme = Theme.of(context);

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Objetivo'),
      content: const SingleChildScrollView(
        child: Text(
          'Este aplicativo foi concebido com o intuito de auxiliar àqueles '
          'que desejam aprender a rezar e, para oferecer um guia simples, sóbrio, '
          '100% gratuito e totalmente offline para a oração do Santo Terço, '
          'favorecendo o recolhimento e a meditação diária.\n\n'
          'Reúne o mistério do dia conforme o calendário, o acompanhamento '
          'sequencial das contas, a alternância entre português e latim, '
          'leitura em voz alta e espaço para intenções pessoais.',
          style: TextStyle(height: 1.5),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(
            'Fechar',
            style: TextStyle(color: theme.colorScheme.primary),
          ),
        ),
      ],
    ),
  );
}

Future<void> showAboutAppDialog(BuildContext context) {
  final theme = Theme.of(context);

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Sobre'),
      content: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _InfoRow(label: 'Aplicativo', value: 'Santo Terço'),
            SizedBox(height: 10),
            _InfoRow(label: 'Desenvolvedor', value: 'Kleber O Messias'),
            SizedBox(height: 10),
            _InfoRow(label: 'Organização', value: 'KOMess'),
            SizedBox(height: 10),
            _InfoRow(label: 'Contato', value: 'engelvongot@gmail.com'),
            SizedBox(height: 10),
            _InfoRow(label: 'Versão', value: '1.0.1'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(
            'Fechar',
            style: TextStyle(color: theme.colorScheme.primary),
          ),
        ),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.bodyMedium,
        ),
      ],
    );
  }
}