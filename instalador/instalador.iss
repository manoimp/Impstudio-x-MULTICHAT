; Instalador do Impstudio × MULTICHAT (plugin do OBS Studio)
; Desenvolvido pelo Impstudio através de codificação de IA
#ifndef Versao
  #define Versao "1.0.0"
#endif
#ifndef Origem
  #define Origem "..\release\plugin-multichat-manoimp"
#endif

[Setup]
AppId={{6B3E2F7A-4C1D-4E8B-9A57-1F0D2C3B4A51}
AppName=Impstudio × MULTICHAT
AppVersion={#Versao}
AppVerName=Impstudio × MULTICHAT {#Versao}
AppPublisher=Impstudio
AppPublisherURL=https://github.com/manoimp/plugin-multichat-manoimp-stream
AppSupportURL=https://github.com/manoimp/plugin-multichat-manoimp-stream/issues
AppComments=Desenvolvido pelo Impstudio através de codificação de IA
VersionInfoCompany=Impstudio
VersionInfoDescription=Impstudio × MULTICHAT - plugin do OBS Studio
VersionInfoCopyright=Impstudio - Desenvolvido pelo Impstudio através de codificação de IA
DefaultDirName={commonappdata}\obs-studio\plugins\plugin-multichat-manoimp
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=admin
CloseApplications=force
CloseApplicationsFilter=*.exe,*.dll
RestartApplications=no
OutputDir=..\installer-out
OutputBaseFilename=Impstudio x MULTICHAT
SetupIconFile=icone.ico
UninstallDisplayIcon={app}\icone.ico
Compression=lzma2/ultra
SolidCompression=yes
WizardStyle=modern
UninstallDisplayName=Impstudio × MULTICHAT (plugin do OBS)
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "ptbr"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Messages]
ptbr.WelcomeLabel2=Isto vai instalar o [name/ver] no OBS Studio.%n%nChat da Twitch, YouTube e Kick + doações do Streamlabs, StreamElements e LivePix num lugar só.%n%nFeche o OBS antes de continuar.
ptbr.FinishedLabel=Pronto! Abra o OBS e procure:%n%n• Docas → Impstudio × MULTICHAT%n• Fontes → + → Impstudio × MULTICHAT (overlay)%n• Ferramentas → Impstudio × MULTICHAT

[Files]
Source: "{#Origem}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "logo-membros.bmp"; Flags: dontcopy
Source: "icone.ico"; DestDir: "{app}"; Flags: ignoreversion

[Run]
Filename: "{commonpf64}\obs-studio\bin\64bit\obs64.exe"; WorkingDir: "{commonpf64}\obs-studio\bin\64bit"; Description: "Abrir o OBS agora"; Flags: nowait postinstall skipifsilent shellexec; Check: FileExists(ExpandConstant('{commonpf64}\obs-studio\bin\64bit\obs64.exe'))

[Code]
{ logo de membros do Mano Imp na frente do crédito, no rodapé de todas as páginas }
procedure InitializeWizard;
var
  Logo: TBitmapImage;
  Credito: TNewStaticText;
begin
  ExtractTemporaryFile('logo-membros.bmp');
  Logo := TBitmapImage.Create(WizardForm);
  Logo.Parent := WizardForm;
  Logo.SetBounds(ScaleX(12), WizardForm.NextButton.Top - ScaleY(3), ScaleX(25), ScaleY(30));
  Logo.Anchors := [akLeft, akBottom];
  Logo.Stretch := True;
  Logo.Bitmap.LoadFromFile(ExpandConstant('{tmp}\logo-membros.bmp'));

  Credito := TNewStaticText.Create(WizardForm);
  Credito.Parent := WizardForm;
  Credito.AutoSize := True;
  Credito.Caption := 'Desenvolvido pelo Impstudio' + #13#10 + 'através de codificação de IA';
  Credito.Left := Logo.Left + Logo.Width + ScaleX(7);
  Credito.Top := Logo.Top + (Logo.Height - Credito.Height) div 2;
  Credito.Anchors := [akLeft, akBottom];
end;

[UninstallDelete]
Type: filesandordirs; Name: "{app}"
