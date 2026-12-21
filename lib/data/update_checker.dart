import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../app_info.dart';
import '../domain/app_version.dart';
import 'update/release_fetch.dart';

/// Uma versão mais nova do app, publicada nas Releases do GitHub.
class AvailableUpdate {
  final String version;

  /// Endereço para baixar o arquivo certo para este aparelho (APK no
  /// Android, instalador no Windows).
  final String downloadUrl;

  const AvailableUpdate({required this.version, required this.downloadUrl});
}

/// Procura, ao abrir o app, se há uma versão nova publicada.
///
/// Só vale para o Android e o Windows: a versão web (inclusive a do iPhone)
/// já abre sempre a versão mais nova do site, sem precisar baixar nada.
class UpdateChecker {
  static const repository = 'engelvongot-lab/santo-terco';
  static const _latestReleaseApi =
      'https://api.github.com/repos/$repository/releases/latest';

  /// Nome do arquivo de cada plataforma na Release (ver build.yml).
  static String? assetNameFor(TargetPlatform platform) => switch (platform) {
    TargetPlatform.android => 'santo-terco.apk',
    TargetPlatform.windows => 'santo-terco-instalador.exe',
    _ => null,
  };

  /// Retorna a versão nova, ou null se o app já está atualizado, se não há
  /// internet ou se a plataforma não precisa do aviso. Nunca lança erro.
  static Future<AvailableUpdate?> check({
    String currentVersion = AppInfo.appVersion,
  }) async {
    if (kIsWeb) return null;
    final asset = assetNameFor(defaultTargetPlatform);
    if (asset == null) return null;
    try {
      final body = await fetchText(_latestReleaseApi);
      if (body == null) return null;
      return parseLatestRelease(
        body,
        currentVersion: currentVersion,
        assetName: asset,
      );
    } catch (_) {
      return null;
    }
  }

  /// Lê a resposta da API do GitHub (separado para poder ser testado).
  static AvailableUpdate? parseLatestRelease(
    String json, {
    required String currentVersion,
    required String assetName,
  }) {
    final data = jsonDecode(json);
    if (data is! Map<String, dynamic>) return null;
    if (data['draft'] == true || data['prerelease'] == true) return null;
    final tag = data['tag_name'];
    if (tag is! String || !isNewerVersion(tag, currentVersion)) return null;

    // O aviso só aparece quando o arquivo desta plataforma já está na
    // Release (os arquivos são anexados alguns minutos depois de criá-la).
    String? url;
    final assets = data['assets'];
    if (assets is List) {
      for (final a in assets) {
        if (a is Map &&
            a['name'] == assetName &&
            a['browser_download_url'] is String) {
          url = a['browser_download_url'] as String;
          break;
        }
      }
    }
    if (url == null) return null;
    final version = tag.startsWith('v') || tag.startsWith('V')
        ? tag.substring(1)
        : tag;
    return AvailableUpdate(version: version, downloadUrl: url);
  }
}
