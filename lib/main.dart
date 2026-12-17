import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_info.dart';
import 'data/settings_store.dart';
import 'presentation/rosary_controller.dart';
import 'presentation/screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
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
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _seed,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFFAF8F4),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: _seed,
            brightness: Brightness.dark,
          ),
        ),
        home: HomeScreen(controller: widget.controller),
      ),
    );
  }
}
