import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:santo_terco/data/update_checker.dart';
import 'package:santo_terco/domain/app_version.dart';
import 'package:santo_terco/presentation/widgets/update_dialog.dart';

String release(String tag, {bool prerelease = false}) => jsonEncode({
  'tag_name': tag,
  'html_url':
      'https://github.com/engelvongot-lab/santo-terco/releases/tag/$tag',
  'draft': false,
  'prerelease': prerelease,
  'assets': [
    {
      'name': 'santo-terco.apk',
      'browser_download_url': 'https://exemplo/$tag/santo-terco.apk',
    },
    {
      'name': 'santo-terco-instalador.exe',
      'browser_download_url': 'https://exemplo/$tag/santo-terco-instalador.exe',
    },
  ],
});

void main() {
  group('Comparação de versões', () {
    test('reconhece versão mais nova, igual e mais antiga', () {
      expect(isNewerVersion('1.2.0', '1.1.0'), isTrue);
      expect(isNewerVersion('v1.1.1', '1.1.0'), isTrue);
      expect(isNewerVersion('1.10.0', '1.9.0'), isTrue);
      expect(isNewerVersion('2.0', '1.9.9'), isTrue);
      expect(isNewerVersion('1.1.0', '1.1.0'), isFalse);
      expect(isNewerVersion('v1.1.0', '1.1.0+2'), isFalse);
      expect(isNewerVersion('1.0.9', '1.1.0'), isFalse);
      expect(isNewerVersion('lixo', '1.1.0'), isFalse);
    });
  });

  group('Aviso de atualização', () {
    test('aponta o arquivo certo de cada plataforma', () {
      final apk = UpdateChecker.parseLatestRelease(
        release('v1.3.0'),
        currentVersion: '1.2.0',
        assetName: UpdateChecker.assetNameFor(TargetPlatform.android)!,
      )!;
      expect(apk.version, '1.3.0');
      expect(apk.downloadUrl, 'https://exemplo/v1.3.0/santo-terco.apk');

      final exe = UpdateChecker.parseLatestRelease(
        release('1.3.0'),
        currentVersion: '1.2.0',
        assetName: UpdateChecker.assetNameFor(TargetPlatform.windows)!,
      )!;
      expect(
        exe.downloadUrl,
        'https://exemplo/1.3.0/santo-terco-instalador.exe',
      );
    });

    test('não avisa quando já está atualizado ou é versão de teste', () {
      for (final json in [
        release('1.2.0'),
        release('1.1.0'),
        release('9.0.0', prerelease: true),
      ]) {
        expect(
          UpdateChecker.parseLatestRelease(
            json,
            currentVersion: '1.2.0',
            assetName: 'santo-terco.apk',
          ),
          isNull,
        );
      }
    });

    test('não avisa enquanto o arquivo ainda não está na Release', () {
      final json = jsonEncode({'tag_name': 'v2.0.0', 'assets': []});
      expect(
        UpdateChecker.parseLatestRelease(
          json,
          currentVersion: '1.2.0',
          assetName: 'santo-terco.apk',
        ),
        isNull,
      );
    });

    test('só Android e Windows recebem o aviso', () {
      expect(UpdateChecker.assetNameFor(TargetPlatform.iOS), isNull);
      expect(UpdateChecker.assetNameFor(TargetPlatform.linux), isNull);
    });
  });

  testWidgets('janela de aviso mostra a versão nova e o botão Baixar', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showUpdateDialog(
              context,
              const AvailableUpdate(version: '1.3.0', downloadUrl: 'https://x'),
            ),
            child: const Text('abrir'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('abrir'));
    await tester.pumpAndSettle();
    expect(find.text('Nova versão disponível'), findsOneWidget);
    expect(find.textContaining('versão 1.3.0'), findsOneWidget);
    expect(find.text('Baixar'), findsOneWidget);
    await tester.tap(find.text('Agora não'));
    await tester.pumpAndSettle();
    expect(find.text('Nova versão disponível'), findsNothing);
  });
}
