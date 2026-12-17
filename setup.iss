[Setup]
AppId=VU.ValentasMockus.Studentai
AppName=Studentai - Valentas Mockus
AppVersion=3.0
AppPublisher=Valentas Mockus

DefaultDirName={commonpf64}\VU\Valentas-Mockus
DefaultGroupName=VU

DisableDirPage=yes
DisableProgramGroupPage=yes
UsePreviousAppDir=no

PrivilegesRequired=admin

ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

OutputDir=dist
OutputBaseFilename=Setup

Compression=lzma
SolidCompression=yes
WizardStyle=modern

UninstallDisplayIcon={app}\studentai.exe

[Files]
Source: "build\studentai.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "build\balai.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "strategiju_testas.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "kursiokai.txt"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{commondesktop}\Valentas-Mockus"; Filename: "{app}\studentai.exe"; WorkingDir: "{app}"
Name: "{commonprograms}\VU\Valentas-Mockus"; Filename: "{app}\studentai.exe"; WorkingDir: "{app}"