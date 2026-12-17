import 'package:flutter/foundation.dart'
    show
        LicenseEntryWithLineBreaks,
        LicenseRegistry,
        defaultTargetPlatform,
        kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_info.dart';
import 'data/settings_store.dart';
import 'presentation/rosary_controller.dart';
import 'presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    final ofl = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['Noto Sans'], ofl);
  });
  final store = await SettingsStore.load();
  runApp(SantoTercoApp(controller: RosaryController(store)));
}

class SantoTercoApp extends StatefulWidget {
  final RosaryController controller;

  const SantoTercoApp({super.key, required this.controller});

  @override
  State<SantoTercoApp> createState() => _SantoTercoAppState();
}

class _SantoTercoAppState extends State<SantoTercoApp>
    with WidgetsBindingObserver {
  static const _seed = Color(0xFF1F4E79);

  static ThemeData _theme(Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: 'NotoSans',
      fontFamilyFallback: const ['NotoSansSymbols'],
      colorScheme: ColorScheme.fromSeed(
        seedColor: _seed,
        brightness: brightness,
      ),
    );
    return brightness == Brightness.light
        ? base.copyWith(scaffoldBackgroundColor: const Color(0xFFFAF8F4))
        : base;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _hideNavigationBar();
  }

  /// Modo imersivo só faz sentido no Android; no Windows e na web é ignorado.
  void _hideNavigationBar() {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return;
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _hideNavigationBar();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) => MaterialApp(
        title: AppInfo.appName,
        debugShowCheckedModeBanner: false,
        themeMode: widget.controller.themeMode,
        theme: _theme(Brightness.light),
        darkTheme: _theme(Brightness.dark),
        home: HomeScreen(controller: widget.controller),
      ),
    );
  }
}
