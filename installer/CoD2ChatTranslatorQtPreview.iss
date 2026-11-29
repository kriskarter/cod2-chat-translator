#ifdef StableCandidate
#define MyAppName "CoD2 Chat Translator"
#define ProfileName "CoD2ChatTranslator"
#else
#define MyAppName "CoD2 Chat Translator Qt Preview"
#define ProfileName "CoD2ChatTranslatorQtPreview"
#endif
#define MyAppVersion "1.22.0"
#define MyAppExeName "CoD2ChatTranslatorQt.exe"
[Setup]
#ifdef StableCandidate
AppId={{4C1FBC79-15D6-4C54-9F76-62C2FEC6BC3A}
#else
AppId={{D6A4A2EF-73A2-4D25-9E38-2B85188A09D9}
#endif
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher=kriskarter
VersionInfoDescription={#MyAppName}
VersionInfoProductName={#MyAppName}
VersionInfoVersion={#MyAppVersion}
DefaultDirName={localappdata}\Programs\{#ProfileName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
CloseApplications=no
RestartApplications=no
OutputDir=..\release-qt
#ifdef StableCandidate
OutputBaseFilename=CoD2ChatTranslator_Setup
#else
OutputBaseFilename=CoD2ChatTranslator_QtPreview_Setup
#endif
SetupIconFile=..\assets\app.ico
#ifdef StableCandidate
UninstallDisplayName={#MyAppName}
#endif
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
DisableWelcomePage=no
DisableDirPage=no
WizardImageFile=qt-wizard\welcome1.bmp,qt-wizard\welcome2.bmp
WizardSmallImageFile=qt-wizard\icon1.bmp,qt-wizard\icon2.bmp
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "ukrainian"; MessagesFile: "compiler:Languages\Ukrainian.isl"
[Files]
Source: "..\dist\CoD2ChatTranslatorQt\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\COPYRIGHT.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\THIRD_PARTY_NOTICES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\docs\QT_THIRD_PARTY_NOTICES.txt"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\docs\qt_licenses\*"; DestDir: "{app}\licenses"; Flags: ignoreversion
Source: "..\qt_dependency_inventory.txt"; DestDir: "{app}"; Flags: ignoreversion
[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Check: WantsDesktop
[UninstallDelete]
#ifdef StableCandidate
Type: files; Name: "{app}\CoD2ChatTranslator_Bridge_Setup.exe"
#endif
Type: files; Name: "{autodesktop}\{#MyAppName}.lnk"
[Run]
Filename: "{app}\{#MyAppExeName}"; Flags: nowait postinstall skipifsilent runasoriginaluser

[Code]
var DesktopChoice: TNewCheckBox;

function WantsDesktop: Boolean;
var Saved: Cardinal;
    I: Integer;
begin
#ifdef StableCandidate
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), '/BRIDGE') = 0 then
    begin
      Result := FileExists(ExpandConstant('{autodesktop}\{#MyAppName}.lnk'));
      Exit;
    end;
#endif
  Result := True;
  if RegQueryDWordValue(HKCU, 'Software\kriskarter\{#ProfileName}', 'DesktopShortcut', Saved) then
    Result := Saved <> 0;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if CurPageID = wpFinished then
  begin
    DesktopChoice := TNewCheckBox.Create(WizardForm);
    DesktopChoice.Parent := WizardForm.FinishedPage;
    DesktopChoice.Caption := ExpandConstant('{cm:CreateDesktopIcon}');
    DesktopChoice.Left := WizardForm.RunList.Left;
    DesktopChoice.Top := WizardForm.RunList.Top;
    DesktopChoice.Width := WizardForm.RunList.Width;
    DesktopChoice.Height := ScaleY(22);
    DesktopChoice.Checked := WantsDesktop;
    WizardForm.RunList.Height := WizardForm.RunList.Height - DesktopChoice.Height;
    WizardForm.RunList.Top := DesktopChoice.Top + DesktopChoice.Height;
  end;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var Link: String;
begin
  Result := True;
  if (CurPageID = wpFinished) and Assigned(DesktopChoice) then
  begin
    Link := ExpandConstant('{autodesktop}\{#MyAppName}.lnk');
    if DesktopChoice.Checked then
      CreateShellLink(Link, '{#MyAppName}', ExpandConstant('{app}\{#MyAppExeName}'), '', ExpandConstant('{app}'), '', 0, SW_SHOWNORMAL)
    else if FileExists(Link) then DeleteFile(Link);
    RegWriteDWordValue(HKCU, 'Software\kriskarter\{#ProfileName}', 'DesktopShortcut', Ord(DesktopChoice.Checked));
  end;
end;

#ifdef StableCandidate
procedure ArchivePreviewLink(Folder, BackupName: String);
var Location, Link, BackupDir, Backup: String;
    Shell, Shortcut: Variant;
begin
  if not RegQueryStringValue(HKCU,
    'Software\Microsoft\Windows\CurrentVersion\Uninstall\{D6A4A2EF-73A2-4D25-9E38-2B85188A09D9}_is1',
    'InstallLocation', Location) then Exit;
  Link := Folder + '\CoD2 Chat Translator Qt Preview.lnk';
  if not FileExists(Link) then Exit;
  try
    Shell := CreateOleObject('WScript.Shell');
    Shortcut := Shell.CreateShortcut(Link);
    if CompareText(Shortcut.TargetPath, AddBackslash(Location) + 'CoD2ChatTranslatorQt.exe') <> 0 then Exit;
    BackupDir := ExpandConstant('{userappdata}\CoD2ChatTranslator\before-1.22');
    Backup := AddBackslash(BackupDir) + BackupName;
    if ForceDirectories(BackupDir) and (not FileExists(Backup)) then
      if FileCopy(Link, Backup, True) then DeleteFile(Link);
  except
    Log('Could not archive the previous preview shortcut.');
  end;
end;
#endif

procedure CurStepChanged(CurStep: TSetupStep);
var
  SettingsDir, LangFile, LangCode: String;
begin
  if CurStep = ssPostInstall then
  begin
    SettingsDir := ExpandConstant('{userappdata}\{#ProfileName}');
    ForceDirectories(SettingsDir);
#ifdef StableCandidate
    ArchivePreviewLink(ExpandConstant('{autodesktop}'), 'preview-desktop.lnk');
    ArchivePreviewLink(ExpandConstant('{autoprograms}'), 'preview-start.lnk');
#endif
    LangFile := SettingsDir + '\ui_language.txt';
    if (not FileExists(LangFile)) and (not FileExists(SettingsDir + '\qt_settings.json')) then
    begin
      if ActiveLanguage = 'russian' then LangCode := 'ru'
      else if ActiveLanguage = 'ukrainian' then LangCode := 'uk'
      else LangCode := 'en';
      SaveStringToFile(LangFile, LangCode, False);
    end;
  end;
end;
