; Instalador do Santo Terço para Windows (Inno Setup, gratuito).
; Gerado automaticamente pelo GitHub Actions. Para gerar no seu PC:
;   flutter build windows --release
;   "C:\Program Files (x86)\Inno Setup 6\iscc.exe" /DAppVersion=1.1.0 windows\installer.iss

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif

[Setup]
AppId={{6E0F3C55-2B8A-4C1E-9E59-5A7B2F4D9C11}
AppName=Santo Terço
AppVersion={#AppVersion}
AppPublisher=Kleber O Messias
DefaultDirName={autopf}\Santo Terço
DefaultGroupName=Santo Terço
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=Output
OutputBaseFilename=santo-terco-instalador
SetupIconFile=runner\resources\app_icon.ico
UninstallDisplayIcon={app}\santo_terco.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "desktopicon"; Description: "Criar atalho na Área de Trabalho"; GroupDescription: "Atalhos:"

[Files]
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Santo Terço"; Filename: "{app}\santo_terco.exe"
Name: "{autodesktop}\Santo Terço"; Filename: "{app}\santo_terco.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\santo_terco.exe"; Description: "Abrir o Santo Terço"; Flags: nowait postinstall skipifsilent
