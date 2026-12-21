import 'dart:convert';
import 'dart:io';

/// Baixa um texto da internet (Android e Windows). Retorna null se não houver
/// conexão ou se o servidor não responder bem em poucos segundos.
Future<String?> fetchText(String url) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
  try {
    final request = await client
        .getUrl(Uri.parse(url))
        .timeout(const Duration(seconds: 8));
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/vnd.github+json')
      ..set(HttpHeaders.userAgentHeader, 'santo-terco-app');
    final response = await request.close().timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) {
      await response.drain<void>();
      return null;
    }
    return await response
        .transform(utf8.decoder)
        .join()
        .timeout(const Duration(seconds: 15));
  } catch (_) {
    return null;
  } finally {
    client.close(force: true);
  }
}
