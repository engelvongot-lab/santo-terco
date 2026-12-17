import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'presentation/rosary_controller.dart';
import 'presentation/screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const SantoTercoApp());
}

class SantoTercoApp extends StatefulWidget {
  const SantoTercoApp({super.key});

  @override
  State<SantoTercoApp> createState() => _SantoTercoAppState();
}

class _SantoTercoAppState extends State<SantoTercoApp>
    with WidgetsBindingObserver {
  final RosaryController _controller = RosaryController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _hideNavigationBar();
  }

  void _hideNavigationBar() {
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
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Santo Terço',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F4E79),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFAF8F4),
      ),
      home: HomeScreen(controller: _controller),
    );
  }
}