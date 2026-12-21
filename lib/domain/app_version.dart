/// Compara números de versão no formato "1.2.0" (aceita "v1.2.0" e ignora
/// o que vier depois de "+" ou "-").
///
/// Retorna um número positivo se [a] for mais nova que [b], negativo se for
/// mais antiga e zero se forem iguais. Versões ilegíveis contam como "0.0.0".
int compareVersions(String a, String b) {
  final pa = _parts(a);
  final pb = _parts(b);
  for (int i = 0; i < 3; i++) {
    final diff = pa[i] - pb[i];
    if (diff != 0) return diff;
  }
  return 0;
}

/// Indica se [latest] (a versão publicada) é mais nova que [current].
bool isNewerVersion(String latest, String current) =>
    compareVersions(latest, current) > 0;

List<int> _parts(String version) {
  var v = version.trim();
  if (v.startsWith('v') || v.startsWith('V')) v = v.substring(1);
  v = v.split(RegExp(r'[+\-\s]')).first;
  final nums = v.split('.').map((p) => int.tryParse(p) ?? 0).toList();
  while (nums.length < 3) {
    nums.add(0);
  }
  return nums.take(3).toList();
}
