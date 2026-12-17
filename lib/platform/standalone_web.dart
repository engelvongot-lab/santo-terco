import 'package:web/web.dart' as web;

/// Indica se a versão web foi aberta pelo ícone da Tela de Início
/// (PWA instalado) em vez de uma aba comum do navegador.
bool isRunningStandalone() =>
    web.window.matchMedia('(display-mode: standalone)').matches;

/// Abre a página com as instruções de instalação e os downloads.
void openInstallPage() => web.window.open('instalar.html', '_blank');
