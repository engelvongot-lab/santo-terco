import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../data/prayer_repository.dart';
import '../../domain/rosary_models.dart';

class PrayerPanel extends StatefulWidget {
  final PrayerDisplay display;
  final PrayerLanguage language;
  final double fontSize;
  final VoidCallback onConfirmOk;
  final VoidCallback onClose;
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;

  const PrayerPanel({
    super.key,
    required this.display,
    required this.language,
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

    final buffer = StringBuffer();
    for (final section in widget.display.sections) {
      buffer.writeln(section.title);
      buffer.writeln(section.body);
      buffer.writeln();
    }
    if (_showOptional && widget.display.optionalSection != null) {
      buffer.writeln(widget.display.optionalSection!.title);
      buffer.writeln(widget.display.optionalSection!.body);
    }

    final locale = widget.language == PrayerLanguage.ptBr ? 'pt-BR' : 'it-IT';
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

  Widget _buildSection(ThemeData theme, PrayerSection section) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          if (section.notePt != null) ...[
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
              fontSize: widget.fontSize,
              height: 1.65,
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
                    widget.display.headerPt,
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ...widget.display.sections.map(
                    (section) => _buildSection(theme, section),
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
                      _buildSection(theme, optional),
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
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text(
                      'Ok',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}