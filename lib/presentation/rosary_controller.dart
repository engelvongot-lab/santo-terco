import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../data/settings_store.dart';
import '../domain/prayer_streak.dart';
import '../domain/rosary_models.dart';

class RosaryController extends ChangeNotifier {
  static const double defaultFontSize = 20.0;
  static const double minFontSize = 14.0;
  static const double maxFontSize = 34.0;

  final SettingsStore _store;
  final List<RosaryNode> nodes = RosaryBuilder.buildNodes();
  final MysteryGroup todayGroup;

  /// Relógio usado para a sequência de dias (trocável nos testes).
  final DateTime Function() _clock;

  late MysteryGroup selectedGroup;
  PrayerLanguage language = PrayerLanguage.ptBr;
  double fontSize = defaultFontSize;
  ThemeMode themeMode = ThemeMode.system;
  String intentions = '';

  /// Horário do lembrete diário ("HH:MM"), ou null se desligado.
  String? reminderTime;

  int? activeBeadIndex; // null = terço em tamanho original
  final Set<int> completedBeads = {}; // contas confirmadas com "Ok"

  /// Dias seguidos em que o terço foi rezado por completo.
  PrayerStreak streak = PrayerStreak.empty;

  RosaryController(this._store, {DateTime? now, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      todayGroup = MysteryGroup.forDate(now ?? (clock ?? DateTime.now)()) {
    selectedGroup = todayGroup;
    _restore();
  }

  void _restore() {
    language =
        PrayerLanguage.values.asNameMap()[_store.language] ??
        PrayerLanguage.ptBr;
    fontSize = (_store.fontSize ?? defaultFontSize)
        .clamp(minFontSize, maxFontSize)
        .toDouble();
    themeMode =
        ThemeMode.values.asNameMap()[_store.themeMode] ?? ThemeMode.system;
    intentions = _store.intentions;
    reminderTime = _store.reminderTime;
    streak = _store.streak;

    final saved = _store.completedBeads
        .where((i) => i >= 0 && i < nodes.length)
        .toSet();
    completedBeads.addAll(saved);

    // Um terço em andamento continua com os mistérios em que foi começado;
    // um terço novo começa com os mistérios do dia.
    if (saved.isNotEmpty) {
      selectedGroup =
          MysteryGroup.values.asNameMap()[_store.mysteryGroup] ?? todayGroup;
    }
  }

  bool get isReading => activeBeadIndex != null;
  bool get hasProgress => completedBeads.isNotEmpty;
  bool get isFinished => completedBeads.length == nodes.length;

  /// Dias seguidos que valem agora (zero se a sequência foi perdida).
  int get streakDays => streak.currentCount(_clock());

  /// O terço de hoje já foi rezado por completo?
  bool get prayedToday => streak.prayedToday(_clock());

  RosaryNode? get activeNode =>
      activeBeadIndex != null ? nodes[activeBeadIndex!] : null;

  /// Próxima conta a rezar (a primeira ainda não concluída).
  int? get suggestedNextIndex {
    for (int i = 0; i < nodes.length; i++) {
      if (!completedBeads.contains(i)) return i;
    }
    return null;
  }

  /// Contas já rezadas podem ser abertas de novo para releitura;
  /// das não rezadas, só a próxima da sequência.
  bool canSelectBead(int index) {
    if (index < 0 || index >= nodes.length) return false;
    return completedBeads.contains(index) || index == suggestedNextIndex;
  }

  bool isReviewing(int index) => completedBeads.contains(index);

  void selectBead(int index) {
    if (!canSelectBead(index)) return;
    activeBeadIndex = index;
    notifyListeners();
  }

  void confirmPrayer() {
    if (activeBeadIndex == null) return;
    final wasFinished = isFinished;
    completedBeads.add(activeBeadIndex!);
    activeBeadIndex = null; // devolve o terço ao tamanho original
    _saveProgress();
    if (!wasFinished && isFinished) {
      streak = streak.registerCompletion(_clock());
      _store.streak = streak;
    }
    notifyListeners();
  }

  void closeWithoutCompleting() {
    activeBeadIndex = null;
    notifyListeners();
  }

  void setLanguage(PrayerLanguage newLanguage) {
    if (language == newLanguage) return;
    language = newLanguage;
    _store.language = newLanguage.name;
    notifyListeners();
  }

  void setMysteryGroup(MysteryGroup group) {
    if (selectedGroup == group) return;
    selectedGroup = group;
    _saveProgress();
    notifyListeners();
  }

  void setFontSize(double value) {
    final clamped = value.clamp(minFontSize, maxFontSize).toDouble();
    if (clamped == fontSize) return;
    fontSize = clamped;
    _store.fontSize = clamped;
    notifyListeners();
  }

  void increaseFont() => setFontSize(fontSize + 2);
  void decreaseFont() => setFontSize(fontSize - 2);

  void setThemeMode(ThemeMode mode) {
    if (themeMode == mode) return;
    themeMode = mode;
    _store.themeMode = mode.name;
    notifyListeners();
  }

  void setIntentions(String value) {
    intentions = value.trim();
    _store.intentions = intentions;
    notifyListeners();
  }

  void setReminderTime(String? value) {
    reminderTime = value;
    _store.reminderTime = value;
    notifyListeners();
  }

  bool get onboardingSeen => _store.onboardingSeen;
  void markOnboardingSeen() => _store.onboardingSeen = true;

  bool get installHintDismissed => _store.installHintDismissed;
  void dismissInstallHint() {
    _store.installHintDismissed = true;
    notifyListeners();
  }

  void resetRosary() {
    activeBeadIndex = null;
    completedBeads.clear();
    selectedGroup = todayGroup;
    _saveProgress();
    notifyListeners();
  }

  void _saveProgress() {
    _store.completedBeads = completedBeads;
    _store.mysteryGroup = completedBeads.isEmpty ? null : selectedGroup.name;
  }
}
