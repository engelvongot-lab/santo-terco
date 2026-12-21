import 'package:material_ui/material_ui.dart';

/// Quadro da tela inicial com os dias seguidos em que o terço foi rezado
/// por completo.
class StreakBanner extends StatelessWidget {
  /// Dias seguidos que valem hoje (zero se ainda não começou ou se perdeu).
  final int days;

  /// O terço de hoje já foi concluído.
  final bool prayedToday;

  /// Maior sequência já alcançada.
  final int best;

  const StreakBanner({
    super.key,
    required this.days,
    required this.prayedToday,
    required this.best,
  });

  static String daysLabel(int days) =>
      days == 1 ? '1 dia seguido' : '$days dias seguidos';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final active = days > 0;

    final String title;
    final String message;
    if (!active) {
      title = 'Dias seguidos: 0';
      message = best > 0
          ? 'A sequência recomeçou. Reze hoje o terço completo para começar de novo.'
          : 'Reze hoje o terço completo para começar sua sequência de dias.';
    } else if (prayedToday) {
      title = daysLabel(days);
      message = 'Terço de hoje rezado. Até amanhã!';
    } else {
      title = daysLabel(days);
      message = 'Reze hoje o terço completo para não perder a sequência.';
    }
    final showBest = best > days && best > 1;

    // Tom dourado, como o terço do ícone do app.
    final dark = theme.brightness == Brightness.dark;
    final gold = dark ? const Color(0xFFE9B949) : const Color(0xFF9A6A00);
    final background = active
        ? (dark ? const Color(0xFF3A2E12) : const Color(0xFFFFF3D1)).withValues(
            alpha: 0.92,
          )
        : scheme.surface.withValues(alpha: 0.82);
    final foreground = active
        ? (dark ? const Color(0xFFFFF3D1) : const Color(0xFF4A3300))
        : scheme.onSurface;

    return Semantics(
      container: true,
      label:
          '$title. $message${showBest ? ' Seu recorde: ${daysLabel(best)}.' : ''}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? gold : scheme.outlineVariant),
        ),
        child: Row(
          children: [
            Icon(
              prayedToday ? Icons.check_circle : Icons.local_fire_department,
              size: 36,
              color: active ? gold : scheme.onSurfaceVariant,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: foreground,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: foreground,
                    ),
                  ),
                  if (showBest) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Seu recorde: ${daysLabel(best)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
