# Santo Terço

Aplicativo gratuito, sem anúncios e sem internet obrigatória, para quem quer
aprender a rezar o Santo Terço em **português do Brasil** e em **latim**
(ou os dois juntos).

- **iPhone/iPad:** versão web instalável pelo Safari ("Adicionar à Tela de Início")
- **Android:** APK para baixar e instalar
- **Windows:** instalador ou versão portátil

Página de instalação e downloads: `https://<usuário>.github.io/santo-terco/instalar.html`

Não é publicado em lojas (Play Store / App Store), e tudo é hospedado de graça
no GitHub (Pages, Releases e Actions).

## Recursos

- Mistérios do dia conforme o calendário, com meditação, passagem bíblica e
  fruto de cada um dos 20 mistérios
- Terço desenhado: toque em cada conta para ver a oração; o progresso fica salvo
- Português, latim, ou latim com a tradução ao lado
- Leitura em voz alta, tamanho de letra ajustável, tema claro/escuro
- Minhas intenções, Ladainha de Nossa Senhora, guia de primeiro uso
- Lembrete diário (Android)

## Estrutura do código

| Pasta / arquivo | Conteúdo |
| --- | --- |
| `lib/domain/rosary_models.dart` | Idiomas, tipos de conta, grupos de mistérios e as 61 posições do terço |
| `lib/data/prayer_repository.dart` | Textos das orações e dos mistérios, e qual oração vai em cada conta |
| `lib/data/settings_store.dart` | O que fica salvo no aparelho |
| `lib/data/reminder_service.dart` | Lembrete diário (Android) |
| `lib/presentation/` | Telas, desenho do terço e painel das orações |
| `lib/app_info.dart` | Dados da janela Sobre (versão, datas) |
| `web/` | Versão web: manifesto, ícones, cache offline (`sw.js`) e página `instalar.html` |
| `.github/workflows/build.yml` | Testes e builds automáticos (web, Android, Windows) |

## Desenvolvimento

```bash
flutter pub get
flutter test
flutter run -d windows        # ou -d chrome, ou um Android conectado
```

## Publicar uma versão nova

1. Atualize `version:` no `pubspec.yaml` e `appVersion`/`revisionDate` em
   `lib/app_info.dart` (um teste confere se as versões batem).
2. Faça commit e push na `main`: o site é atualizado sozinho.
3. Crie a versão em Releases > Draft a new release, com a tag no formato `v1.2.0`:
   o GitHub gera o APK e o instalador do Windows e publica na página de Releases.

A partir da versão 1.2.0, quem usa o app no Android ou no Windows recebe um
aviso ao abrir o app sempre que houver uma Release mais nova, com o botão
"Baixar" que abre o arquivo certo. A versão web (e a do iPhone) não precisa de
aviso: ela abre sempre a versão mais nova do site.

A assinatura do Android está explicada em
[docs/ASSINATURA_ANDROID.md](docs/ASSINATURA_ANDROID.md).

## Licenças

Fontes Noto Sans sob a SIL Open Font License (`assets/fonts/OFL.txt`).
