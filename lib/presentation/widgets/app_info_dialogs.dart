import 'package:material_ui/material_ui.dart';

import '../../app_info.dart';
import '../../data/reminder_service.dart';
import '../rosary_controller.dart';

Future<void> showObjectiveDialog(BuildContext context) {
  return _simpleDialog(
    context,
    title: 'Objetivo',
    child: const Text(
      'Este aplicativo foi concebido com o intuito de auxiliar aqueles '
      'que desejam aprender a rezar, oferecendo um guia simples, sóbrio, '
      '100% gratuito e totalmente offline para a oração do Santo Terço, '
      'favorecendo o recolhimento e a meditação diária.\n\n'
      'Reúne o mistério do dia conforme o calendário, uma breve meditação '
      'de cada mistério, o acompanhamento sequencial das contas, a '
      'alternância entre português e latim (ou os dois juntos), leitura em '
      'voz alta e espaço para intenções pessoais.',
      style: TextStyle(height: 1.5),
    ),
  );
}

Future<void> showAboutAppDialog(BuildContext context) {
  return _simpleDialog(
    context,
    title: 'Sobre',
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _InfoRow(label: 'Aplicativo', value: AppInfo.appName),
        SizedBox(height: 10),
        _InfoRow(label: 'Data de criação', value: AppInfo.creationDate),
        SizedBox(height: 10),
        _InfoRow(label: 'Versão', value: AppInfo.appVersion),
        SizedBox(height: 10),
        _InfoRow(label: 'Data da revisão', value: AppInfo.revisionDate),
        SizedBox(height: 10),
        _InfoRow(label: 'Desenvolvedor', value: AppInfo.developer),
      ],
    ),
  );
}

/// Guia de primeiro uso, também acessível pelo menu "Como rezar".
Future<void> showHowToDialog(BuildContext context) {
  final theme = Theme.of(context);
  Widget step(String number, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 12,
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            number,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(height: 1.45))),
      ],
    ),
  );

  return _simpleDialog(
    context,
    title: 'Como rezar o Terço com o app',
    closeLabel: 'Começar',
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'O Terço é uma oração em que meditamos a vida de Jesus e de Maria '
          'em cinco mistérios, enquanto rezamos as contas.',
          style: TextStyle(height: 1.45),
        ),
        const SizedBox(height: 14),
        step('1', 'Escolha o idioma: português, latim ou os dois juntos.'),
        step(
          '2',
          'Os mistérios do dia já vêm marcados. Se quiser, toque em outro grupo para trocá-los.',
        ),
        step(
          '3',
          'Toque em "Rezar o Terço". A conta em destaque é a próxima: toque nela para ver a oração.',
        ),
        step(
          '4',
          'Reze a oração e toque em "Ok". A conta fica verde e o app indica a seguinte.',
        ),
        step(
          '5',
          'Comece pelo crucifixo, siga pela haste e percorra as cinco dezenas. Termine no entremeio, com a Salve Rainha.',
        ),
        const SizedBox(height: 4),
        Text(
          'Você pode tocar numa conta já rezada para reler a oração. O '
          'progresso fica salvo, mesmo se fechar o app.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}

Future<void> showIntentionsDialog(
  BuildContext context,
  RosaryController controller,
) async {
  final textController = TextEditingController(text: controller.intentions);
  final saved = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Minhas intenções'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Escreva pelo que você quer rezar. As intenções aparecem nas '
              'orações iniciais, junto ao Oferecimento, e ficam salvas só '
              'neste aparelho.',
              style: TextStyle(height: 1.4),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: textController,
              autofocus: true,
              minLines: 4,
              maxLines: 8,
              maxLength: 1000,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ex.: pela saúde da minha mãe; pela paz na família',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Salvar'),
        ),
      ],
    ),
  );
  if (saved == true) controller.setIntentions(textController.text);
  textController.dispose();
}

Future<void> showThemeDialog(
  BuildContext context,
  RosaryController controller,
) {
  const options = {
    ThemeMode.system: 'Igual ao aparelho',
    ThemeMode.light: 'Claro',
    ThemeMode.dark: 'Escuro',
  };
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => SimpleDialog(
      title: const Text('Aparência'),
      children: [
        RadioGroup<ThemeMode>(
          groupValue: controller.themeMode,
          onChanged: (mode) {
            if (mode != null) controller.setThemeMode(mode);
            Navigator.of(dialogContext).pop();
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final entry in options.entries)
                RadioListTile<ThemeMode>(
                  value: entry.key,
                  title: Text(entry.value),
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

Future<void> _simpleDialog(
  BuildContext context, {
  required String title,
  required Widget child,
  String closeLabel = 'Fechar',
}) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(child: child),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(closeLabel),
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
        Text(value, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

/// Liga, muda ou desliga o lembrete diário (só Android).
Future<void> showReminderDialog(
  BuildContext context,
  RosaryController controller,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final current = controller.reminderTime;
  final action = await showDialog<String>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Lembrete diário'),
      content: Text(
        current == null
            ? 'Receba uma notificação todos os dias, no horário que escolher, '
                  'para lembrar de rezar o terço.'
            : 'O lembrete está ligado para as $current.',
        style: const TextStyle(height: 1.4),
      ),
      actions: [
        if (current != null)
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop('off'),
            child: const Text('Desligar'),
          ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop('pick'),
          child: Text(current == null ? 'Escolher horário' : 'Mudar horário'),
        ),
      ],
    ),
  );

  if (action == 'off') {
    await ReminderService.cancel();
    controller.setReminderTime(null);
    messenger.showSnackBar(
      const SnackBar(content: Text('Lembrete desligado.')),
    );
    return;
  }
  if (action != 'pick' || !context.mounted) return;

  final parts = (current ?? '20:00').split(':');
  final picked = await showTimePicker(
    context: context,
    helpText: 'Horário do lembrete',
    initialTime: TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 20,
      minute: int.tryParse(parts[1]) ?? 0,
    ),
  );
  if (picked == null) return;

  final ok = await ReminderService.scheduleDaily(picked.hour, picked.minute);
  if (!ok) {
    messenger.showSnackBar(
      const SnackBar(
        content: Text(
          'Sem permissão para notificações. Libere nas configurações do aparelho.',
        ),
      ),
    );
    return;
  }
  final label =
      '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
  controller.setReminderTime(label);
  messenger.showSnackBar(
    SnackBar(content: Text('Lembrete diário ligado para as $label.')),
  );
}
