; Installateur Windows de BTC Miner Fun.
;
; Compile par la CI avec Inno Setup :
;   ISCC /DAppVersion=0.44.0 /DDistDir=...\dist /DOutputDir=...\installateur
;        /DIconFile=...\app_icon.ico tool\windows\installer.iss
;
; Choix de conception :
; - installation par utilisateur, sans droits administrateur : pas de fenetre
;   UAC, et l'application s'installe dans le dossier Programmes de l'utilisateur ;
; - AppId fige : c'est lui qui permet a une nouvelle version de se reconnaitre
;   et de remplacer l'ancienne au lieu de s'installer a cote. Ne jamais le changer ;
; - les donnees (chaine, reglages, portefeuille) vivent hors du dossier
;   d'installation : une mise a jour ou une desinstallation ne les touche pas.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#ifndef DistDir
  #define DistDir "..\..\dist"
#endif
#ifndef OutputDir
  #define OutputDir "..\..\installateur"
#endif

#define AppName "BTC Miner Fun"
#define AppExe "BTCMinerFun.exe"

[Setup]
AppId={{E9440121-58A7-424B-B9C7-235D41477667}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=janintibo-art
AppPublisherURL=https://github.com/janintibo-art/btc-miner-fun
AppSupportURL=https://github.com/janintibo-art/btc-miner-fun
AppUpdatesURL=https://github.com/janintibo-art/btc-miner-fun/actions
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
OutputDir={#OutputDir}
OutputBaseFilename=BTCMinerFun-Installation-{#AppVersion}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
VersionInfoVersion={#AppVersion}
VersionInfoDescription=Installateur de {#AppName}
; L'application ouverte est fermee avant d'etre remplacee, puis relancee.
CloseApplications=yes
RestartApplications=no
#ifdef IconFile
SetupIconFile={#IconFile}
#endif

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "bureau"; Description: "Créer un raccourci sur le bureau"; GroupDescription: "Raccourcis :"

[Files]
; Tout le dossier de publication Flutter : l'executable, ses DLL et le dossier
; data sont indissociables.
Source: "{#DistDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{group}\Désinstaller {#AppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: bureau

[Run]
Filename: "{app}\{#AppExe}"; Description: "Lancer {#AppName}"; Flags: nowait postinstall skipifsilent

[Messages]
french.WelcomeLabel2=Cet assistant va installer [name/ver] sur votre ordinateur.%n%nSi une version précédente est déjà installée, elle sera remplacée. Votre chaîne, vos réglages et votre portefeuille sont conservés.
