import 'package:shared_preferences/shared_preferences.dart';

/// Guarda no aparelho as preferências e o progresso do terço, para que nada
/// se perca quando o app é fechado (no Android, Windows e navegador).
class SettingsStore {
  static const _kLanguage = 'language';
  static const _kGroup = 'mystery_group';
  static const _kCompleted = 'completed_beads';
  static const _kFontSize = 'font_size';
  static const _kThemeMode = 'theme_mode';
  static const _kIntentions = 'intentions';
  static const _kOnboardingSeen = 'onboarding_seen';
  static const _kInstallHintDismissed = 'install_hint_dismissed';
  static const _kReminder = 'reminder_time'; // "HH:MM" ou ausente

  final SharedPreferences _prefs;

  SettingsStore(this._prefs);

  static Future<SettingsStore> load() async =>
      SettingsStore(await SharedPreferences.getInstance());

  String? get language => _prefs.getString(_kLanguage);
  set language(String? value) => _setString(_kLanguage, value);

  String? get mysteryGroup => _prefs.getString(_kGroup);
  set mysteryGroup(String? value) => _setString(_kGroup, value);

  Set<int> get completedBeads {
    final raw = _prefs.getStringList(_kCompleted) ?? const [];
    return raw.map(int.tryParse).whereType<int>().toSet();
  }

  set completedBeads(Set<int> value) {
    if (value.isEmpty) {
      _prefs.remove(_kCompleted);
    } else {
      final sorted = value.toList()..sort();
      _prefs.setStringList(_kCompleted, sorted.map((e) => '$e').toList());
    }
  }

  double? get fontSize => _prefs.getDouble(_kFontSize);
  set fontSize(double? value) => value == null
      ? _prefs.remove(_kFontSize)
      : _prefs.setDouble(_kFontSize, value);

  String? get themeMode => _prefs.getString(_kThemeMode);
  set themeMode(String? value) => _setString(_kThemeMode, value);

  String get intentions => _prefs.getString(_kIntentions) ?? '';
  set intentions(String value) => _setString(_kIntentions, value);

  bool get onboardingSeen => _prefs.getBool(_kOnboardingSeen) ?? false;
  set onboardingSeen(bool value) => _prefs.setBool(_kOnboardingSeen, value);

  bool get installHintDismissed =>
      _prefs.getBool(_kInstallHintDismissed) ?? false;
  set installHintDismissed(bool value) =>
      _prefs.setBool(_kInstallHintDismissed, value);

  String? get reminderTime => _prefs.getString(_kReminder);
  set reminderTime(String? value) => _setString(_kReminder, value);

  void _setString(String key, String? value) {
    if (value == null || value.isEmpty) {
      _prefs.remove(key);
    } else {
      _prefs.setString(key, value);
    }
  }
}
