# Assinatura do app Android

O Android só aceita **atualizar** um app instalado se a nova versão tiver a
**mesma assinatura** da anterior. Como o Santo Terço não está na Play Store,
quem cuida dessa chave é você.

## Onde está a chave

No seu computador, fora do Git (o `.gitignore` impede que vá para o GitHub):

- `android/app/santo-terco-upload.jks`: a chave
- `android/key.properties`: a senha e o nome da chave

**Faça uma cópia de segurança desses dois arquivos** (pendrive, nuvem
pessoal). Se perder a chave, quem já instalou terá que desinstalar o app
para instalar uma versão nova.

Com esses arquivos presentes, `flutter build apk --release` já sai assinado
com a chave própria. Sem eles, sai com a chave de debug (só para testes).

## Para o GitHub gerar o APK assinado

Uma única vez, cadastre dois segredos no repositório, em
**Settings > Secrets and variables > Actions > New repository secret**:

| Nome | Valor |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | o conteúdo do arquivo `.jks` em base64 (comando abaixo) |
| `ANDROID_KEY_PASSWORD` | a senha que está em `android/key.properties` (`storePassword`) |

Para gerar o base64 no Windows (PowerShell; troque o caminho se o projeto estiver em outra pasta):

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("C:\projetos\santo_terco\android\app\santo-terco-upload.jks")) | Set-Clipboard
```

O texto fica copiado; cole no valor do segredo `ANDROID_KEYSTORE_BASE64`.

Os segredos ficam criptografados no GitHub e não aparecem para ninguém,
mesmo com o repositório público.
