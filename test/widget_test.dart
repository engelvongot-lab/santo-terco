import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:santo_terco/app_info.dart';
import 'package:santo_terco/data/prayer_repository.dart';
import 'package:santo_terco/data/settings_store.dart';
import 'package:santo_terco/domain/rosary_models.dart';
import 'package:santo_terco/main.dart';
import 'package:santo_terco/presentation/rosary_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<RosaryController> newController([
  Map<String, Object> saved = const {},
]) async {
  SharedPreferences.setMockInitialValues(saved);
  return RosaryController(
    await SettingsStore.load(),
    now: DateTime(2026, 12, 17),
  );
}

void main() {
  group('Estrutura do terço', () {
    test('tem 61 posições na ordem correta', () {
      final nodes = RosaryBuilder.buildNodes();
      expect(nodes.length, 61);
      expect(nodes.first.type, BeadType.crucifix);
      expect(nodes.last.type, BeadType.centerpiece);
      expect(nodes.where((n) => n.type == BeadType.hailMary).length, 50);
      expect(nodes.where((n) => n.type == BeadType.mysteryOurFather).length, 5);
      for (int i = 0; i < nodes.length; i++) {
        expect(nodes[i].index, i);
      }
    });

    test('mistérios do dia seguem o calendário', () {
      // 14/12/2026 é segunda-feira.
      final expected = [
        MysteryGroup.joyful, // segunda
        MysteryGroup.sorrowful, // terça
        MysteryGroup.glorious, // quarta
        MysteryGroup.luminous, // quinta
        MysteryGroup.sorrowful, // sexta
        MysteryGroup.joyful, // sábado
        MysteryGroup.glorious, // domingo
      ];
      for (int d = 0; d < 7; d++) {
        expect(MysteryGroup.forDate(DateTime(2026, 12, 14 + d)), expected[d]);
      }
    });
  });

  group('Orações', () {
    test('todas as contas têm orações em português e latim, alinhadas', () {
      for (final group in MysteryGroup.values) {
        for (final node in RosaryBuilder.buildNodes()) {
          final pt = PrayerRepository.getPrayerForNode(
            node: node,
            group: group,
            lang: PrayerLanguage.ptBr,
            intentions: 'pela família',
          );
          final la = PrayerRepository.getPrayerForNode(
            node: node,
            group: group,
            lang: PrayerLanguage.la,
            intentions: 'pela família',
          );
          expect(pt.sections, isNotEmpty);
          expect(la.sections.length, pt.sections.length);
          for (int i = 0; i < pt.sections.length; i++) {
            expect(la.sections[i].isGuide, pt.sections[i].isGuide);
          }
        }
      }
    });

    test('cada um dos 20 mistérios tem meditação e citação', () {
      for (final items in PrayerRepository.mysteries.values) {
        expect(items.length, 5);
        for (final item in items) {
          expect(item.citation, isNotEmpty);
          expect(item.meditationPt, isNotEmpty);
          expect(item.fruitPt, isNotEmpty);
        }
      }
    });

    test('Ave-Maria em latim está completa', () {
      final ave = PrayerRepository.getPrayerForNode(
        node: RosaryBuilder.buildNodes()[6],
        group: MysteryGroup.joyful,
        lang: PrayerLanguage.la,
      ).sections.first.body;
      expect(ave, contains('benedíctus fructus ventris tui'));
    });

    test('intenções pessoais aparecem nas orações iniciais', () {
      final crucifix = PrayerRepository.getPrayerForNode(
        node: RosaryBuilder.buildNodes().first,
        group: MysteryGroup.joyful,
        lang: PrayerLanguage.ptBr,
        intentions: 'pela saúde da minha mãe',
      );
      expect(
        crucifix.sections.map((s) => s.body),
        contains('pela saúde da minha mãe'),
      );
    });
  });

  group('Progresso', () {
    test('reza em ordem, salva e restaura', () async {
      final c = await newController();
      expect(c.canSelectBead(1), isFalse);
      c.selectBead(0);
      c.confirmPrayer();
      c.selectBead(1);
      c.confirmPrayer();
      expect(c.suggestedNextIndex, 2);

      final prefs = await SharedPreferences.getInstance();
      final reopened = RosaryController(SettingsStore(prefs));
      expect(reopened.completedBeads, {0, 1});
      expect(reopened.suggestedNextIndex, 2);
    });

    test('conta já rezada pode ser relida sem alterar o progresso', () async {
      final c = await newController();
      c.selectBead(0);
      c.confirmPrayer();
      c.selectBead(0);
      expect(c.isReading, isTrue);
      expect(c.isReviewing(0), isTrue);
      c.closeWithoutCompleting();
      expect(c.suggestedNextIndex, 1);
    });

    test('idioma, fonte e tema são lembrados', () async {
      final c = await newController();
      c.setLanguage(PrayerLanguage.both);
      c.increaseFont();
      c.setThemeMode(ThemeMode.dark);
      final prefs = await SharedPreferences.getInstance();
      final reopened = RosaryController(SettingsStore(prefs));
      expect(reopened.language, PrayerLanguage.both);
      expect(reopened.fontSize, RosaryController.defaultFontSize + 2);
      expect(reopened.themeMode, ThemeMode.dark);
    });
  });

  test('versão da janela Sobre é a mesma do pubspec.yaml', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final version = RegExp(
      r'^version:\s*([^+\s]+)',
      multiLine: true,
    ).firstMatch(pubspec)!.group(1);
    expect(AppInfo.appVersion, version);
  });

  testWidgets('tela inicial abre e mostra o guia no primeiro uso', (
    tester,
  ) async {
    final c = await newController();
    await tester.pumpWidget(SantoTercoApp(controller: c));
    await tester.pumpAndSettle();
    expect(find.text('Como rezar o Terço com o app'), findsOneWidget);
    await tester.tap(find.text('Começar'));
    await tester.pumpAndSettle();
    expect(find.text('SANTO TERÇO'), findsOneWidget);
    expect(find.text('Rezar o Terço'), findsOneWidget);
  });

  testWidgets('modo bilíngue mostra latim e português juntos', (tester) async {
    final c = await newController({
      'onboarding_seen': true,
      'language': 'both',
    });
    await tester.pumpWidget(SantoTercoApp(controller: c));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rezar o Terço'));
    await tester.pumpAndSettle();
    c.selectBead(0);
    await tester.pumpAndSettle();
    expect(find.text('Signum Crucis'), findsOneWidget);
    expect(find.text('Sinal da Cruz'), findsOneWidget);
  });
}
