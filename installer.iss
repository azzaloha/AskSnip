[Setup]
AppId=AskSnip
AppName=AskSnip
AppVersion=1.0.0
AppPublisher=azzaloha
AppPublisherURL=https://github.com/azzaloha/AskSnip
DefaultDirName={localappdata}\Programs\AskSnip
DefaultGroupName=AskSnip
OutputDir=installer
OutputBaseFilename=AskSnipSetup
SetupIconFile=asksnip.ico
UninstallDisplayIcon={app}\AskSnip.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
CloseApplications=yes
LicenseFile=LICENSE

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; GroupDescription: "Additional options:"

[Files]
Source: "dist\AskSnip\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\AskSnip"; Filename: "{app}\AskSnip.exe"
Name: "{userdesktop}\AskSnip"; Filename: "{app}\AskSnip.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\AskSnip.exe"; Description: "Launch AskSnip"; Flags: nowait postinstall skipifsilent
