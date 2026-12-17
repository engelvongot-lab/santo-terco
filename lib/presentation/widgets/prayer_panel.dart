import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../data/prayer_repository.dart';
import '../../domain/rosary_models.dart';

class PrayerPanel extends StatefulWidget {
  /// Orações no idioma principal (no modo bilíngue, o latim).
  final PrayerDisplay display;

  /// Tradução em português, exibida junto no modo bilíngue.
  final PrayerDisplay? translation;
  final PrayerLanguage language;

  /// Conta já rezada aberta só para releitura.
  final bool isReview;
  final double fontSize;
  final VoidCallback onConfirmOk;
  final VoidCallback onClose;
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;

  const PrayerPanel({
    super.key,
    required this.display,
    this.translation,
    required this.language,
    this.isReview = false,
    required this.fontSize,
    required this.onConfirmOk,
    required this.onClose,
    required this.onIncreaseFont,
    required this.onDecreaseFont,
  });

  @override
  State<PrayerPanel> createState() => _PrayerPanelState();
}

class _PrayerPanelState extends State<PrayerPanel> {
  final FlutterTts _tts = FlutterTts();
  bool _showOptional = false;
  bool _isSpeaking = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    _tts.setCompletionHandler(() {
      if (mounted) setState(() => _isSpeaking = false);
    });
    _tts.setCancelHandler(() {
      if (mounted) setState(() => _isSpeaking = false);
    });
    _tts.setErrorHandler((_) {
      if (mounted) setState(() => _isSpeaking = false);
    });
  }

  Future<void> _stopSpeaking() async {
    if (_isSpeaking) {
      await _tts.stop();
      if (mounted) setState(() => _isSpeaking = false);
    }
  }

  Future<void> _toggleSpeak() async {
    if (_isSpeaking) {
      await _stopSpeaking();
      return;
    }

    // Remove marcas que não devem ser lidas, como a cruz do Sinal da Cruz.
    String clean(String text) => text.replaceAll('(✝)', '');
    final readsPortuguese = widget.language == PrayerLanguage.ptBr;

    final buffer = StringBuffer();
    for (final section in widget.display.sections) {
      // Orientações em português não são lidas com a voz do latim.
      if (section.isGuide && !readsPortuguese) continue;
      buffer.writeln(section.title);
      buffer.writeln(clean(section.body));
      buffer.writeln();
    }
    if (_showOptional && widget.display.optionalSection != null) {
      buffer.writeln(widget.display.optionalSection!.title);
      buffer.writeln(clean(widget.display.optionalSection!.body));
    }

    // Não existe voz em latim; a italiana é a que pronuncia melhor.
    final locale = readsPortuguese ? 'pt-BR' : 'it-IT';
    await _tts.setLanguage(locale);
    await _tts.setSpeechRate(0.46); // Ritmo calmo para oração
    await _tts.setPitch(1.0);

    if (mounted) setState(() => _isSpeaking = true);
    await _tts.speak(buffer.toString());
  }

  @override
  void didUpdateWidget(covariant PrayerPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.display.headerPt != widget.display.headerPt ||
        oldWidget.language != widget.language) {
      _stopSpeaking();
    }
    if (oldWidget.display.headerPt != widget.display.headerPt) {
      _showOptional = false;
    }
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  /// Meditações e intenções: um quadro discreto, sempre em português.
  Widget _buildGuide(ThemeData theme, PrayerSection section) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
          const SizedBox(height: 6),
          SelectableText(
            section.body,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: widget.fontSize * 0.85,
              height: 1.55,
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }

  /// Uma seção; no modo bilíngue, o latim com o português ao lado (telas
  /// largas) ou logo abaixo (celular).
  Widget _buildEntry(
    ThemeData theme,
    PrayerSection section,
    PrayerSection? translation,
    bool wide,
  ) {
    if (section.isGuide) return _buildGuide(theme, section);
    if (translation == null) return _buildSection(theme, section);

    final translated = _buildSection(theme, translation, secondary: true);
    if (wide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _buildSection(theme, section)),
          const SizedBox(width: 20),
          Expanded(child: translated),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildSection(theme, section, bottom: 10),
        Container(
          padding: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: theme.colorScheme.outlineVariant,
                width: 3,
              ),
            ),
          ),
          child: translated,
        ),
      ],
    );
  }

  Widget _buildSection(
    ThemeData theme,
    PrayerSection section, {
    bool secondary = false,
    double bottom = 22,
  }) {
    final muted = theme.colorScheme.onSurfaceVariant;
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: secondary ? muted : null,
            ),
          ),
          if (section.notePt != null &&
              !secondary &&
              widget.translation == null) ...[
            const SizedBox(height: 2),
            Text(
              section.notePt!,
              style: theme.textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 8),
          SelectableText(
            section.body,
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: secondary ? widget.fontSize * 0.9 : widget.fontSize,
              height: 1.65,
              fontStyle: secondary ? FontStyle.italic : null,
              color: secondary ? muted : null,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final optional = widget.display.optionalSection;
    final translation = widget.translation;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.84),
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
          left: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        children: [
          // Cabeçalho sempre em PT-BR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.55,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.isReview
                        ? '${widget.display.headerPt} (já rezada)'
                        : widget.display.headerPt,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: _isSpeaking ? 'Parar leitura' : 'Ouvir oração',
                  onPressed: _toggleSpeak,
                  icon: Icon(
                    _isSpeaking
                        ? Icons.stop_circle_outlined
                        : Icons.volume_up_outlined,
                    size: 22,
                    color: _isSpeaking ? theme.colorScheme.primary : null,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  tooltip: 'Diminuir fonte',
                  onPressed: widget.onDecreaseFont,
                  icon: const Icon(Icons.text_decrease, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  tooltip: 'Aumentar fonte',
                  onPressed: widget.onIncreaseFont,
                  icon: const Icon(Icons.text_increase, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  tooltip: 'Fechar sem concluir',
                  onPressed: () {
                    _stopSpeaking();
                    widget.onClose();
                  },
                  icon: const Icon(Icons.close, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),

          // Corpo da oração na íntegra + botão opcional da Ladainha + botão "Ok"
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 640;
                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (int i = 0; i < widget.display.sections.length; i++)
                        _buildEntry(
                          theme,
                          // Orientações saem sempre do português.
                          widget.display.sections[i].isGuide &&
                                  translation != null
                              ? translation.sections[i]
                              : widget.display.sections[i],
                          translation?.sections[i],
                          wide,
                        ),

                      // Botão opcional (Ladainha) acima do "Ok"
                      if (optional != null) ...[
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          onPressed: () {
                            setState(() {
                              _showOptional = !_showOptional;
                            });
                          },
                          icon: Icon(
                            _showOptional
                                ? Icons.expand_less
                                : Icons.menu_book_outlined,
                          ),
                          label: Text(
                            widget.display.optionalButtonLabelPt ??
                                'Oração opcional',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (_showOptional) ...[
                          const SizedBox(height: 18),
                          _buildEntry(
                            theme,
                            optional,
                            translation?.optionalSection,
                            wide,
                          ),
                        ],
                        const SizedBox(height: 12),
                      ],

                      const Divider(height: 24),
                      const SizedBox(height: 4),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          _stopSpeaking();
                          HapticFeedback.mediumImpact();
                          widget.onConfirmOk();
                        },
                        icon: Icon(
                          widget.isReview
                              ? Icons.arrow_back
                              : Icons.check_circle_outline,
                        ),
                        label: Text(
                          widget.isReview ? 'Voltar ao terço' : 'Ok',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
