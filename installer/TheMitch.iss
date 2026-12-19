; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{3E72B9D1-48AC-4F05-B6E3-71C9A0D4F852}
AppName=TheMitch
AppVersion=0.1.0
AppPublisher=uFx
DefaultDirName={autopf}\TheMitch
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheMitch-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\TheMitch.vst3\*"; DestDir: "{commoncf64}\VST3\TheMitch.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\TheMitch.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\TheMitch"; Filename: "{app}\TheMitch.exe"; Components: standalone
