import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../data/prayer_repository.dart';
import '../../domain/rosary_models.dart';
import '../rosary_controller.dart';
import '../widgets/prayer_panel.dart';
import '../widgets/rosary_canvas.dart';

class RosaryScreen extends StatefulWidget {
  final RosaryController controller;

  const RosaryScreen({super.key, required this.controller});

  @override
  State<RosaryScreen> createState() => _RosaryScreenState();
}

class _RosaryScreenState extends State<RosaryScreen> {
  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final activeNode = controller.activeNode;
        final bilingual = controller.language == PrayerLanguage.both;
        PrayerDisplay? displayIn(PrayerLanguage lang) => activeNode == null
            ? null
            : PrayerRepository.getPrayerForNode(
                node: activeNode,
                group: controller.selectedGroup,
                lang: lang,
                intentions: controller.intentions,
              );
        final prayerDisplay = displayIn(
          bilingual ? PrayerLanguage.la : controller.language,
        );
        final translation = bilingual ? displayIn(PrayerLanguage.ptBr) : null;
        final isReview =
            activeNode != null && controller.isReviewing(activeNode.index);

        final shortGroup = controller.selectedGroup.labelPt.replaceFirst(
          'Mistérios ',
          '',
        );

        return CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.enter): () {
              if (!controller.isReading) return;
              if (controller.isReviewing(controller.activeBeadIndex!)) {
                controller.closeWithoutCompleting();
              } else {
                controller.confirmPrayer();
              }
            },
            const SingleActivator(LogicalKeyboardKey.escape): () {
              if (controller.isReading) {
                controller.closeWithoutCompleting();
              } else {
                Navigator.of(context).maybePop();
              }
            },
          },
          child: Focus(
            autofocus: true,
            child: Scaffold(
              body: Stack(
                children: [
                  // Plano de fundo esmaecido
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

                  // Área principal do terço + painel de oração animado
                  SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 800;
                        final targetRosaryRatio = isWide ? 0.36 : 0.28;

                        final rosaryWidget = Stack(
                          children: [
                            Positioned.fill(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  top: 8,
                                  bottom: 8,
                                ),
                                child: RosaryCanvas(
                                  nodes: controller.nodes,
                                  activeBeadIndex: controller.activeBeadIndex,
                                  completedBeads: Set.unmodifiable(
                                    controller.completedBeads,
                                  ),
                                  suggestedNextIndex:
                                      controller.suggestedNextIndex,
                                  onBeadTap: controller.selectBead,
                                ),
                              ),
                            ),

                            // Botão discreto de voltar para o menu
                            Positioned(
                              top: 6,
                              left: 8,
                              child: Material(
                                color: theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.78),
                                shape: const CircleBorder(),
                                child: IconButton(
                                  tooltip: 'Voltar ao menu',
                                  icon: const Icon(Icons.arrow_back),
                                  onPressed: () {
                                    controller.closeWithoutCompleting();
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ),
                            ),

                            // Selo discreto com mistério ativo e progresso
                            Positioned(
                              top: 12,
                              right: 12,
                              child: IgnorePointer(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme
                                        .colorScheme
                                        .surfaceContainerHighest
                                        .withValues(alpha: 0.78),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    '$shortGroup • ${controller.completedBeads.length}/${controller.nodes.length}',
                                    style: theme.textTheme.labelMedium
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );

                        final prayerWidget = prayerDisplay == null
                            ? const SizedBox.shrink()
                            : PrayerPanel(
                                display: prayerDisplay,
                                translation: translation,
                                language: controller.language,
                                isReview: isReview,
                                fontSize: controller.fontSize,
                                onConfirmOk: isReview
                                    ? controller.closeWithoutCompleting
                                    : controller.confirmPrayer,
                                onClose: controller.closeWithoutCompleting,
                                onIncreaseFont: controller.increaseFont,
                                onDecreaseFont: controller.decreaseFont,
                              );

                        return TweenAnimationBuilder<double>(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOutCubic,
                          tween: Tween<double>(
                            end: controller.isReading ? 1.0 : 0.0,
                          ),
                          builder: (context, progress, _) {
                            final currentRatio =
                                1.0 - (1.0 - targetRosaryRatio) * progress;

                            if (isWide) {
                              final rosaryW =
                                  constraints.maxWidth * currentRatio;
                              final readerW = constraints.maxWidth - rosaryW;
                              final fullReaderW =
                                  constraints.maxWidth *
                                  (1.0 - targetRosaryRatio);

                              return Row(
                                children: [
                                  SizedBox(width: rosaryW, child: rosaryWidget),
                                  if (progress > 0.01)
                                    SizedBox(
                                      width: readerW,
                                      height: constraints.maxHeight,
                                      child: ClipRect(
                                        child: OverflowBox(
                                          alignment: Alignment.topLeft,
                                          minWidth: fullReaderW,
                                          maxWidth: fullReaderW,
                                          minHeight: constraints.maxHeight,
                                          maxHeight: constraints.maxHeight,
                                          child: Opacity(
                                            opacity: progress,
                                            child: prayerWidget,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            } else {
                              final rosaryH =
                                  constraints.maxHeight * currentRatio;
                              final readerH = constraints.maxHeight - rosaryH;
                              final fullReaderH =
                                  constraints.maxHeight *
                                  (1.0 - targetRosaryRatio);

                              return Column(
                                children: [
                                  SizedBox(
                                    height: rosaryH,
                                    child: rosaryWidget,
                                  ),
                                  if (progress > 0.01)
                                    SizedBox(
                                      width: constraints.maxWidth,
                                      height: readerH,
                                      child: ClipRect(
                                        child: OverflowBox(
                                          alignment: Alignment.topCenter,
                                          minWidth: constraints.maxWidth,
                                          maxWidth: constraints.maxWidth,
                                          minHeight: fullReaderH,
                                          maxHeight: fullReaderH,
                                          child: Opacity(
                                            opacity: progress,
                                            child: prayerWidget,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
