#define MyAppName "GymFit"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Galán Brenes Salvador"
#define MyAppExeName "GymFit.exe"

[Setup]
AppId={{8E6B3C7A-9B4E-4F1D-A2C1-55B9D8E41001}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DisableDirPage=no
DefaultGroupName={#MyAppName}
LicenseFile=LICENSE.txt
OutputDir=..\dist\installer
OutputBaseFilename=GymFit-Setup-{#MyAppVersion}
Compression=lzma
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\dist\windows\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\out\artifacts\DI_T67_Gal_n_Brenes_Salvador_jar\DI-T67_Gal-n_Brenes_Salvador.jar"; DestDir: "{app}"; Flags: ignoreversion
; Descomenta la siguiente línea si tienes librerías JAR adicionales en una carpeta libs:
; Source: "..\libs\*"; DestDir: "{app}\libs"; Flags: ignoreversion recursesubdirs createallsubdirs
; Si usas icono externo para el .exe o accesos directos:
; Source: "gymfit.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent