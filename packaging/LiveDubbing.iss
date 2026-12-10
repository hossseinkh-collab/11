#define AppName "Live Dubbing"
#define AppVersion "0.55.48"
#define AppPublisher "Live Dubbing Project"
#define AppExeName "LiveDubbing.exe"

[Setup]
AppId={{A29E7B17-63B4-4B2B-9C0B-7E1C24A0E8D3}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\Live Dubbing
DefaultGroupName={#AppName}
OutputDir=..\installer-output
OutputBaseFilename=LiveDubbing-Setup-{#AppVersion}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=lowest

[Files]
Source: "..\dist\LiveDubbing\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\Live Dubbing"; Filename: "{app}\{#AppExeName}"
Name: "{autodesktop}\Live Dubbing"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional icons:"; Flags: unchecked

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch Live Dubbing"; Flags: postinstall nowait skipifsilent
