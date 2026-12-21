import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

import '../../platform/standalone.dart';

import '../../data/reminder_service.dart';
import '../../data/update_checker.dart';
import '../widgets/app_info_dialogs.dart';
import '../widgets/install_hint.dart';
import '../widgets/streak_banner.dart';
import '../widgets/update_dialog.dart';
import '../../data/prayer_repository.dart';
import '../../domain/rosary_models.dart';
import '../rosary_controller.dart';
import 'rosary_screen.dart';

class HomeScreen extends StatefulWidget {
  final RosaryController controller;

  const HomeScreen({super.key, required this.controller});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  RosaryController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      if (!controller.onboardingSeen) {
        controller.markOnboardingSeen();
        await showHowToDialog(context);
      }
      await _checkForUpdate();
    });
  }

  /// Ao abrir o app (Android e Windows), avisa se há uma versão nova.
  Future<void> _checkForUpdate() async {
    final update = await UpdateChecker.check();
    if (update == null || !mounted) return;
    await showUpdateDialog(context, update);
  }

  String _weekdayLabelPt(int weekday) {
    const names = [
      'Segunda-feira',
      'Terça-feira',
      'Quarta-feira',
      'Quinta-feira',
      'Sexta-feira',
      'Sábado',
      'Domingo',
    ];
    return names[(weekday - 1).clamp(0, 6)];
  }

  void _openRosary(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RosaryScreen(controller: controller),
      ),
    );
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reiniciar o terço?'),
        content: const Text(
          'Todas as contas marcadas como concluídas serão limpas.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reiniciar'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      controller.resetRosary();
    }
  }

  void _openGroupDetails(BuildContext context, MysteryGroup group) {
    final items = PrayerRepository.mysteries[group]!;
    final isToday = group == controller.todayGroup;
    final isSelected = group == controller.selectedGroup;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          group.labelPt,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (isToday)
                        Chip(
                          label: const Text('Hoje'),
                          backgroundColor: theme.colorScheme.primaryContainer,
                          side: BorderSide.none,
                          visualDensity: VisualDensity.compact,
                        ),
                    ],
                  ),
                  if (controller.language != PrayerLanguage.ptBr) ...[
                    const SizedBox(height: 2),
                    Text(
                      group.labelLa,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            group.daysDescriptionPt,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              '${item.number}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.titlePt,
                                  style: theme.textTheme.bodyLarge,
                                ),
                                if (controller.language != PrayerLanguage.ptBr)
                                  Text(
                                    item.titleLa,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        child: const Text('Fechar'),
                      ),
                      const SizedBox(width: 8),
                      if (!isSelected)
                        FilledButton.icon(
                          onPressed: () {
                            controller.setMysteryGroup(group);
                            Navigator.of(sheetContext).pop();
                          },
                          icon: const Icon(Icons.check),
                          label: const Text('Escolher estes mistérios'),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final todayName = _weekdayLabelPt(DateTime.now().weekday);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final hasProgress = controller.hasProgress;

        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: IgnorePointer(
                  child: Image.asset(
                    'assets/images/santa_maria_maggiore.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    opacity: const AlwaysStoppedAnimation(0.12),
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Column(
                      children: [
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (!controller.installHintDismissed &&
                                    shouldShowInstallHint())
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: InstallHintCard(
                                      onDismiss: controller.dismissInstallHint,
                                    ),
                                  ),
                                // Dias seguidos rezando o terço
                                // (o espaço em cima deixa livre o botão do menu)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    top: 28,
                                    bottom: 16,
                                  ),
                                  child: StreakBanner(
                                    days: controller.streakDays,
                                    prayedToday: controller.prayedToday,
                                    best: controller.streak.best,
                                  ),
                                ),
                                // Cabeçalho da Tela Inicial
                                Text(
                                  'SANTO TERÇO',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineLarge
                                      ?.copyWith(
                                        fontSize: 34,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.5,
                                        color: theme.colorScheme.primary,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$todayName • ${controller.todayGroup.labelPt}',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                const SizedBox(height: 22),

                                // Seletor de idioma das orações
                                Text(
                                  'Idioma das orações',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SegmentedButton<PrayerLanguage>(
                                  showSelectedIcon: false,
                                  segments: const [
                                    ButtonSegment(
                                      value: PrayerLanguage.ptBr,
                                      label: Text('Português'),
                                      tooltip: 'Orações em português do Brasil',
                                    ),
                                    ButtonSegment(
                                      value: PrayerLanguage.la,
                                      label: Text('Latim'),
                                      tooltip: 'Orações em latim',
                                    ),
                                    ButtonSegment(
                                      value: PrayerLanguage.both,
                                      label: Text('Latim + PT'),
                                      tooltip: 'Latim com a tradução em português, para aprender',
                                    ),
                                  ],
                                  selected: {controller.language},
                                  onSelectionChanged: (selection) {
                                    controller.setLanguage(selection.first);
                                  },
                                ),

                                const SizedBox(height: 24),

                                // Lista dos 4 grupos de mistérios
                                Text(
                                  'Mistérios do Terço',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Toque em qualquer grupo para ver os 5 mistérios e os dias em que são rezados.',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 10),

                                ...MysteryGroup.values.map((group) {
                                  final isToday =
                                      group == controller.todayGroup;
                                  final isSelected =
                                      group == controller.selectedGroup;

                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: Material(
                                      color: isSelected
                                          ? theme.colorScheme.primaryContainer
                                                .withValues(alpha: 0.85)
                                          : theme.colorScheme.surface
                                                .withValues(alpha: 0.82),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                        side: BorderSide(
                                          color: isSelected
                                              ? theme.colorScheme.primary
                                              : theme
                                                    .colorScheme
                                                    .outlineVariant,
                                          width: isSelected ? 1.6 : 1.0,
                                        ),
                                      ),
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(14),
                                        onTap: () =>
                                            _openGroupDetails(context, group),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 14,
                                          ),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Flexible(
                                                          child: Text(
                                                            group.labelPt,
                                                            style: theme
                                                                .textTheme
                                                                .titleMedium
                                                                ?.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                ),
                                                          ),
                                                        ),
                                                        if (isToday) ...[
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          Container(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 2,
                                                                ),
                                                            decoration: BoxDecoration(
                                                              color: theme
                                                                  .colorScheme
                                                                  .primary,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    10,
                                                                  ),
                                                            ),
                                                            child: Text(
                                                              'Hoje',
                                                              style: TextStyle(
                                                                fontSize: 11,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: theme
                                                                    .colorScheme
                                                                    .onPrimary,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ],
                                                    ),
                                                    const SizedBox(height: 3),
                                                    Text(
                                                      group.daysDescriptionPt,
                                                      style: theme
                                                          .textTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: theme
                                                                .colorScheme
                                                                .onSurfaceVariant,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Icon(
                                                isSelected
                                                    ? Icons.check_circle
                                                    : Icons.chevron_right,
                                                color: isSelected
                                                    ? theme.colorScheme.primary
                                                    : theme
                                                          .colorScheme
                                                          .onSurfaceVariant,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),

                        // Rodapé fixo com ação principal
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              FilledButton.icon(
                                style: FilledButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                ),
                                onPressed: () => _openRosary(context),
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: Text(
                                  controller.isFinished
                                      ? 'Terço concluído! Rever orações'
                                      : hasProgress
                                      ? 'Continuar o Terço (${controller.completedBeads.length}/${controller.nodes.length})'
                                      : 'Rezar o Terço',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (hasProgress) ...[
                                const SizedBox(height: 8),
                                TextButton.icon(
                                  onPressed: () => _confirmReset(context),
                                  icon: const Icon(Icons.refresh, size: 18),
                                  label: Text(
                                    controller.isFinished
                                        ? 'Rezar outro terço'
                                        : 'Recomeçar este terço',
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Menu dos três pontinhos no canto superior direito
              Positioned(
                top: 4,
                right: 4,
                child: SafeArea(
                  child: PopupMenuButton<String>(
                    tooltip: 'Mais opções',
                    icon: Icon(
                      Icons.more_vert,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    onSelected: (value) {
                      switch (value) {
                        case 'como':
                          showHowToDialog(context);
                        case 'intencoes':
                          showIntentionsDialog(context, controller);
                        case 'aparencia':
                          showThemeDialog(context, controller);
                        case 'lembrete':
                          showReminderDialog(context, controller);
                        case 'baixar':
                          openInstallPage();
                        case 'objetivo':
                          showObjectiveDialog(context);
                        case 'sobre':
                          showAboutAppDialog(context);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem<String>(
                        value: 'como',
                        child: ListTile(
                          leading: Icon(Icons.help_outline),
                          title: Text('Como rezar'),
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'intencoes',
                        child: ListTile(
                          leading: Icon(Icons.edit_note),
                          title: Text('Minhas intenções'),
                        ),
                      ),
                      const PopupMenuItem<String>(
                        value: 'aparencia',
                        child: ListTile(
                          leading: Icon(Icons.dark_mode_outlined),
                          title: Text('Aparência'),
                        ),
                      ),
                      if (ReminderService.isSupported)
                        PopupMenuItem<String>(
                          value: 'lembrete',
                          child: ListTile(
                            leading: const Icon(Icons.notifications_outlined),
                            title: const Text('Lembrete diário'),
                            subtitle: controller.reminderTime == null
                                ? null
                                : Text('Às ${controller.reminderTime}'),
                          ),
                        ),
                      if (kIsWeb)
                        const PopupMenuItem<String>(
                          value: 'baixar',
                          child: ListTile(
                            leading: Icon(Icons.download_outlined),
                            title: Text('Instalar / baixar o app'),
                          ),
                        ),
                      const PopupMenuDivider(),
                      const PopupMenuItem<String>(
                        value: 'objetivo',
                        child: Text('Objetivo'),
                      ),
                      const PopupMenuItem<String>(
                        value: 'sobre',
                        child: Text('Sobre'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
