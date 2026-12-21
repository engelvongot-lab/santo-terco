/// Sequência de dias seguidos em que o terço foi rezado por completo.
///
/// Só guarda o necessário: quantos dias seguidos, o último dia em que o terço
/// foi concluído e o recorde. Os dias são comparados pela data local do
/// aparelho (sem horas), então rezar às 23h e no dia seguinte às 6h conta
/// como dois dias seguidos.
class PrayerStreak {
  /// Dias seguidos da sequência atual (o valor guardado, antes de conferir
  /// se a sequência foi interrompida).
  final int count;

  /// Último dia em que um terço foi concluído, ou null se nunca foi.
  final DateTime? lastDay;

  /// Maior sequência já alcançada.
  final int best;

  const PrayerStreak({this.count = 0, this.lastDay, this.best = 0});

  static const empty = PrayerStreak();

  /// Data sem horas, para comparar só o dia.
  static DateTime dayOf(DateTime moment) =>
      DateTime(moment.year, moment.month, moment.day);

  /// Diferença em dias de calendário (à prova de horário de verão).
  static int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
    to.year,
    to.month,
    to.day,
  ).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

  /// O terço de hoje já foi concluído?
  bool prayedToday(DateTime now) =>
      lastDay != null && _daysBetween(lastDay!, now) == 0;

  /// Dias seguidos que valem hoje. Se ontem não foi concluído nenhum terço
  /// (e hoje também não), a sequência foi perdida e volta a zero.
  int currentCount(DateTime now) {
    if (lastDay == null) return 0;
    final gap = _daysBetween(lastDay!, now);
    return (gap == 0 || gap == 1) ? count : 0;
  }

  /// Registra um terço concluído em [now]. Concluir mais de um terço no mesmo
  /// dia não aumenta a contagem.
  PrayerStreak registerCompletion(DateTime now) {
    final today = dayOf(now);
    if (lastDay != null) {
      final gap = _daysBetween(lastDay!, today);
      if (gap == 0) return this; // já contado hoje
      if (gap < 0) return this; // relógio do aparelho voltou no tempo
    }
    final newCount = currentCount(today) + 1;
    return PrayerStreak(
      count: newCount,
      lastDay: today,
      best: newCount > best ? newCount : best,
    );
  }
}
