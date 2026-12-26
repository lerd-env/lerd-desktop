; Inno Setup installer for lerd on Windows. It takes a machine with nothing on
; it to a running lerd: the WSL features (and the restart they need), WSL
; itself, an Ubuntu distro with a Linux user, lerd's own installer inside it,
; then `lerd wsl:setup`, which wires lerd into Windows. Every step checks before
; it acts, so running Setup again after a failure resumes where it stopped.
; Build with build.ps1, which generates the assets this script expects.

; The installer's own version. It installs whatever lerd release is latest, so
; this moves only when the installer changes; 0.x until it is stable.
#ifndef AppVersion
  #define AppVersion "0.1.0"
#endif

[Setup]
AppId={{6F2B7C1E-3D4A-4E8B-9C2F-1A5D8E7B4C30}
AppName=Lerd
AppVersion={#AppVersion}
VersionInfoVersion={#AppVersion}
; Without the version, which would read as lerd's own.
AppVerName=Lerd
AppPublisher=Lerd
AppPublisherURL=https://lerd.sh
AppSupportURL=https://github.com/lerd-env/lerd/issues
AppUpdatesURL=https://github.com/lerd-env/lerd/releases
DefaultDirName={autopf}\Lerd
DisableDirPage=yes
DisableProgramGroupPage=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; WSL 2 needs Windows 10 2004 or newer.
MinVersion=10.0.19041
; Light or dark like Windows, on the colours of the setup in the terminal.
WizardStyle=modern dynamic windows11 hidebevels
WizardBackColor=#ffffff
WizardBackColorDynamicDark=#0f1115
WizardSizePercent=150,130
WizardImageFile=
WizardSmallImageFile=
SetupIconFile=assets\lerd.ico
; The Ready page of its own is the last one before the install.
DisableReadyPage=yes
; An app update approved by another account adds no uninstaller of that account's.
Uninstallable=not OtherAccount
UninstallDisplayIcon={app}\lerd.ico
UninstallDisplayName=Lerd
OutputDir=dist
OutputBaseFilename=Install-Lerd
Compression=lzma2
SolidCompression=yes
SetupLogging=yes
CloseApplications=no
; lerd lives in the installing user's WSL, so its Windows side, the desktop
; app's registration included, goes under that user too.
UsedUserAreasWarning=no

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Messages]
PrepareToInstallNeedsRestart=Save your work in other programs first.
YesRadio=&Restart now
NoRadio=I will restart &later. Setup opens again the next time you sign in.

[CustomMessages]
WelcomeTitle=Welcome to Lerd
WelcomeWhat=Setup installs Lerd on your computer: PHP, a web server, databases and a dashboard for your local projects.
WelcomeHow=Lerd runs in Ubuntu inside WSL, which Setup installs for you. Windows may need one restart, and Setup carries on by itself after it.
WelcomeNext=A few short questions come first. Then you can leave it to work.
StepOf=Step %1 of %2
ChecksTitle=What this computer needs
CheckWindows=New enough for WSL 2 and .test sites.
CheckNoMirrored=Lerd will install, but .test sites may not open from Windows. That needs Windows 11 22H2 or newer.
CheckFeaturesOff=Setup turns them on. Windows then needs one restart.
CheckFeaturesOn=Already on.
CheckInstalled=Already installed.
CheckWSL=Setup installs it from Microsoft.
CheckDistro=Setup installs %1.
CheckDistroUsed=Uses the %1 you have.
CheckDistroUserUsed=Uses the %1 you have, with your user %2.
CheckLerd=Setup installs it, with Podman and the desktop app.
CheckLerdUsed=Already there. It keeps your choices and your data.
CheckLerdKept=Setup installs it again, with the settings and data you kept.
TurnOnWSL=&Turn on WSL
UserTitle=Choose a Linux user
UserWhy=Lerd runs in Ubuntu, under this user. sudo asks for this password inside Linux.
UserName=Username
UserPassword=Password
UserPasswordConfirm=Confirm password
BadUserName=Start the username with a lowercase letter, then use only lowercase letters, digits and dashes, up to 32 characters.
ReservedUserName=%1 is already a system user in Ubuntu. Choose another name.
EmptyPassword=Choose a password.
PasswordMismatch=The passwords do not match.
SitesTitle=How should your sites open?
SitesTest=https://myapp.test (recommended)
SitesTestHelp=Lerd answers .test domains on this computer, and Windows trusts its certificate.
SitesLocalhost=http://myapp.localhost
SitesLocalhostHelp=Plain HTTP. No DNS and no certificate to trust.
PortsTitle=Which ports should your sites use?
PortsLow=80 and 443
PortsLowHelp=Another program uses port %1 now. Stop it before you go on, or no site will open.
PortsHigh=%1 and %2
PortsHighHelp=Leaves the other program alone. Site addresses end in the port, like %1.
DatabaseTitle=Which database do you use?
DatabaseNone=None for now
DatabaseNoneHelp=For SQLite, or to decide later.
ServicesTitle=Which other services do you need?
MoreLater=You can add more at any time.
ToolsTitle=What else should Lerd set up?
ToolsNode=Let Lerd manage Node.js
ToolsNodeHelp=Installs Node and picks the version for each project.
ToolsMCP=Let AI assistants use Lerd (MCP)
ToolsMCPHelp=For Claude Code, Cursor, Codex and others.
ToolsDump=Use Lerd's %1 over yours
ToolsDumpHelp=Lerd's %1 and %2 come first on your PATH in Ubuntu. Yours stay installed.
ReadyTitle=Ready to install
ReadyLinuxNew=Install %1
ReadyLinuxUsed=Use the %1 you have
ReadyUserNew=Create %1
ReadyUserUsed=Use %1
ReadyTest=https://myapp.test, with a trusted certificate
ReadyPorts=%1, on ports %2 and %3
ReadyNone=None
ReadyNodeOn=Node.js managed by Lerd
ReadyNodeOff=Node.js left to you
ReadyMCP=AI assistants can use Lerd
ReadyWindows=The desktop app, the lerd command and your site domains
ReadyKept=Stays as it is
RestartTitle=Windows needs a restart
RestartText=WSL is turned on and starts working after a restart. Setup carries on by itself once you sign back in.
FeaturesFailed=Setup could not turn on WSL
StepCA=Trusting Lerd's certificate in Windows...
CATitle=Windows will ask to install Lerd's certificate
CAPrompt=Choose Yes there, so your browsers trust your https://myapp.test sites.%n%nIf you choose No, everything still works, but browsers show a warning on those sites.
Continue=&Continue
CADeclined=The certificate was not installed, so browsers will warn on your https sites. Run lerd wsl:setup inside WSL to be asked again.
StepFeatures=Turning on WSL
StepWSL=Installing WSL...
StepDownload=Downloading %1 (%2 of %3 MB)
StepDistro=Installing %1...
StepUser=Creating the Linux user %1...
StepPackages=Installing Podman and the packages Lerd needs...
ShowDetails=Show details
HideDetails=Hide details
StepLerd=Installing Lerd inside %1...
StepIntegration=Connecting Lerd with Windows...
StepStart=Starting Lerd...
StepNotify=Handing Lerd's notifications to the desktop app...
StepApp=Installing the Lerd desktop app...
OtherAccountText=Windows is running Setup as %1, not as the account you are signed in with. Lerd lives in one account's WSL, so it would be installed for %1.%n%nLerd's PowerShell installer runs as you and asks for administrator rights only where they are needed. Open it now?%n%nTo start it yourself, open PowerShell without administrator rights and run:%n%2
OtherAccountElevated=This window has administrator rights. Open PowerShell from the Start menu, without them, and run:
ErrNoInstalledApp=The Lerd desktop app is not installed here; run Install-Lerd.exe without /apponly to set Lerd up.
ErrChecksum=%1 does not match the release's SHA256SUMS, so it was not installed.
ErrSwap=Could not replace %1; the app that was there is left as it was.
ErrNoApp=No lerd-desktop-win32-%1.zip in the latest github.com/lerd-env/lerd-desktop release
ErrExit=%1 failed (exit code %2)
ErrWSLNotReady=WSL was installed but wsl.exe still does not report it
ErrDashboard=The dashboard did not answer on 127.0.0.1:7073 within 3 minutes
WarningMark=⚠
FailedHeading=Setup could not finish installing Lerd
FailedText=%1%n%nRun Setup again to resume from this step. The details are in the log:%n%2
DoneTitle=Lerd is ready
DoneText=Its icon is in the tray, and the lerd command works in a new terminal.%n%nYour sites live inside Linux, at \\wsl.localhost\%1\home\%2.
OpenDashboard=Open Lerd
OpenGitHub=Star Lerd on GitHub
UnUbuntuTitle=What should happen to %1?
UnKeep=Keep %1 and your data
UnKeepHelp=Removes Lerd. Your databases and Lerd's settings wait there for a reinstall.
UnData=Keep %1, delete Lerd's data
UnDataHelp=Your databases, Lerd's settings and its PHP images go. Your project files stay.
UnDelete=Delete %1
UnDeleteHelp=Everything in it goes, your projects included.
UnMoreTitle=What else should go?
UnPackages=The Linux packages Setup installed
UnPackagesHelp=%1. One that something else needs stays.
UnWSL=WSL, which Setup installed
UnWSLHelp=Docker Desktop and other programs may use it. Windows needs a restart afterwards.
UnReadyTitle=Ready to uninstall
UnGoes=Will be removed
UnStays=Will stay
UnNoUndo=Deleting %1 cannot be undone.
UnButton=&Uninstall
UnGoLerd=Lerd and its desktop app
UnGoWindows=The lerd command, the DNS rule and the firewall rule in Windows
UnGoCA=Lerd's certificate. Windows asks you, choose Yes
UnGoConfig=Lerd's lines in .wslconfig
UnGoUbuntu=%1, with everything in it
UnGoData=Your databases, Lerd's settings and its PHP images
UnGoPackages=Linux packages: %1
UnGoWSL=WSL and its Windows features
UnStayUbuntu=%1, with your projects
UnStayData=Your databases and Lerd's settings, for a reinstall
UnStayPackages=Linux packages: %1
UnStayMise=mise, with the Node versions it installed
UnStayWSL=WSL
UnDoneTitle=Lerd is removed
UnDoneNothing=Nothing of it is left on this computer.
UnDoneStays=Still on this computer:
UnDoneFailed=This could not be removed:
UnRestart=Restart Windows to finish removing WSL.
UnClose=&Close
UnFailedLerd=some of Lerd in %1
UnKeptPackages=Linux packages something else needs: %1
CANotRemoved=Lerd's certificate, which Windows still trusts
UnStepCA=Windows asks about Lerd's certificate. Choose Yes.
UnStepPackages=Removing the Linux packages...
UnStepWSL=Removing WSL...
UninstallLerd=Removing Lerd from %1...
UninstallDistro=Deleting %1...
UninstallWindows=Removing Lerd from Windows...


[Files]
Source: "assets\ui\*.png"; Flags: dontcopy
; The uninstaller has the same look, and cannot unpack files of its own.
Source: "assets\ui\*.png"; DestDir: "{app}\ui"; Flags: ignoreversion
Source: "assets\lerd.ico"; DestDir: "{app}"; Flags: ignoreversion
; The logo Windows shows on lerd's notifications.
Source: "branding\icon-512.png"; DestDir: "{app}"; DestName: "lerd.png"; Flags: ignoreversion

[Icons]
; The desktop app is downloaded later, in InstallDesktopApp. The app id ties
; the shortcut to the app's own windows and notifications.
Name: "{userprograms}\Lerd"; Filename: "{app}\desktop\lerd-desktop.exe"; AppUserModelID: "sh.lerd.Lerd"; Check: not OtherAccount

[UninstallDelete]
Type: filesandordirs; Name: "{commonappdata}\Lerd"
Type: filesandordirs; Name: "{app}\desktop"
Type: filesandordirs; Name: "{app}\desktop.new"
Type: filesandordirs; Name: "{app}\desktop.old"
Type: files; Name: "{app}\desktop.version"

[Run]
; runasoriginaluser so the app does not inherit Setup's admin rights. It is
; already running in the tray by then, and a second start shows its window.
Filename: "{app}\desktop\lerd-desktop.exe"; Description: "{cm:OpenDashboard}"; Flags: postinstall nowait runasoriginaluser skipifsilent; Check: Succeeded
; The same nudge install.sh's star_note prints at the end of a console install.
Filename: "https://github.com/lerd-env/lerd"; Description: "{cm:OpenGitHub}"; Flags: postinstall shellexec nowait runasoriginaluser skipifsilent unchecked; Check: Succeeded

[Code]
const
  FallbackDistro = 'Ubuntu-26.04';
  MinUbuntu = 2404;
  { lerd's installer asks sudo for its password, and Setup has no terminal to
    type it in, so the user gets passwordless sudo only while Setup runs. }
  SudoersDropIn = '/etc/sudoers.d/zz-lerd-setup';
  LxssKey = 'Software\Microsoft\Windows\CurrentVersion\Lxss';
  RunKey = 'Software\Microsoft\Windows\CurrentVersion\Run';
  { What Setup did to Windows, for the uninstall: the thumbprint of the CA it
    trusted, WSL and the features when it added them, and .wslconfig's new lines. }
  LerdKey = 'Software\Lerd';
  { The AppUserModelID lerd's own toasts use, shared by the desktop app. }
  ToastAppID = 'sh.lerd.Lerd';

var
  Distro: String;
  FeaturesOn: Boolean;
  LinuxUser: String;
  UserExists: Boolean;
  LerdInstalled, LerdGone: Boolean;
  Failed: String;
  { The window being filled: the wizard, or the uninstaller's own. }
  Host: TSetupForm;
  DownloadName: String;
  { Setup runs as someone other than the signed-in user: a standard user's UAC
    prompt was answered with a separate administrator account. }
  ForeignAccount: Boolean;
  { What the finish page lists besides success. }
  Warnings: String;

{ A line break as a String. Written as character codes in the middle of a text,
  it turns the whole text into ANSI, and a check mark into a question mark. }
function NL: String;
begin
  Result := #13#10;
end;

procedure ShowStatus(const S: String); forward;
procedure ShowLine(const S: String); forward;
procedure AddDetail(const S: String); forward;

function SetEnvironmentVariable(lpName, lpValue: String): BOOL;
  external 'SetEnvironmentVariableW@kernel32.dll stdcall';

function EnableWindow(hWnd: HWND; bEnable: BOOL): BOOL;
  external 'EnableWindow@user32.dll stdcall';

{ ---- running commands ---------------------------------------------------- }

{ RealWSLExe is where the WSL package installs wsl.exe. The one in System32 is
  a stub until then, and asked anything it opens its own window offering to
  install or update WSL, which can sit waiting for a key behind Setup. }
function RealWSLExe: String;
begin
  Result := ExpandConstant('{commonpf64}\WSL\wsl.exe');
end;

function WSLExe: String;
begin
  if FileExists(RealWSLExe) then
    Result := RealWSLExe
  else
    Result := ExpandConstant('{sys}\wsl.exe');
end;

function PowerShellExe: String;
begin
  Result := ExpandConstant('{sys}\WindowsPowerShell\v1.0\powershell.exe');
end;

{ Quote escapes S as one argument for the CommandLineToArgvW rules wsl.exe and
  powershell.exe parse their command line with. }
function Quote(const S: String): String;
var
  I, J, N: Integer;
begin
  Result := '"';
  N := 0;
  for I := 1 to Length(S) do
  begin
    if S[I] = '\' then
      N := N + 1
    else
    begin
      if S[I] = '"' then
        for J := 0 to N do
          Result := Result + '\';
      N := 0;
    end;
    Result := Result + S[I];
  end;
  for J := 1 to N do
    Result := Result + '\';
  Result := Result + '"';
end;

function PSParams(const Script: String): String;
begin
  Result := '-NoProfile -NonInteractive -ExecutionPolicy Bypass -Command ' +
    Quote('$ProgressPreference = ''SilentlyContinue''; ' + Script);
end;

{ Detached wraps a script so nothing in it can wait on a terminal. Setup's hidden
  console still makes WSL give Linux a pty, where a question read from /dev/tty
  would wait forever for an answer nobody can type. In a new session with no
  controlling terminal, /dev/tty fails to open and every question takes its
  default. }
function Detached(const Shell, Script: String): String;
begin
  Result := '--exec setsid -w ' + Shell + ' ' + Quote('{' + #10 + Script + #10 + '} </dev/null');
end;

{ --exec rather than --, which would hand the script to the user's shell first. }
function AsRoot(const Script: String): String;
begin
  Result := '-d ' + Distro + ' -u root ' + Detached('sh -c', Script);
end;

function AsUser(const Script: String): String;
begin
  Result := '-d ' + Distro + ' -u ' + LinuxUser + ' --cd ~ ' + Detached('bash -lc', Script);
end;

{ CaptureLines runs a command hidden and returns its trimmed output lines. wsl.exe
  writes UTF-16 unless WSL_UTF8 is set, which the inbox stub ignores, so stray
  NULs are dropped either way. }
function CaptureLines(const Exe, Params: String; var Lines: TArrayOfString): Integer;
var
  Output: TExecOutput;
  I: Integer;
  L: String;
begin
  SetArrayLength(Lines, 0);
  if not ExecAndCaptureOutput(Exe, Params, '', SW_HIDE, ewWaitUntilTerminated, Result, Output) then
  begin
    Log(Format('Could not run %s: %s', [Exe, SysErrorMessage(Result)]));
    Result := -1;
    Exit;
  end;
  for I := 0 to GetArrayLength(Output.StdOut) - 1 do
  begin
    L := Output.StdOut[I];
    StringChangeEx(L, #0, '', True);
    L := Trim(L);
    if L <> '' then
    begin
      SetArrayLength(Lines, GetArrayLength(Lines) + 1);
      Lines[GetArrayLength(Lines) - 1] := L;
    end;
  end;
end;

function StripAnsi(const S: String): String;
var
  I: Integer;
  Skip: Boolean;
begin
  Result := '';
  Skip := False;
  for I := 1 to Length(S) do
    if S[I] = #27 then
      Skip := True
    else if Skip then
      Skip := not (((S[I] >= 'A') and (S[I] <= 'Z')) or ((S[I] >= 'a') and (S[I] <= 'z')))
    else if S[I] >= ' ' then
      Result := Result + S[I];
end;

{ SetStatus names the step under way, above the progress bar and as a heading
  in the details box. }
procedure SetStatus(const S: String);
begin
  ShowStatus(S);
end;

procedure ShowOutput(const S: String; const Error, FirstLine: Boolean);
var
  L: String;
begin
  L := TrimRight(StripAnsi(S));
  StringChangeEx(L, #0, '', True);
  if Trim(L) = '' then
    Exit;
  Log(L);
  ShowLine(Trim(L));
  AddDetail(L);
  if (Pos(CustomMessage('WarningMark'), Trim(L)) = 1) and (Length(Warnings) < 400) then
    Warnings := Warnings + NL + Trim(L);
  { Inno disables the window while a command runs, which would leave Show
    details dead for the whole install. Cancel is disabled on its own, so
    nothing else becomes clickable. }
  if Host <> nil then
    EnableWindow(Host.Handle, True);
end;

{ Run runs a step's command hidden, streaming its output under the progress bar
  and into the log. On failure it records why in Failed. }
function Run(const Status, Exe, Params: String): Boolean;
var
  Code: Integer;
begin
  SetStatus(Status);
  Log('Running: ' + Exe + ' ' + Params);
  Result := ExecAndLogOutput(Exe, Params, '', SW_HIDE, ewWaitUntilTerminated, Code, @ShowOutput) and (Code = 0);
  if not Result then
    Failed := FmtMessage(CustomMessage('ErrExit'), [Status, IntToStr(Code)]);
end;

function PowerShell(const Script: String; var Lines: TArrayOfString): Boolean;
begin
  Result := CaptureLines(PowerShellExe, PSParams(Script), Lines) = 0;
end;

{ ---- state checks -------------------------------------------------------- }

function WSLFeaturesEnabled: Boolean;
var
  Lines: TArrayOfString;
begin
  Result := PowerShell('foreach ($f in ''Microsoft-Windows-Subsystem-Linux'', ''VirtualMachinePlatform'') { (Get-WindowsOptionalFeature -Online -FeatureName $f).State }', Lines)
    and (GetArrayLength(Lines) = 2) and (Lines[0] = 'Enabled') and (Lines[1] = 'Enabled');
end;

{ IsVersion reports whether a `wsl --version` line ends in an a.b.c.d version. Its
  labels are translated, and the inbox stub never prints one. }
function IsVersion(const L: String): Boolean;
var
  I, Dots: Integer;
  V: String;
  AfterDot: Boolean;
begin
  Result := False;
  I := Length(L);
  while (I > 0) and (L[I] <> ':') do
    I := I - 1;
  if I = 0 then
    Exit;
  V := Trim(Copy(L, I + 1, Length(L)));
  Dots := 0;
  AfterDot := True;
  for I := 1 to Length(V) do
    if V[I] = '.' then
    begin
      if AfterDot then
        Exit;
      Dots := Dots + 1;
      AfterDot := True;
    end
    else if (V[I] >= '0') and (V[I] <= '9') then
      AfterDot := False
    else
      Exit;
  Result := (Dots = 3) and not AfterDot;
end;

function WSLInstalled: Boolean;
var
  Lines: TArrayOfString;
begin
  Result := FileExists(RealWSLExe) and (CaptureLines(RealWSLExe, '--version', Lines) = 0) and
    (GetArrayLength(Lines) > 0) and IsVersion(Lines[0]);
end;

function DistroInstalled: Boolean;
var
  Lines: TArrayOfString;
  I: Integer;
begin
  Result := False;
  if not FileExists(RealWSLExe) or (CaptureLines(RealWSLExe, '-l -q', Lines) <> 0) then
    Exit;
  for I := 0 to GetArrayLength(Lines) - 1 do
    if CompareText(Lines[I], Distro) = 0 then
      Result := True;
end;

{ NewestUbuntu returns the newest Ubuntu-NN.NN in a `wsl` list, or ''. Lerd needs
  podman 4.5, which Ubuntu ships from 24.04 on, so anything older does not count. }
function NewestUbuntu(const Lines: TArrayOfString): String;
var
  I, Version, Best: Integer;
  Name: String;
begin
  Result := '';
  Best := MinUbuntu - 1;
  for I := 0 to GetArrayLength(Lines) - 1 do
  begin
    Name := Lines[I];
    if Pos(' ', Name) > 0 then
      Name := Copy(Name, 1, Pos(' ', Name) - 1);
    if (Length(Name) <> 12) or (Copy(Name, 1, 7) <> 'Ubuntu-') or (Name[10] <> '.') then
      Continue;
    Version := StrToIntDef(Copy(Name, 8, 2) + Copy(Name, 11, 2), 0);
    if Version > Best then
    begin
      Best := Version;
      Result := Name;
    end;
  end;
end;

{ Wired reads the distro or user Windows already runs Lerd with, from lerd-wsl.conf. }
function Wired(const Key: String): String;
var
  Lines: TArrayOfString;
  I: Integer;
begin
  Result := '';
  if not LoadStringsFromFile(ExpandConstant('{localappdata}\lerd\bin\lerd-wsl.conf'), Lines) then
    Exit;
  for I := 0 to GetArrayLength(Lines) - 1 do
    if Pos(Key + '=', Lines[I]) = 1 then
      Result := Trim(Copy(Lines[I], Length(Key) + 2, Length(Lines[I])));
end;

{ InstalledDistro is the distro to stay on: the one Lerd runs from, or else the
  newest usable Ubuntu. Moving to another would leave the user's sites behind. }
function InstalledDistro: String;
var
  Lines: TArrayOfString;
  Current: String;
  I: Integer;
begin
  Result := '';
  if not FileExists(RealWSLExe) or (CaptureLines(RealWSLExe, '-l -q', Lines) <> 0) then
    Exit;
  Current := Wired('distro');
  for I := 0 to GetArrayLength(Lines) - 1 do
    if CompareText(Lines[I], Current) = 0 then
    begin
      Result := Current;
      Exit;
    end;
  Result := NewestUbuntu(Lines);
end;

{ OfferedUbuntu is '' on a WSL too old to list a usable Ubuntu. A failed lookup
  gives the fallback, so the install reports the network error itself. }
function OfferedUbuntu: String;
var
  Lines: TArrayOfString;
begin
  if CaptureLines(RealWSLExe, '--list --online', Lines) = 0 then
    Result := NewestUbuntu(Lines)
  else
    Result := FallbackDistro;
end;

{ PickDistro stays on a distro already here: a newer one on offer would otherwise
  get a second, empty distro beside it. }
procedure PickDistro;
begin
  Distro := InstalledDistro;
  if Distro = '' then
    Distro := OfferedUbuntu;
  if Distro = '' then
    Distro := FallbackDistro;
end;

function WSLReady: Boolean;
begin
  Result := WSLInstalled and ((InstalledDistro <> '') or (OfferedUbuntu <> ''));
end;

function MirroredSupported: Boolean;
var
  Version: TWindowsVersion;
begin
  GetWindowsVersionEx(Version);
  Result := Version.Build >= 22621;
end;

{ IdName returns the login of a user or uid in the distro, '' when there is none. }
function IdName(const User: String): String;
var
  Lines: TArrayOfString;
begin
  Result := '';
  if (CaptureLines(WSLExe, '-d ' + Distro + ' -u root --exec id -nu ' + User, Lines) = 0) and (GetArrayLength(Lines) > 0) then
    Result := Lines[0];
end;

{ ExistingUser returns the user Lerd runs as here, or else the distro's uid 1000
  user, the one Setup creates. }
function ExistingUser: String;
begin
  Result := '';
  if (CompareText(Distro, Wired('distro')) = 0) and (Wired('user') <> '') then
    Result := IdName(Wired('user'));
  if Result = '' then
    Result := IdName('1000');
end;

{ LerdInstalledFor reports whether an install once finished here for this user. Lerd
  keeps the choices of that one, so Setup does not ask again, also after an
  uninstall that left the data: Lerd itself is Gone then. An install that stopped
  halfway leaves no record, and Setup asks. }
function LerdInstalledFor(const User: String; var Gone: Boolean): Boolean;
var
  Lines: TArrayOfString;
begin
  Result := CaptureLines(WSLExe, '-d ' + Distro + ' -u ' + User + ' --cd ~ ' + Detached('bash -lc',
    'test -s "${XDG_DATA_HOME:-$HOME/.local/share}/lerd/installed-version" && { test -x ~/.local/bin/lerd || echo gone; }'), Lines) = 0;
  Gone := Result and (GetArrayLength(Lines) > 0) and (Trim(Lines[GetArrayLength(Lines) - 1]) = 'gone');
end;

function ResumeRun: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), '/resume') = 0 then
      Result := True;
end;

{ AppOnly is the desktop app's own update: /apponly swaps the app for the newest
  release and leaves WSL, the distro and lerd alone, the way flatpak update
  leaves lerd alone on Linux. }
function AppOnly: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), '/apponly') = 0 then
      Result := True;
end;

{ LinuxUsername derives a valid Linux login from a Windows user name, as
  winshim.LinuxUsername does for lerd.exe's own setup. }
function LinuxUsername(const Windows: String): String;
var
  I: Integer;
  C: Char;
begin
  Result := '';
  for I := 1 to Length(Windows) do
  begin
    C := LowerCase(Windows[I])[1];
    if ((C >= 'a') and (C <= 'z')) or ((C >= '0') and (C <= '9')) or (C = '-') then
      Result := Result + C;
  end;
  if Result = '' then
    Result := 'lerd'
  else if (Result[1] < 'a') or (Result[1] > 'z') then
    Result := 'u' + Result;
  Result := Copy(Result, 1, 32);
end;

function ValidUsername(const U: String): Boolean;
var
  I: Integer;
begin
  Result := (Length(U) > 0) and (Length(U) <= 32) and (U[1] >= 'a') and (U[1] <= 'z');
  for I := 1 to Length(U) do
    if not (((U[I] >= 'a') and (U[I] <= 'z')) or ((U[I] >= '0') and (U[I] <= '9')) or (U[I] = '-')) then
      Result := False;
end;

function ReservedUsername(const U: String): Boolean;
begin
  Result := Pos(' ' + U + ' ', ' root daemon bin sys sync games man lp mail news uucp proxy www-data backup list irc nobody systemd-network systemd-resolve messagebus syslog ubuntu ') > 0;
end;

{ ---- wizard -------------------------------------------------------------- }

function OtherAccount: Boolean;
begin
  Result := ForeignAccount;
end;

{ DetectForeignAccount compares Setup's account with the owner of this session's
  desktop. With no desktop to ask, over SSH for one, it reports no difference. }
function DetectForeignAccount: Boolean;
var
  Lines: TArrayOfString;
begin
  Result := PowerShell('$me = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value; ' +
    '$s = (Get-Process -Id $PID).SessionId; ' +
    '$o = @(Get-CimInstance Win32_Process -Filter (''Name=''''explorer.exe'''' AND SessionId='' + $s) | ' +
    'ForEach-Object { (Invoke-CimMethod $_ -MethodName GetOwnerSid).Sid } | Where-Object { $_ }); ' +
    'if ($o.Count -and ($o -notcontains $me)) { ''other'' }', Lines)
    and (GetArrayLength(Lines) = 1) and (Lines[0] = 'other');
end;

{ HandOver offers install.ps1 to the signed-in user: it runs as them and elevates
  only the machine-wide steps. After Run as administrator there is no original
  user to go back to, so the window it opens checks before it installs. }
procedure HandOver;
var
  Command, Script, Local: String;
  Code: Integer;
begin
  Command := 'irm https://lerd.sh/install.ps1 | iex';
  Log('Setup runs as ' + GetUserNameString + ', not as the signed-in user; nothing was installed');
  if SuppressibleMsgBox(FmtMessage(CustomMessage('OtherAccountText'), [GetUserNameString, Command]),
    mbConfirmation, MB_YESNO, IDNO) <> IDYES then
    Exit;
  Local := ExpandConstant('{param:local|}');
  StringChangeEx(Local, '''', '''''', True);
  Script := 'if (([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) ' +
    '{ Write-Host ''' + CustomMessage('OtherAccountElevated') + '''; Write-Host ''' + Command + ''' } else { ';
  if Local <> '' then
    Script := Script + '$env:LERD_SETUP_LOCAL = ''' + Local + '''; ';
  Script := Script + Command + ' }';
  if not ExecAsOriginalUser(PowerShellExe, '-NoProfile -ExecutionPolicy Bypass -NoExit -Command ' + Quote(Script), '', SW_SHOWNORMAL, ewNoWait, Code) then
    MsgBox(SysErrorMessage(Code), mbError, MB_OK);
end;

function InitializeSetup: Boolean;
begin
  SetEnvironmentVariable('WSL_UTF8', '1');
  ForeignAccount := DetectForeignAccount;
  if ForeignAccount and not AppOnly then
  begin
    HandOver;
    Result := False;
    Exit;
  end;
  PickDistro;
  Result := True;
end;

{ The pages take after the setup lerd shows in a terminal: the logo on the left,
  one short question at a time on the right. They ask what `lerd install` would
  ask, and AnswersFile hands it the answers. }
const
  Accent = $1F33EF;
  { The store's list of services, the one the installed lerd reads its own from. }
  StoreIndex = 'https://raw.githubusercontent.com/lerd-env/services/main/schema/3/services/index.json';

type
  TTexts = array of TNewStaticText;
  TRadios = array of TNewRadioButton;
  TWinMsg = record
    Wnd: HWND;
    Msg: LongWord;
    WParam, LParam: Longint;
    Time: LongWord;
    X, Y: Longint;
  end;

var
  { The part of the window that belongs to the page being built. }
  Area: TWinControl;
  AreaWidth, AreaHeight: Integer;
  Starts: array of Integer;
  Mode, Frame: String;
  Muted, Bright, Faint, Green, Back: TColor;
  Lit, Dim, Track, Beam: TBitmapImage;
  LogoHeight: Integer;
  { The page being built, and how far down it is. }
  Page: TWizardPage;
  Y: Integer;
  WelcomePage, ChecksPage, UserPage, SitesPage, PortsPage, DatabasePage, ServicesPage, ToolsPage, ReadyPage: TWizardPage;
  Asked: array of TWizardPage;
  StepLabels: TTexts;
  HelpTexts: TTexts;
  HelpFor: array of TWinControl;
  UserName: TNewEdit;
  Pass, Pass2: TPasswordEdit;
  UserError: TNewStaticText;
  RSite, RPort, RDB: TRadios;
  PortsHelp: TNewStaticText;
  CSvc: array of TNewCheckBox;
  DBNames, SvcNames, UserTools: TArrayOfString;
  NodeBox, McpBox, DumpBox: TNewCheckBox;
  DumpHelp: TNewStaticText;
  ReadyKeys, ReadyValues: TTexts;
  BusyPorts, HighHTTP, HighHTTPS: String;
  PreparingTitle, FinishTitle: TNewStaticText;
  Status, Line, CAText: TNewStaticText;
  Marks, Names: TTexts;
  DetailMemo: TNewMemo;
  DetailsButton, ContinueButton: TNewButton;
  Phase, PhaseLines: Integer;
  LineShown: DWORD;
  Holding: Boolean;

function GetTickCount: DWORD;
  external 'GetTickCount@kernel32.dll stdcall';
function PeekMessage(var Msg: TWinMsg; Wnd: HWND; Min, Max, Remove: LongWord): BOOL;
  external 'PeekMessageW@user32.dll stdcall';
function TranslateMessage(const Msg: TWinMsg): BOOL;
  external 'TranslateMessage@user32.dll stdcall';
function DispatchMessage(const Msg: TWinMsg): Longint;
  external 'DispatchMessageW@user32.dll stdcall';

function CM(const Name: String): String;
begin
  Result := CustomMessage(Name);
end;

function YesNo(Yes: Boolean): String;
begin
  if Yes then Result := 'true' else Result := 'false';
end;

{ ---- building blocks }

{ PictureFile finds a picture: Setup unpacks it, the uninstaller has it installed. }
function PictureFile(const Name: String): String;
begin
  if IsUninstaller then
    Result := ExpandConstant('{app}\ui\') + Name
  else
  begin
    Result := ExpandConstant('{tmp}\') + Name;
    if not FileExists(Result) then
      ExtractTemporaryFile(Name);
  end;
end;

function Picture(Parent: TWinControl; const Name: String; Stretch: Boolean): TBitmapImage;
var
  Png: TPngImage;
begin
  Result := TBitmapImage.Create(Host);
  Result.Parent := Parent;
  Result.AutoSize := not Stretch;
  Result.Stretch := Stretch;
  Png := TPngImage.Create;
  try
    Png.LoadFromFile(PictureFile(Name));
    Result.PngImage := Png;
  finally
    Png.Free;
  end;
end;

function Text(Parent: TWinControl; const S: String; L, T, W: Integer; C: TColor): TNewStaticText;
begin
  Result := TNewStaticText.Create(Host);
  Result.Parent := Parent;
  Result.StyleElements := Result.StyleElements - [seFont];
  Result.Font.Color := C;
  Result.AutoSize := False;
  Result.WordWrap := True;
  Result.ShowAccelChar := False;
  Result.SetBounds(L, T, W, ScaleY(15));
  Result.Caption := S;
  Result.AdjustHeight;
end;

procedure Brand(Parent: TWinControl; T: Integer);
begin
  Text(Parent, 'LERD', 0, T, ScaleX(38), Accent).Font.Style := [fsBold];
  if IsUninstaller then
    Text(Parent, 'uninstall', ScaleX(40), T, ScaleX(100), Muted)
  else
    Text(Parent, 'setup', ScaleX(40), T, ScaleX(100), Muted);
end;

function Title(Parent: TWinControl; const S: String; T, W: Integer): TNewStaticText;
begin
  Result := Text(Parent, S, 0, T, W, Bright);
  Result.Font.Size := 13;
  Result.Font.Style := [fsBold];
  Result.AdjustHeight;
end;

{ Heading fills the top of a page and returns the label that says which step it is. }
function Heading(const S: String; Question: Boolean): TNewStaticText;
begin
  Brand(Area, 0);
  Y := ScaleY(30);
  if Question then
  begin
    Result := Text(Area, ' ', 0, Y, AreaWidth, Muted);
    Y := Y + ScaleY(18);
  end;
  Y := Y + Title(Area, S, Y, AreaWidth).Height + ScaleY(14);
end;

{ NewPage starts a page under the last one. One with a question counts as a step. }
procedure NewPage(const S: String; Question: Boolean);
var
  N, After: Integer;
  Step: TNewStaticText;
begin
  if Page = nil then After := wpWelcome else After := Page.ID;
  Page := CreateCustomPage(After, '', '');
  Area := Page.Surface;
  AreaWidth := Page.SurfaceWidth;
  Step := Heading(S, Question);
  if Question then
  begin
    N := GetArrayLength(Asked);
    SetArrayLength(Asked, N + 1);
    SetArrayLength(StepLabels, N + 1);
    Asked[N] := Page;
    StepLabels[N] := Step;
  end;
end;

{ Centre moves what is on a page to the middle, beside the logo. }
procedure Centre(Surface: TWinControl);
var
  I, D: Integer;
begin
  D := (AreaHeight - Y) div 2;
  if D < 0 then
    D := 0;
  for I := 0 to Surface.ControlCount - 1 do
    Surface.Controls[I].Top := Surface.Controls[I].Top + D;
end;

procedure Para(const S: String);
begin
  Y := Y + Text(Area, S, 0, Y, AreaWidth, Bright).Height + ScaleY(11);
end;

procedure Note(const S: String);
begin
  Y := Y + ScaleY(4) + Text(Area, S, 0, Y + ScaleY(4), AreaWidth, Muted).Height;
end;

{ A click on the line under a choice counts as one on the choice. }
procedure HelpClick(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to GetArrayLength(HelpTexts) - 1 do
    if Sender = HelpTexts[I] then
      if HelpFor[I] is TNewRadioButton then
        TNewRadioButton(HelpFor[I]).Checked := True
      else
        TNewCheckBox(HelpFor[I]).Checked := not TNewCheckBox(HelpFor[I]).Checked;
end;

function Help(Control: TWinControl; const S: String): TNewStaticText;
var
  N: Integer;
begin
  N := GetArrayLength(HelpTexts);
  SetArrayLength(HelpTexts, N + 1);
  SetArrayLength(HelpFor, N + 1);
  Result := Text(Area, S, ScaleX(16), Y, AreaWidth - ScaleX(16), Muted);
  Result.OnClick := @HelpClick;
  HelpTexts[N] := Result;
  HelpFor[N] := Control;
  Y := Y + Result.Height + ScaleY(10);
end;

procedure Radio(var Group: TRadios; const S, About: String);
var
  N: Integer;
  B: TNewRadioButton;
begin
  N := GetArrayLength(Group);
  SetArrayLength(Group, N + 1);
  B := TNewRadioButton.Create(Host);
  B.Parent := Area;
  B.StyleElements := B.StyleElements - [seFont];
  B.Font.Color := Bright;
  B.SetBounds(0, Y, AreaWidth, ScaleY(17));
  B.Caption := S;
  B.Checked := N = 0;
  { Ahead of the help lines, which an arrow key would stop at. }
  B.TabOrder := N;
  Group[N] := B;
  Y := Y + ScaleY(18);
  Help(B, About);
end;

function Check(const S: String; On: Boolean): TNewCheckBox;
begin
  Result := TNewCheckBox.Create(Host);
  Result.Parent := Area;
  Result.StyleElements := Result.StyleElements - [seFont];
  Result.Font.Color := Bright;
  Result.SetBounds(0, Y, AreaWidth, ScaleY(17));
  Result.Caption := S;
  Result.Checked := On;
  Y := Y + ScaleY(18);
end;

procedure Field(Edit: TCustomEdit; const Caption: String);
begin
  Text(Area, Caption, 0, Y, AreaWidth, Bright);
  Edit.Parent := Area;
  Edit.SetBounds(0, Y + ScaleY(17), ScaleX(230), ScaleY(23));
  Y := Y + ScaleY(48);
end;

{ SetLook picks the colours for light or dark, and the logo drawn at the size it
  shows, so the closest one to this DPI. }
procedure SetLook;
var
  Percents: array of Integer;
  I: Integer;
begin
  if IsDarkInstallMode then
  begin
    Mode := 'dark'; Back := StrToColor('#0f1115');
    Muted := StrToColor('#948a8c'); Bright := StrToColor('#f0e8e8');
    Faint := StrToColor('#645c60'); Green := StrToColor('#4ade80');
  end
  else
  begin
    Mode := 'light'; Back := StrToColor('#ffffff');
    Muted := StrToColor('#685e60'); Bright := StrToColor('#20181a');
    Faint := StrToColor('#a89c9e'); Green := StrToColor('#15803d');
  end;
  Percents := [100, 125, 150, 175, 200, 250];
  Frame := '100';
  for I := 0 to 5 do
    if ScaleX(100) >= Percents[I] - 8 then
      Frame := IntToStr(Percents[I]);
end;

{ DrawFrame draws the footer from Foot down and the logo in the L wide space
  before the pages. The dim logo lies over the lit one. }
procedure DrawFrame(L, Foot: Integer);
var
  Footer: TBitmapImage;
begin
  Footer := Picture(Host, 'foot-' + Mode + '.png', True);
  Footer.SetBounds(0, Foot, Host.ClientWidth, Host.ClientHeight - Foot);
  Footer.SendToBack;
  Picture(Host, 'line-' + Mode + '.png', True).SetBounds(0, Foot, Host.ClientWidth, 1);
  Lit := Picture(Host, 'lit-' + Mode + '-' + Frame + '.png', False);
  Dim := Picture(Host, 'dim-' + Mode + '-' + Frame + '.png', False);
  LogoHeight := Lit.Height;
  Lit.SetBounds((L - Lit.Width) div 2, (Foot - LogoHeight) div 2, Lit.Width, LogoHeight);
  Dim.AutoSize := False;
  Dim.SetBounds(Lit.Left, Lit.Top, Lit.Width, LogoHeight);
end;

{ ---- what the questions depend on }

procedure AddService(const Row: String);
var
  Parts: TArrayOfString;
  N: Integer;
begin
  Parts := StringSplit(Row, ['|'], stAll);
  if GetArrayLength(Parts) <> 5 then
    Exit;
  if Parts[0] = 'db' then
  begin
    N := GetArrayLength(DBNames);
    SetArrayLength(DBNames, N + 1);
    DBNames[N] := Parts[1];
  end
  else
  begin
    N := GetArrayLength(SvcNames);
    SetArrayLength(SvcNames, N + 1);
    SvcNames[N] := Parts[1];
  end;
end;

{ ReadMachine asks for the ports in use and the store's default services, with the
  databases that stand in for one of them, in the order lerd lists them. Without an
  answer from the store the page has its defaults of today. }
function ReadMachine: TArrayOfString;
var
  Lines: TArrayOfString;
  I, N: Integer;
begin
  PowerShell('$l = @(Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | ForEach-Object LocalPort); ' +
    '$h = 18080; $s = 18443; while (($l -contains $h) -or ($l -contains $s)) { $h++; $s++ }; ' +
    '''busy|'' + ((80, 443 | Where-Object { $l -contains $_ }) -join '' and ''); ''http|'' + $h; ''https|'' + $s; ' +
    'try { [Net.ServicePointManager]::SecurityProtocol = ''Tls12''; ' +
    '$all = (Invoke-RestMethod -TimeoutSec 8 ''' + StoreIndex + ''').services; ' +
    '$d = @($all | Where-Object default | ForEach-Object name); ' +
    '$db = { $_.category -eq ''databases'' }; ' +
    '$row = { param($k, $s) $v = $s.versions | Where-Object tag -eq $s.default_version | Select-Object -First 1; ' +
      '$t = $s.description.TrimEnd(''.'') + ''.''; if ($v) { $n = $v.label; if (-not $n) { $n = $v.tag }; $t += '' Installs '' + ($n -replace '' \(default\)$'') + ''.'' }; ' +
      '$on = 0; if ($s.category -in ''cache'', ''mail'') { $on = 1 }; ($k, $s.name, $s.label, $t, $on) -join ''|'' }; ' +
    '$all | Where-Object $db | Where-Object { $d -contains $_.name -or ($_.env_role -and $d -contains $_.env_role) } | ' +
      'Sort-Object { if ($_.env_role) { $_.env_role } else { $_.name } }, { [string]$_.env_role } | ForEach-Object { & $row ''db'' $_ }; ' +
    '$all | Where-Object { $_.default -and $_.category -ne ''databases'' } | ForEach-Object { & $row ''svc'' $_ } } catch { }', Lines);
  for I := 0 to GetArrayLength(Lines) - 1 do
    if Pos('busy|', Lines[I]) = 1 then
      BusyPorts := Copy(Lines[I], 6, 20)
    else if Pos('http|', Lines[I]) = 1 then
      HighHTTP := Copy(Lines[I], 6, 5)
    else if Pos('https|', Lines[I]) = 1 then
      HighHTTPS := Copy(Lines[I], 7, 5)
    else
    begin
      N := GetArrayLength(Result);
      SetArrayLength(Result, N + 1);
      Result[N] := Lines[I];
      AddService(Lines[I]);
    end;
  if (GetArrayLength(DBNames) > 0) and (GetArrayLength(SvcNames) > 0) then
    Exit;
  Log('The service store did not answer; offering the built-in list');
  SetArrayLength(DBNames, 0);
  SetArrayLength(SvcNames, 0);
  Result := ['db|mysql|MySQL|MySQL database.|0', 'db|mariadb|MariaDB|MariaDB, in place of MySQL.|0',
    'db|postgres|PostgreSQL|PostgreSQL with PostGIS.|0', 'svc|redis|Redis|Redis in-memory store.|1',
    'svc|mailpit|Mailpit|Mailpit SMTP catcher.|1', 'svc|meilisearch|Meilisearch|Meilisearch search engine.|0',
    'svc|rustfs|RustFS|RustFS S3-compatible object storage.|0'];
  for I := 0 to GetArrayLength(Result) - 1 do
    AddService(Result[I]);
end;

{ ReadUserTools lists the database tools the user has in the distro already. }
procedure ReadUserTools;
begin
  if UserExists and not LerdInstalled then
    CaptureLines(WSLExe, AsUser('for t in mysqldump pg_dump; do p=$(command -v $t); case "$p" in ""|*/lerd/*) ;; *) echo $t;; esac; done'), UserTools);
end;

function HighPorts: Boolean;
begin
  Result := (BusyPorts <> '') and RPort[1].Checked;
end;

function DatabaseName: String;
var
  I: Integer;
begin
  Result := 'none';
  for I := 0 to GetArrayLength(DBNames) - 1 do
    if RDB[I].Checked then
      Result := DBNames[I];
end;

{ DumpTool is the user's own dump tool for the database picked, '' without one. }
function DumpTool: String;
var
  I: Integer;
  Want: String;
begin
  Result := '';
  if DatabaseName = 'none' then
    Exit;
  if Pos('postgres', DatabaseName) = 1 then Want := 'pg_dump' else Want := 'mysqldump';
  for I := 0 to GetArrayLength(UserTools) - 1 do
    if UserTools[I] = Want then
      Result := Want;
end;

{ ---- the progress page }

procedure DrawProgress;
var
  Percent: Integer;
begin
  if Status = nil then
    Exit;
  if Phase < GetArrayLength(Names) then
    Percent := Starts[Phase] + (Starts[Phase + 1] - Starts[Phase]) * PhaseLines div (PhaseLines + 40)
  else
    Percent := 100;
  Beam.Width := Track.Width * Percent div 100;
  { Setup lights the logo from below, the uninstall darkens it from above. }
  if not IsUninstaller then
    Percent := 100 - Percent;
  Dim.Height := LogoHeight * Percent div 100;
  Dim.Visible := Percent > 0;
end;

{ SetPhase moves on to phase N, with the ones before it done. }
procedure SetPhase(N: Integer);
var
  I: Integer;
begin
  Phase := N;
  PhaseLines := 0;
  for I := 0 to GetArrayLength(Names) - 1 do
  begin
    Names[I].Font.Style := [];
    if I < N then
    begin
      Marks[I].Caption := #$2713;
      Names[I].Font.Color := Bright;
    end
    else if I = N then
    begin
      Marks[I].Caption := #$203A;
      Names[I].Font.Color := Bright;
      Names[I].Font.Style := [fsBold];
    end;
  end;
  DrawProgress;
end;

{ ShowLine shows the newest line of output, a few times a second at most: each
  change repaints it, which flickers, and a download redraws its bar in between. }
procedure ShowLine(const S: String);
begin
  if Status = nil then
    Exit;
  if (S = '') or ((GetTickCount - LineShown > 200) and (Copy(S, 1, 1) <> '[')) then
  begin
    Line.Caption := S;
    LineShown := GetTickCount;
  end;
  PhaseLines := PhaseLines + 1;
  DrawProgress;
end;

{ AddDetail appends a line to the details box, keeping the last 1000 lines and the
  newest one in view. }
procedure AddDetail(const S: String);
begin
  if DetailMemo = nil then
    Exit;
  DetailMemo.Lines.Add(S);
  while DetailMemo.Lines.Count > 1000 do
    DetailMemo.Lines.Delete(0);
  SendMessage(DetailMemo.Handle, $00B6 { EM_LINESCROLL }, 0, DetailMemo.Lines.Count);
end;

procedure ShowStatus(const S: String);
begin
  if (Status = nil) or (Status.Caption = S) then
    Exit;
  Status.Caption := S;
  Line.Caption := '';
  if DetailMemo.Lines.Count > 0 then
    AddDetail('');
  AddDetail('==> ' + S);
end;

procedure ShowPhases(Yes: Boolean);
var
  I: Integer;
begin
  for I := 0 to GetArrayLength(Names) - 1 do
  begin
    Names[I].Visible := Yes;
    Marks[I].Visible := Yes;
  end;
end;

procedure DetailsButtonClick(Sender: TObject);
begin
  DetailMemo.Visible := not DetailMemo.Visible;
  ShowPhases(not DetailMemo.Visible);
  if DetailMemo.Visible then
    DetailsButton.Caption := CM('HideDetails')
  else
    DetailsButton.Caption := CM('ShowDetails');
end;

procedure ContinueClick(Sender: TObject);
begin
  Holding := False;
end;

{ AskForCA says what Windows is about to ask, and waits until it was read. }
procedure AskForCA;
var
  Msg: TWinMsg;
  Details: Boolean;
begin
  Details := DetailMemo.Visible;
  Status.Caption := CM('CATitle');
  Line.Caption := '';
  DetailMemo.Visible := False;
  DetailsButton.Visible := False;
  ShowPhases(False);
  CAText.Visible := True;
  ContinueButton.Visible := True;
  EnableWindow(WizardForm.Handle, True);
  WizardForm.ActiveControl := ContinueButton;
  Holding := True;
  while Holding do
    if PeekMessage(Msg, 0, 0, 0, 1) then
    begin
      { A loop of its own does not press the default button on Enter. }
      if (Msg.Msg = $0100 { WM_KEYDOWN }) and (Msg.WParam = 13) then
        Holding := False;
      TranslateMessage(Msg);
      DispatchMessage(Msg);
    end
    else
      Sleep(20);
  ContinueButton.Visible := False;
  CAText.Visible := False;
  DetailsButton.Visible := True;
  DetailMemo.Visible := Details;
  ShowPhases(not Details);
  Status.Caption := CM('StepCA');
end;

{ CreateProgress puts the bar, the phases and the details on Area. How much a step
  prints is the only sign of how far along it is, between its Starts and the next. }
procedure CreateProgress(const Phases: TArrayOfString; const Percents: array of Integer);
var
  I: Integer;
begin
  SetArrayLength(Starts, GetArrayLength(Percents));
  for I := 0 to GetArrayLength(Percents) - 1 do
    Starts[I] := Percents[I];
  Brand(Area, 0);
  Status := Text(Area, ' ', 0, ScaleY(30), AreaWidth, Bright);
  Track := Picture(Area, 'track-' + Mode + '.png', True);
  Track.SetBounds(0, ScaleY(54), AreaWidth, ScaleY(4));
  Beam := Picture(Area, 'beam.png', True);
  Beam.SetBounds(0, ScaleY(54), 0, ScaleY(4));
  Line := Text(Area, ' ', 0, ScaleY(64), AreaWidth, Muted);
  Line.WordWrap := False;
  Y := ScaleY(90);
  SetArrayLength(Marks, GetArrayLength(Phases));
  SetArrayLength(Names, GetArrayLength(Phases));
  DetailMemo := TNewMemo.Create(Host);
  DetailMemo.Parent := Area;
  DetailMemo.Visible := False;
  DetailMemo.SetBounds(0, Y, AreaWidth, ScaleY(20) * 9);
  DetailMemo.ReadOnly := True;
  DetailMemo.WordWrap := True;
  DetailMemo.ScrollBars := ssVertical;
  DetailMemo.Font.Name := 'Consolas';
  DetailMemo.Font.Size := 8;
  for I := 0 to GetArrayLength(Phases) - 1 do
  begin
    Marks[I] := Text(Area, ' ', 0, Y + ScaleY(20) * I, ScaleX(16), Green);
    Marks[I].Font.Style := [fsBold];
    Names[I] := Text(Area, Phases[I], ScaleX(19), Y + ScaleY(20) * I, AreaWidth - ScaleX(19), Faint);
  end;
  Y := Y + ScaleY(20) * 9 + ScaleY(10);
  DetailsButton := TNewButton.Create(Host);
  DetailsButton.Parent := Area;
  DetailsButton.SetBounds(0, Y, ScaleX(96), ScaleY(25));
  DetailsButton.Caption := CM('ShowDetails');
  DetailsButton.OnClick := @DetailsButtonClick;
  Y := Y + DetailsButton.Height;
end;

procedure CreateProgressPage;
var
  Phases: TArrayOfString;
begin
  Area := WizardForm.InstallingPage;
  AreaWidth := WizardForm.InnerNotebook.Width;
  WizardForm.StatusLabel.Visible := False;
  WizardForm.FilenameLabel.Visible := False;
  WizardForm.ProgressGauge.Visible := False;
  CAText := Text(Area, CM('CAPrompt'), 0, ScaleY(90), AreaWidth, Bright);
  CAText.Visible := False;
  if AppOnly then
  begin
    Phases := ['Desktop app'];
    CreateProgress(Phases, [0, 100]);
  end
  else
  begin
    Phases := ['WSL', 'Ubuntu', 'Linux packages', 'Desktop app', 'Lerd', 'Windows integration', 'Start'];
    { Lerd itself is most of the wait. }
    CreateProgress(Phases, [0, 10, 25, 37, 45, 82, 90, 100]);
  end;
  Centre(Area);
  ContinueButton := TNewButton.Create(Host);
  ContinueButton.Parent := WizardForm;
  ContinueButton.SetBounds(WizardForm.NextButton.Left, WizardForm.NextButton.Top, WizardForm.NextButton.Width, WizardForm.NextButton.Height);
  ContinueButton.Caption := CM('Continue');
  ContinueButton.OnClick := @ContinueClick;
  ContinueButton.Visible := False;
end;

{ ---- the pages }

procedure CheckRow(Done: Boolean; const Name, S: String);
begin
  if Done then
    Text(Area, #$2713, 0, Y, ScaleX(16), Green)
  else
    Text(Area, #$2193, 0, Y, ScaleX(16), Accent);
  Text(Area, Name, ScaleX(19), Y, AreaWidth - ScaleX(19), Bright);
  Y := Y + ScaleY(17);
  Y := Y + Text(Area, S, ScaleX(19), Y, AreaWidth - ScaleX(19), Muted).Height + ScaleY(9);
end;

{ CreateChecksPage lists what is here already and what Setup adds. }
procedure CreateChecksPage;
var
  HasWSL: Boolean;
begin
  NewPage(CM('ChecksTitle'), False);
  if MirroredSupported then
    CheckRow(True, 'Windows', CM('CheckWindows'))
  else
    CheckRow(True, 'Windows', CM('CheckNoMirrored'));
  if FeaturesOn then
    CheckRow(True, 'WSL features', CM('CheckFeaturesOn'))
  else
    CheckRow(False, 'WSL features', CM('CheckFeaturesOff'));
  HasWSL := FeaturesOn and WSLReady;
  if HasWSL then
    CheckRow(True, 'WSL', CM('CheckInstalled'))
  else
    CheckRow(False, 'WSL', CM('CheckWSL'));
  if UserExists then
    CheckRow(True, 'Ubuntu', FmtMessage(CM('CheckDistroUserUsed'), [Distro, LinuxUser]))
  else if HasWSL and DistroInstalled then
    CheckRow(True, 'Ubuntu', FmtMessage(CM('CheckDistroUsed'), [Distro]))
  else
    CheckRow(False, 'Ubuntu', FmtMessage(CM('CheckDistro'), [Distro]));
  if LerdGone then
    CheckRow(False, 'Lerd', CM('CheckLerdKept'))
  else if LerdInstalled then
    CheckRow(True, 'Lerd', CM('CheckLerdUsed'))
  else
    CheckRow(False, 'Lerd', CM('CheckLerd'));
  Centre(Area);
  ChecksPage := Page;
end;

procedure CreateUserPage;
begin
  NewPage(CM('UserTitle'), True);
  Para(CM('UserWhy'));
  UserName := TNewEdit.Create(WizardForm);
  Field(UserName, CM('UserName'));
  UserName.Text := LinuxUsername(GetUserNameString);
  Pass := TPasswordEdit.Create(WizardForm);
  Field(Pass, CM('UserPassword'));
  Pass2 := TPasswordEdit.Create(WizardForm);
  Field(Pass2, CM('UserPasswordConfirm'));
  UserError := Text(Area, ' ', 0, Y, AreaWidth, Accent);
  Y := Y + ScaleY(30);
  Centre(Area);
  UserPage := Page;
end;

procedure CreateQuestions;
var
  Rows, Parts: TArrayOfString;
  I, N: Integer;
begin
  if FeaturesOn and not LerdInstalled then
    Rows := ReadMachine;

  NewPage(CM('SitesTitle'), True);
  SitesPage := Page;
  Radio(RSite, CM('SitesTest'), CM('SitesTestHelp'));
  Radio(RSite, CM('SitesLocalhost'), CM('SitesLocalhostHelp'));
  Centre(Area);

  NewPage(CM('PortsTitle'), True);
  PortsPage := Page;
  Radio(RPort, CM('PortsLow'), FmtMessage(CM('PortsLowHelp'), [BusyPorts]));
  Radio(RPort, FmtMessage(CM('PortsHigh'), [HighHTTP, HighHTTPS]), FmtMessage(CM('PortsHighHelp'), ['https://myapp.test:' + HighHTTPS]));
  PortsHelp := HelpTexts[GetArrayLength(HelpTexts) - 1];
  Centre(Area);

  NewPage(CM('DatabaseTitle'), True);
  DatabasePage := Page;
  for I := 0 to GetArrayLength(Rows) - 1 do
  begin
    Parts := StringSplit(Rows[I], ['|'], stAll);
    if Parts[0] = 'db' then
      Radio(RDB, Parts[2], Parts[3]);
  end;
  Radio(RDB, CM('DatabaseNone'), CM('DatabaseNoneHelp'));
  Note(CM('MoreLater'));
  Centre(Area);

  NewPage(CM('ServicesTitle'), True);
  ServicesPage := Page;
  for I := 0 to GetArrayLength(Rows) - 1 do
  begin
    Parts := StringSplit(Rows[I], ['|'], stAll);
    if Parts[0] <> 'svc' then
      Continue;
    N := GetArrayLength(CSvc);
    SetArrayLength(CSvc, N + 1);
    CSvc[N] := Check(Parts[2], Parts[4] = '1');
    Help(CSvc[N], Parts[3]);
  end;
  Note(CM('MoreLater'));
  Centre(Area);

  NewPage(CM('ToolsTitle'), True);
  ToolsPage := Page;
  NodeBox := Check(CM('ToolsNode'), True);
  Help(NodeBox, CM('ToolsNodeHelp'));
  McpBox := Check(CM('ToolsMCP'), True);
  Help(McpBox, CM('ToolsMCPHelp'));
  DumpBox := Check(' ', False);
  DumpHelp := Help(DumpBox, FmtMessage(CM('ToolsDumpHelp'), ['mysql', 'mysqldump']));
  Centre(Area);
end;

procedure CreateReadyPage;
var
  Keys: TArrayOfString;
  I: Integer;
begin
  NewPage(CM('ReadyTitle'), True);
  ReadyPage := Page;
  Keys := ['Linux', 'User', 'Sites', 'Database', 'Services', 'Tools', 'Windows'];
  SetArrayLength(ReadyKeys, GetArrayLength(Keys));
  SetArrayLength(ReadyValues, GetArrayLength(Keys));
  for I := 0 to GetArrayLength(Keys) - 1 do
  begin
    ReadyKeys[I] := Text(Area, Keys[I], 0, Y, ScaleX(80), Muted);
    ReadyValues[I] := Text(Area, ' ', ScaleX(84), Y, AreaWidth - ScaleX(84), Bright);
  end;
  Y := Y + ScaleY(210);
  Centre(Area);
end;

procedure InitializeWizard;
var
  Foot, L, W: Integer;
begin
  Host := WizardForm;
  { Every probe below asks wsl.exe, which can boot the distro; an app update
    has no business there. }
  if AppOnly then
    FeaturesOn := True
  else
    FeaturesOn := WSLFeaturesEnabled;
  if not AppOnly and FeaturesOn and WSLInstalled and DistroInstalled then
    LinuxUser := ExistingUser;
  UserExists := LinuxUser <> '';
  LerdInstalled := AppOnly or (UserExists and LerdInstalledFor(LinuxUser, LerdGone));
  ReadUserTools;

  SetLook;
  Foot := WizardForm.NextButton.Top - ScaleY(12);
  L := ScaleX(302);
  W := WizardForm.ClientWidth - L - ScaleX(34);
  WizardForm.MainPanel.Visible := False;
  WizardForm.WizardBitmapImage2.Visible := False;
  WizardForm.OuterNotebook.SetBounds(L, 0, W, Foot);
  WizardForm.InnerNotebook.SetBounds(0, 0, W, Foot);
  AreaHeight := Foot;
  DrawFrame(L, Foot);

  NewPage(CM('WelcomeTitle'), False);
  WelcomePage := Page;
  Para(CM('WelcomeWhat'));
  Para(CM('WelcomeHow'));
  Para(CM('WelcomeNext'));
  Centre(Area);
  CreateChecksPage;
  CreateUserPage;
  CreateQuestions;
  CreateReadyPage;
  CreateProgressPage;

  Brand(WizardForm.PreparingPage, Foot div 2 - ScaleY(90));
  PreparingTitle := Title(WizardForm.PreparingPage, CM('StepFeatures'), Foot div 2 - ScaleY(60), W);
  WizardForm.PreparingErrorBitmapImage.SetBounds(-ScaleX(100), 0, 1, 1);
  WizardForm.PreparingLabel.StyleElements := WizardForm.PreparingLabel.StyleElements - [seFont];
  WizardForm.PreparingLabel.Font.Color := Bright;
  WizardForm.PreparingLabel.SetBounds(0, Foot div 2 - ScaleY(22), W, ScaleY(15));
  WizardForm.PreparingYesRadio.Left := 0;
  WizardForm.PreparingYesRadio.Width := W;
  WizardForm.PreparingNoRadio.Left := 0;
  WizardForm.PreparingNoRadio.Width := W;
  WizardForm.FinishedHeadingLabel.Visible := False;
  Brand(WizardForm.FinishedPage, Foot div 2 - ScaleY(130));
  FinishTitle := Title(WizardForm.FinishedPage, CM('DoneTitle'), Foot div 2 - ScaleY(100), W);
end;

function ShouldSkipPage(PageID: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  if PageID = WelcomePage.ID then
    Result := AppOnly or ResumeRun
  else if PageID = ChecksPage.ID then
    Result := AppOnly
  { Asked for after the restart, so nothing is typed twice. }
  else if PageID = UserPage.ID then
    Result := AppOnly or not FeaturesOn or UserExists
  else if PageID = PortsPage.ID then
    Result := not FeaturesOn or LerdInstalled or (BusyPorts = '')
  else if PageID = ReadyPage.ID then
    Result := AppOnly or not FeaturesOn
  else
    for I := 0 to GetArrayLength(Asked) - 1 do
      if PageID = Asked[I].ID then
        Result := not FeaturesOn or LerdInstalled;
end;

function UserProblem: String;
var
  U: String;
begin
  U := Trim(UserName.Text);
  Result := '';
  if not ValidUsername(U) then
    Result := CM('BadUserName')
  else if ReservedUsername(U) then
    Result := FmtMessage(CM('ReservedUserName'), [U])
  else if Pass.Text = '' then
    Result := CM('EmptyPassword')
  else if Pass.Text <> Pass2.Text then
    Result := CM('PasswordMismatch');
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var
  Problem: String;
begin
  Result := True;
  if CurPageID <> UserPage.ID then
    Exit;
  Problem := UserProblem;
  UserError.Caption := Problem;
  UserError.AdjustHeight;
  Result := Problem = '';
  if Result then
    LinuxUser := Trim(UserName.Text);
end;

procedure FillPorts;
begin
  if RSite[0].Checked then
    PortsHelp.Caption := FmtMessage(CM('PortsHighHelp'), ['https://myapp.test:' + HighHTTPS])
  else
    PortsHelp.Caption := FmtMessage(CM('PortsHighHelp'), ['http://myapp.localhost:' + HighHTTP]);
end;

procedure FillTools;
var
  Client: String;
begin
  DumpBox.Visible := DumpTool <> '';
  DumpHelp.Visible := DumpBox.Visible;
  if DumpTool = 'pg_dump' then Client := 'psql' else Client := 'mysql';
  DumpBox.Caption := FmtMessage(CM('ToolsDump'), [DumpTool]);
  DumpHelp.Caption := FmtMessage(CM('ToolsDumpHelp'), [Client, DumpTool]);
end;

procedure FillReady;
var
  I, T: Integer;
  S: String;
begin
  if DistroInstalled then
    ReadyValues[0].Caption := FmtMessage(CM('ReadyLinuxUsed'), [Distro])
  else
    ReadyValues[0].Caption := FmtMessage(CM('ReadyLinuxNew'), [Distro]);
  if UserExists then
    ReadyValues[1].Caption := FmtMessage(CM('ReadyUserUsed'), [LinuxUser])
  else
    ReadyValues[1].Caption := FmtMessage(CM('ReadyUserNew'), [LinuxUser]);

  if RSite[0].Checked then S := CM('ReadyTest') else S := CM('SitesLocalhost');
  if HighPorts then
    S := FmtMessage(CM('ReadyPorts'), [S, HighHTTP, HighHTTPS]);
  ReadyValues[2].Caption := S;

  for I := 0 to GetArrayLength(RDB) - 1 do
    if RDB[I].Checked then
      ReadyValues[3].Caption := RDB[I].Caption;

  S := '';
  for I := 0 to GetArrayLength(CSvc) - 1 do
    if CSvc[I].Checked then
    begin
      if S <> '' then
        S := S + ', ';
      S := S + CSvc[I].Caption;
    end;
  if S = '' then
    S := CM('ReadyNone');
  ReadyValues[4].Caption := S;

  if NodeBox.Checked then S := CM('ReadyNodeOn') else S := CM('ReadyNodeOff');
  if (DumpTool <> '') and DumpBox.Checked then
    S := S + NL + DumpBox.Caption;
  if McpBox.Checked then
    S := S + NL + CM('ReadyMCP');
  ReadyValues[5].Caption := S;
  ReadyValues[6].Caption := CM('ReadyWindows');
  if LerdInstalled then
    for I := 2 to 5 do
      ReadyValues[I].Caption := CM('ReadyKept');

  T := ReadyKeys[0].Top;
  for I := 0 to GetArrayLength(ReadyKeys) - 1 do
  begin
    ReadyValues[I].AdjustHeight;
    ReadyKeys[I].Top := T;
    ReadyValues[I].Top := T;
    T := T + ReadyValues[I].Height + ScaleY(9);
  end;
end;

{ ShowStep numbers the page among the questions this machine gets. }
procedure ShowStep(PageID: Integer);
var
  I, N, All: Integer;
begin
  for I := 0 to GetArrayLength(Asked) - 1 do
    if not ShouldSkipPage(Asked[I].ID) then
      All := All + 1;
  for I := 0 to GetArrayLength(Asked) - 1 do
  begin
    if not ShouldSkipPage(Asked[I].ID) then
      N := N + 1;
    if (Asked[I].ID = PageID) and (All > 1) then
      StepLabels[I].Caption := FmtMessage(CM('StepOf'), [IntToStr(N), IntToStr(All)]);
  end;
end;

{ PrepareToInstall enables the WSL features. They only take effect after a
  restart, so Setup registers itself to resume at the next login and stops
  here, which makes Inno offer the restart. }
{ Remember notes what Setup changed in Windows, for the uninstall to offer or take
  back. What an earlier run noted stays: by now it finds its own work there. }
procedure Remember(const Name, Value: String);
var
  Old: String;
begin
  if not RegQueryStringValue(HKCU, LerdKey, Name, Old) then
    RegWriteStringValue(HKCU, LerdKey, Name, Value);
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  Lines: TArrayOfString;
  Resume: String;
begin
  Result := '';
  if FeaturesOn then
    Exit;
  PreparingTitle.Caption := CustomMessage('StepFeatures');
  if PowerShell('Get-WindowsOptionalFeature -Online | Where-Object { $_.State -ne ''Enabled'' -and ' +
    '$_.FeatureName -in ''Microsoft-Windows-Subsystem-Linux'', ''VirtualMachinePlatform'' } | ForEach-Object { $_.FeatureName }', Lines)
    and (GetArrayLength(Lines) > 0) then
    Remember('Features', StringJoin(',', Lines));
  if not PowerShell('Enable-WindowsOptionalFeature -Online -NoRestart -All -FeatureName Microsoft-Windows-Subsystem-Linux, VirtualMachinePlatform | Out-Null', Lines) then
  begin
    PreparingTitle.Caption := CustomMessage('FeaturesFailed');
    Result := FmtMessage(CustomMessage('ErrExit'), [CustomMessage('StepFeatures'), '1']);
    Exit;
  end;
  { The downloaded Setup may not be where it was after the restart. }
  Resume := ExpandConstant('{commonappdata}\Lerd\Install-Lerd.exe');
  ForceDirectories(ExtractFileDir(Resume));
  if not CopyFile(ExpandConstant('{srcexe}'), Resume, False) then
    Resume := ExpandConstant('{srcexe}');
  RegWriteStringValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\RunOnce', 'lerd-setup',
    '"' + Resume + '" /resume');
  NeedsRestart := True;
  PreparingTitle.Caption := CustomMessage('RestartTitle');
  Result := CustomMessage('RestartText');
end;

{ ---- install steps ------------------------------------------------------- }

function DownloadProgress(const Url, FileName: String; const Progress, ProgressMax: Int64): Boolean;
begin
  if ProgressMax > 0 then
    ShowLine(FmtMessage(CustomMessage('StepDownload'), [DownloadName,
      IntToStr(Progress div 1048576), IntToStr(ProgressMax div 1048576)]));
  Result := True;
end;

{ EnsureWSL installs WSL from Microsoft's GitHub release. The wsl.exe Windows
  ships is a stub, and its Store-based install is unreliable. }
function EnsureWSL: Boolean;
var
  Lines: TArrayOfString;
  Arch, Msi: String;
  Code, I: Integer;
  Had: Boolean;
begin
  Result := WSLReady;
  if Result then
    Exit;
  SetStatus(CustomMessage('StepWSL'));
  if IsArm64 then
    Arch := 'arm64'
  else
    Arch := 'x64';
  if not PowerShell('[Net.ServicePointManager]::SecurityProtocol = ''Tls12''; ' +
    '(Invoke-RestMethod https://api.github.com/repos/microsoft/WSL/releases/latest).assets | ' +
    'Where-Object { $_.name -like ''*.' + Arch + '.msi'' } | Select-Object -First 1 -ExpandProperty browser_download_url', Lines)
    or (GetArrayLength(Lines) = 0) then
  begin
    Failed := 'No WSL ' + Arch + ' MSI found in the latest github.com/microsoft/WSL release';
    Exit;
  end;
  AddDetail('Downloading ' + Lines[0]);
  DownloadName := 'WSL';
  try
    DownloadTemporaryFile(Lines[0], 'lerd-wsl.msi', '', @DownloadProgress);
  except
    Failed := GetExceptionMessage;
    Exit;
  end;
  Msi := ExpandConstant('{tmp}\lerd-wsl.msi');
  Had := WSLInstalled;
  ShowLine('');
  Log('Running msiexec on ' + Msi);
  AddDetail('Installing the WSL package (msiexec)');
  if not Exec(ExpandConstant('{sys}\msiexec.exe'), '/i ' + Quote(Msi) + ' /qn /norestart', '', SW_HIDE, ewWaitUntilTerminated, Code)
    or ((Code <> 0) and (Code <> 3010)) then
  begin
    Failed := FmtMessage(CustomMessage('ErrExit'), [CustomMessage('StepWSL'), IntToStr(Code)]);
    Exit;
  end;
  if not Had then
    Remember('WSL', '1');
  { msiexec returns before Windows Installer finishes registering WSL, and the
    stub asked in that window offers to install WSL all over again. }
  for I := 1 to 60 do
  begin
    if WSLReady then
    begin
      Result := True;
      Exit;
    end;
    Sleep(2000);
  end;
  Failed := CustomMessage('ErrWSLNotReady');
end;

function EnsureDistro: Boolean;
begin
  Result := DistroInstalled or
    Run(FmtMessage(CustomMessage('StepDistro'), [Distro]), WSLExe, '--install -d ' + Distro + ' --no-launch --web-download');
end;

{ MarkProvisioned makes Uid the distro's default user and tells WSL its
  first-run setup is done, so the distro never asks for a user of its own. }
procedure MarkProvisioned(Uid: Integer);
var
  Keys: TArrayOfString;
  Name: String;
  I: Integer;
begin
  if not RegGetSubkeyNames(HKCU, LxssKey, Keys) then
    Exit;
  for I := 0 to GetArrayLength(Keys) - 1 do
    if RegQueryStringValue(HKCU, LxssKey + '\' + Keys[I], 'DistributionName', Name) and (CompareText(Name, Distro) = 0) then
    begin
      RegWriteDWordValue(HKCU, LxssKey + '\' + Keys[I], 'DefaultUid', Uid);
      RegWriteDWordValue(HKCU, LxssKey + '\' + Keys[I], 'RunOOBE', 0);
    end;
end;

{ EnsureUser gives the distro a sudo user and systemd, and makes that user the
  default. The password reaches chpasswd through WSLENV, so it never shows up
  on a command line or on disk. Both wsl.conf settings need the distro
  restarted, which --terminate does. }
function EnsureUser: Boolean;
var
  Status, WSLEnv: String;
  Lines: TArrayOfString;
begin
  Status := FmtMessage(CustomMessage('StepUser'), [LinuxUser]);
  if not UserExists then
  begin
    if not Run(Status, WSLExe, AsRoot('useradd -m -s /bin/bash -G sudo ' + LinuxUser)) then
    begin
      Result := False;
      Exit;
    end;
    WSLEnv := GetEnv('WSLENV');
    SetEnvironmentVariable('LERD_SETUP_PW', Pass.Text);
    if WSLEnv = '' then
      SetEnvironmentVariable('WSLENV', 'LERD_SETUP_PW')
    else
      SetEnvironmentVariable('WSLENV', WSLEnv + ':LERD_SETUP_PW');
    Result := Run(Status, WSLExe, AsRoot('printf ''%s:%s\n'' ' + LinuxUser + ' "$LERD_SETUP_PW" | chpasswd'));
    SetEnvironmentVariable('LERD_SETUP_PW', '');
    SetEnvironmentVariable('WSLENV', WSLEnv);
    if not Result then
      Exit;
    UserExists := True;
  end;
  Result := Run(Status, WSLExe, AsRoot('f=/etc/wsl.conf; touch $f' + #10 +
      'grep -q ''^systemd=true'' $f || printf ''\n[boot]\nsystemd=true\n'' >> $f' + #10 +
      'grep -q ''^default='' $f || printf ''\n[user]\ndefault=' + LinuxUser + '\n'' >> $f'))
    and (CaptureLines(WSLExe, '-d ' + Distro + ' -u root --exec id -u ' + LinuxUser, Lines) = 0)
    and Run(Status, WSLExe, '--terminate ' + Distro);
  if Result then
    MarkProvisioned(StrToIntDef(Lines[0], 1000));
end;

{ InstallPackages installs the packages lerd's installer checks for, and turns
  on linger, because with no terminal its offer to do both reads as "no" and it
  stops without Podman. Keep the list in step with install.sh and the WSL guide. }
{ InstallPackages also adds what was missing to the list lerd keeps of the packages
  it installed, which both uninstalls offer to take back. curl, git and unzip are
  left out: by then the user may count on them. }
function InstallPackages: Boolean;
begin
  Result := Run(CustomMessage('StepPackages'), WSLExe, AsRoot(
    'export DEBIAN_FRONTEND=noninteractive' + #10 +
    'new=$(for p in podman uidmap fuse-overlayfs slirp4netns libnss3-tools; do dpkg-query -W -f ''${Status}'' $p 2>/dev/null | grep -q ''ok installed'' || echo $p; done)' + #10 +
    '{ ! command -v apt-get >/dev/null || { apt-get update -q && apt-get install -y -q podman uidmap fuse-overlayfs slirp4netns curl git unzip libnss3-tools; }; } && ' +
    '{ [ -z "$new" ] || ! command -v apt-get >/dev/null || for p in $new; do echo $p; done | su ' + LinuxUser + ' -c ''mkdir -p ~/.local/share/lerd && cat >> ~/.local/share/lerd/installed-packages''; } && ' +
    'loginctl enable-linger ' + LinuxUser));
end;

{ ---- .wslconfig }

function WSLConfigFile: String;
begin
  Result := GetEnv('USERPROFILE') + '\.wslconfig';
end;

function ReadWSLConfig: TArrayOfString;
begin
  if not LoadStringsFromFile(WSLConfigFile, Result) then
    SetArrayLength(Result, 0);
end;

function Holds(const Lines: TArrayOfString; const S: String): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to GetArrayLength(Lines) - 1 do
    if Trim(Lines[I]) = Trim(S) then
      Result := True;
end;

function KeyOf(const L: String): String;
begin
  Result := '';
  if Pos('=', L) > 0 then
    Result := Trim(Copy(L, 1, Pos('=', L) - 1));
end;

{ NoteWSLConfig records the lines lerd added to .wslconfig since Before, each with
  the line it replaced after a tab. }
procedure NoteWSLConfig(const Before: TArrayOfString);
var
  Now: TArrayOfString;
  Noted, Old: String;
  I, J: Integer;
begin
  Now := ReadWSLConfig;
  if not RegQueryStringValue(HKCU, LerdKey, 'WSLConfig', Noted) then
    Noted := '';
  for I := 0 to GetArrayLength(Now) - 1 do
    if (Trim(Now[I]) <> '') and not Holds(Before, Now[I]) then
    begin
      Old := '';
      for J := 0 to GetArrayLength(Before) - 1 do
        if (KeyOf(Before[J]) <> '') and (KeyOf(Before[J]) = KeyOf(Now[I])) then
          Old := Trim(Before[J]);
      Noted := Noted + Trim(Now[I]) + #9 + Old + #10;
    end;
  if Noted <> '' then
    RegWriteStringValue(HKCU, LerdKey, 'WSLConfig', Noted);
end;

{ RestoreWSLConfig takes those lines back, a section only when nothing else is in
  it, and the file when nothing is left. A line the user changed since stays. }
procedure RestoreWSLConfig;
var
  Lines, Kept, Rows, Parts: TArrayOfString;
  Noted, L: String;
  I, J, N, K: Integer;
  Ours: Boolean;
begin
  if not RegQueryStringValue(HKCU, LerdKey, 'WSLConfig', Noted) then
    Exit;
  Lines := ReadWSLConfig;
  Rows := StringSplit(Noted, [#10], stExcludeEmpty);
  for K := 1 to 2 do
  begin
    N := 0;
    SetArrayLength(Kept, GetArrayLength(Lines));
    for I := 0 to GetArrayLength(Lines) - 1 do
    begin
      L := Lines[I];
      Ours := False;
      for J := 0 to GetArrayLength(Rows) - 1 do
      begin
        Parts := StringSplit(Rows[J], [#9], stAll);
        if Trim(L) <> Parts[0] then
          Continue;
        if Copy(Parts[0], 1, 1) <> '[' then
        begin
          Ours := (GetArrayLength(Parts) < 2) or (Parts[1] = '');
          if not Ours then
            L := Parts[1];
        end
        { Once the keys are gone: a header with another one, or the end, after it. }
        else if K = 2 then
          Ours := (I = GetArrayLength(Lines) - 1) or (Trim(Lines[I + 1]) = '') or (Copy(Trim(Lines[I + 1]), 1, 1) = '[');
        Break;
      end;
      if not Ours then
      begin
        Kept[N] := L;
        N := N + 1;
      end;
    end;
    SetArrayLength(Kept, N);
    Lines := Kept;
  end;
  if Trim(StringJoin('', Lines)) = '' then
    DeleteFile(WSLConfigFile)
  else
    SaveStringsToFile(WSLConfigFile, Lines, False);
end;

function GrantSudo: Boolean;
var
  Lines: TArrayOfString;
begin
  Result := CaptureLines(WSLExe, AsRoot('printf ''%s ALL=(ALL) NOPASSWD:ALL\n'' ' + LinuxUser + ' > ' + SudoersDropIn +
    ' && chmod 0440 ' + SudoersDropIn), Lines) = 0;
  if not Result then
    Failed := FmtMessage(CustomMessage('ErrExit'), ['sudo', '1']);
end;

procedure RemoveSudoers;
var
  Lines: TArrayOfString;
begin
  CaptureLines(WSLExe, AsRoot('rm -f ' + SudoersDropIn), Lines);
end;

{ AnswersFile writes the pages' answers down for `lerd install --answers`, '' when
  lerd is there already and keeps its own. }
function AnswersFile: String;
var
  S, Picked: String;
  I: Integer;
begin
  Result := '';
  if LerdInstalled then
    Exit;
  if RSite[0].Checked then S := 'sites: test' else S := 'sites: localhost';
  if HighPorts then
    S := S + #10 + 'http_port: ' + HighHTTP + #10 + 'https_port: ' + HighHTTPS;
  S := S + #10 + 'database: ' + DatabaseName;
  for I := 0 to GetArrayLength(CSvc) - 1 do
    if CSvc[I].Checked then
    begin
      if Picked <> '' then
        Picked := Picked + ', ';
      Picked := Picked + SvcNames[I];
    end;
  S := S + #10 + 'services: [' + Picked + ']';
  S := S + #10 + 'node: ' + YesNo(NodeBox.Checked) + #10 + 'mcp: ' + YesNo(McpBox.Checked);
  if DumpTool <> '' then
    S := S + #10 + 'client_tools: ' + YesNo(DumpBox.Checked);
  Log('Answers:' + #10 + S);
  Result := ExpandConstant('{tmp}\lerd-answers.yaml');
  if not SaveStringToFile(Result, AnsiString(S + #10), False) then
    RaiseException('Could not write ' + Result);
end;

{ TrustCA imports lerd's root CA into the Windows user's Root store, which makes
  Windows ask the user to confirm. wsl:setup does the same, but its certutil
  starts deep in a chain of hidden processes and its dialog opens behind Setup,
  where nobody sees it. Started from Setup it comes to the front; once the CA
  is in the store, wsl:setup's import has nothing left to ask. Declining is not
  a failure: the sites still work, with a browser warning. }
function TrustCA: Boolean;
var
  Lines: TArrayOfString;
  Crt: String;
  Code: Integer;
begin
  Result := True;
  if not LerdInstalled and RSite[1].Checked then
    Exit;
  Crt := ExpandConstant('{tmp}\lerd-rootCA.crt');
  { No CA means .localhost mode, which has no certificates to trust. mkcert's
    CAROOT is read directly: Lerd no longer ships mkcert to ask for it. }
  if CaptureLines(WSLExe, AsUser('cp "${CAROOT:-${XDG_DATA_HOME:-$HOME/.local/share}/mkcert}/rootCA.pem" "$(wslpath ''' + Crt + ''')"'), Lines) <> 0 then
    Exit;
  if not PowerShell('$c = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2 ''' + Crt + '''; ' +
    '$c.Thumbprint; if (Test-Path (''Cert:\CurrentUser\Root\'' + $c.Thumbprint)) { ''trusted'' }', Lines)
    or (GetArrayLength(Lines) = 0) then
    Exit;
  { Uninstall takes back exactly this certificate and no other mkcert CA. }
  RegWriteStringValue(HKCU, LerdKey, 'CAThumbprint', Lines[0]);
  if (GetArrayLength(Lines) > 1) and (Lines[1] = 'trusted') then
    Exit;
  SetStatus(CustomMessage('StepCA'));
  if not WizardSilent then
    AskForCA;
  if not Exec(ExpandConstant('{sys}\certutil.exe'), '-addstore -user -f Root ' + Quote(Crt), '', SW_HIDE, ewWaitUntilTerminated, Code)
    or (Code <> 0) then
  begin
    Log(Format('certutil exited with %d', [Code]));
    AddDetail(CustomMessage('CADeclined'));
    Warnings := Warnings + NL + CustomMessage('WarningMark') + ' ' + CustomMessage('CADeclined');
  end;
end;

{ InstallLerd runs lerd's own installer inside the distro, so Windows gets what
  every Linux machine gets. /local=<folder> (or LERD_SETUP_LOCAL) names a
  Windows folder holding install.sh, lerd and lerd.exe, to test a build before
  it is released. }
function InstallLerd: Boolean;
var
  Local, Script, Answers: String;
begin
  Answers := AnswersFile;
  if Answers <> '' then
    Answers := ' --answers "$(wslpath ''' + Answers + ''')"';
  Local := ExpandConstant('{param:local|}');
  if Local = '' then
    Local := GetEnv('LERD_SETUP_LOCAL');
  if Local <> '' then
    Script := 'cd "$(wslpath ''' + Local + ''')" && bash install.sh --local ./lerd' + Answers
  else
    { Windows support arrives in 1.38, so until it is stable the beta line is
      installed, with install.sh from that release: lerd.sh serves the stable
      one, which before 1.38 leaves lerd.exe out. }
    Script := 'v=$(curl -fsSLo /dev/null -w ''%{url_effective}'' https://github.com/lerd-env/lerd/releases/latest); ' +
      'v=${v##*/}; flag=; printf ''%s\n'' 1.38.0 ${v#v} | sort -VC || { flag=--beta; ' +
      'v=$(curl -fsSL https://github.com/lerd-env/lerd/releases.atom | grep -oE ''releases/tag/v[^"<[:space:]]+'' | head -1); v=${v#releases/tag/}; }; ' +
      'curl -fsSL https://raw.githubusercontent.com/lerd-env/lerd/$v/install.sh | bash -s -- $flag' + Answers;
  Result := Run(FmtMessage(CustomMessage('StepLerd'), [Distro]), WSLExe, AsUser(Script));
  if not Result then
    Exit;
  SetPhase(5);
  Result := TrustCA
    and Run(CustomMessage('StepIntegration'), WSLExe, AsUser('LERD_WSL_RESTART_HANDLED=1 ~/.local/bin/lerd wsl:setup'))
    { The desktop app only receives lerd's notifications from the native sink;
      the browser sink, lerd's default, sends them to dashboard pages. }
    and Run(CustomMessage('StepNotify'), WSLExe, AsUser('~/.local/bin/lerd notify target native'));
end;

procedure StopDesktopApp; forward;

{ StartLerd restarts WSL so mirrored networking and the resolver handover take
  effect, boots the distro again, and waits for the dashboard to answer. }
function StartLerd: Boolean;
var
  Status: String;
begin
  Status := CustomMessage('StepStart');
  { wsl:setup has started the app, and shutting WSL down under its open dashboard
    leaves Windows holding 7073 in TIME_WAIT for two minutes. }
  StopDesktopApp;
  Result := Run(Status, WSLExe, '--shutdown') and Run(Status, WSLExe, '-d ' + Distro + ' --exec /bin/true');
  if not Result then
    Exit;
  { A browser on the dashboard can still do the same. lerd-ui gives up after a few
    quick tries, so it is started until it stays. }
  Run(Status, WSLExe, AsUser('export XDG_RUNTIME_DIR=/run/user/$(id -u); for i in $(seq 90); do ' +
    'systemctl --user is-active -q lerd-ui && exit 0; ' +
    'if systemctl --user is-failed -q lerd-ui; then systemctl --user reset-failed lerd-ui; systemctl --user start --no-block lerd-ui; fi; ' +
    'sleep 2; done; exit 0'));
  Failed := '';
  Result := Run(Status, PowerShellExe, PSParams('for ($i = 0; $i -lt 90; $i++) { ' +
    'try { Invoke-WebRequest -UseBasicParsing -TimeoutSec 2 http://127.0.0.1:7073/ | Out-Null; exit 0 } ' +
    'catch { if ($_.Exception.Response) { exit 0 }; Start-Sleep 2 } }; exit 1'));
  if not Result then
    Failed := CustomMessage('ErrDashboard');
end;

{ ---- desktop app --------------------------------------------------------- }

{ On Windows the Lerd desktop app holds lerd's tray icon, raises its
  notifications, which lerd-ui hands it while it runs, and keeps lerd's agent
  running. Setup downloads it from the latest lerd-desktop release, unpacks it
  under the install folder and registers it with Windows itself; the app has no
  installer of its own. }

function DesktopDir: String;
begin
  Result := ExpandConstant('{app}\desktop');
end;

function DesktopExe: String;
begin
  Result := DesktopDir + '\lerd-desktop.exe';
end;

{ DesktopVersionFile records the release the app came from, so a rerun skips a
  download it already has. }
function DesktopVersionFile: String;
begin
  Result := ExpandConstant('{app}\desktop.version');
end;

function DesktopArch: String;
begin
  if IsArm64 then
    Result := 'arm64'
  else
    Result := 'x64';
end;

function DesktopZipName: String;
begin
  Result := 'lerd-desktop-win32-' + DesktopArch + '.zip';
end;

{ StopDesktopApp ends a running copy of the app, which holds its files open. }
procedure StopDesktopApp;
var
  Lines: TArrayOfString;
begin
  PowerShell('Get-Process -Name lerd-desktop -ErrorAction SilentlyContinue | ' +
    'Where-Object { $_.Path -like ''' + DesktopDir + '\*'' } | Stop-Process -Force; Start-Sleep 1', Lines);
end;

{ RegisterDesktopApp gives the app what Windows needs to treat it as lerd's:
  the app id its notifications are posted under, with lerd's name and logo,
  the lerd:// scheme that notification clicks open, and a start at sign-in,
  hidden in the tray. }
procedure RegisterDesktopApp;
var
  Exe, Key: String;
begin
  { Another account's update: the signed-in user's registration is in place. }
  if OtherAccount then
    Exit;
  Exe := '"' + DesktopExe + '"';
  Key := 'Software\Classes\AppUserModelId\' + ToastAppID;
  RegWriteStringValue(HKCU, Key, 'DisplayName', 'Lerd');
  RegWriteStringValue(HKCU, Key, 'IconUri', ExpandConstant('{app}\lerd.png'));
  RegWriteStringValue(HKCU, 'Software\Classes\lerd', '', 'URL:Lerd');
  RegWriteStringValue(HKCU, 'Software\Classes\lerd', 'URL Protocol', '');
  RegWriteStringValue(HKCU, 'Software\Classes\lerd\DefaultIcon', '', Exe + ',0');
  RegWriteStringValue(HKCU, 'Software\Classes\lerd\shell\open\command', '', Exe + ' "%1"');
  RegWriteStringValue(HKCU, RunKey, 'lerd-desktop', Exe + ' --hidden');
end;

{ InstallDesktopApp downloads the app and unpacks it. /local=<folder> takes the
  app from a lerd-desktop-win32-<arch>.zip there when it holds one, to test an
  unreleased build; such a zip is unpacked on every run. }
function InstallDesktopApp: Boolean;
var
  Lines: TArrayOfString;
  Local, Zip, Tag, SumsUrl, Fresh, Old: String;
  Installed: AnsiString;
begin
  Result := False;
  SetStatus(CustomMessage('StepApp'));
  Tag := '';
  Local := ExpandConstant('{param:local|}');
  if Local = '' then
    Local := GetEnv('LERD_SETUP_LOCAL');
  if (Local <> '') and FileExists(AddBackslash(Local) + DesktopZipName) then
  begin
    Zip := AddBackslash(Local) + DesktopZipName;
    AddDetail('Using ' + Zip);
  end
  else
  begin
    { releases/latest redirects to the newest tag, and the assets sit at fixed
      names under it. That redirect is not GitHub's API, whose 60 calls an hour
      a household or office behind one address can use up. }
    if not PowerShell('[Net.ServicePointManager]::SecurityProtocol = ''Tls12''; ' +
      '$q = [Net.HttpWebRequest]::Create(''https://github.com/lerd-env/lerd-desktop/releases/latest''); ' +
      '$q.Method = ''HEAD''; $q.AllowAutoRedirect = $false; ' +
      '$r = $q.GetResponse(); $l = $r.Headers[''Location'']; $r.Close(); ' +
      'if ($l -match ''/releases/tag/([^/?#]+)$'') { ' +
      '$b = ''https://github.com/lerd-env/lerd-desktop/releases/download/'' + $Matches[1]; ' +
      '$Matches[1]; $b + ''/' + DesktopZipName + '''; $b + ''/SHA256SUMS'' }', Lines)
      or (GetArrayLength(Lines) < 3) then
    begin
      Failed := FmtMessage(CustomMessage('ErrNoApp'), [DesktopArch]);
      Exit;
    end;
    Tag := Lines[0];
    SumsUrl := Lines[2];
    if FileExists(DesktopExe) and LoadStringFromFile(DesktopVersionFile, Installed) and (Trim(String(Installed)) = Tag) then
    begin
      AddDetail('The desktop app is already at ' + Tag);
      RegisterDesktopApp;
      Result := True;
      Exit;
    end;
    AddDetail('Downloading ' + Lines[1]);
    DownloadName := 'the Lerd desktop app';
    try
      DownloadTemporaryFile(Lines[1], 'lerd-desktop.zip', '', @DownloadProgress);
      DownloadTemporaryFile(SumsUrl, 'SHA256SUMS', '', @DownloadProgress);
    except
      Failed := GetExceptionMessage;
      Exit;
    end;
    ShowLine('');
    Zip := ExpandConstant('{tmp}\lerd-desktop.zip');
    { The release lists every asset's sha256; a zip that does not match it is
      not unpacked, whatever the reason. }
    if not PowerShell('$want = ((Get-Content ' + Quote(ExpandConstant('{tmp}\SHA256SUMS')) + ' | Where-Object { $_ -match ''\s\*?' + DesktopZipName + '$'' } | Select-Object -First 1) -split ''\s+'')[0]; ' +
      '$got = (Get-FileHash -Algorithm SHA256 ' + Quote(Zip) + ').Hash; ' +
      'if ($want -and ($got -ieq $want)) { ''ok'' } else { ''mismatch'' }', Lines)
      or (GetArrayLength(Lines) < 1) or (Trim(Lines[0]) <> 'ok') then
    begin
      Failed := FmtMessage(CustomMessage('ErrChecksum'), [DesktopZipName]);
      Exit;
    end;
  end;

  { Unpacked beside the live app and swapped in by rename, so a failure at any
    point leaves a working app rather than half of one. }
  Fresh := DesktopDir + '.new';
  Old := DesktopDir + '.old';
  DelTree(Fresh, True, True, True);
  ForceDirectories(Fresh);
  AddDetail('Unpacking the desktop app');
  { Windows' own tar unpacks zips. Its complaints go to the log and the details
    box, since a half-unpacked app opens to a black window. }
  if not Run(CustomMessage('StepApp'), ExpandConstant('{sys}\tar.exe'), '-xf ' + Quote(Zip) + ' -C ' + Quote(Fresh)) then
  begin
    DelTree(Fresh, True, True, True);
    Exit;
  end;
  if not FileExists(Fresh + '\lerd-desktop.exe') then
  begin
    DelTree(Fresh, True, True, True);
    Failed := FmtMessage(CustomMessage('ErrExit'), [CustomMessage('StepApp'), '0']);
    Exit;
  end;
  StopDesktopApp;
  DelTree(Old, True, True, True);
  if DirExists(DesktopDir) and not RenameFile(DesktopDir, Old) then
  begin
    DelTree(Fresh, True, True, True);
    Failed := FmtMessage(CustomMessage('ErrSwap'), [DesktopDir]);
    Exit;
  end;
  if not RenameFile(Fresh, DesktopDir) then
  begin
    RenameFile(Old, DesktopDir);
    DelTree(Fresh, True, True, True);
    Failed := FmtMessage(CustomMessage('ErrSwap'), [DesktopDir]);
    Exit;
  end;
  DelTree(Old, True, True, True);
  if Tag <> '' then
    SaveStringToFile(DesktopVersionFile, Tag, False)
  else
    DeleteFile(DesktopVersionFile);
  RegisterDesktopApp;
  Result := True;
end;

{ StartDesktopApp starts the app in the tray as the signed-in user, not with
  Setup's admin rights. }
procedure StartDesktopApp;
var
  Code: Integer;
begin
  if not ExecAsOriginalUser(DesktopExe, '--hidden', '', SW_SHOWNORMAL, ewNoWait, Code) then
    Log('Could not start the desktop app: ' + SysErrorMessage(Code));
end;

procedure InstallLerdStack;
var
  Started: Boolean;
  Config: TArrayOfString;
begin
  SetPhase(0);
  if not EnsureWSL then Exit;
  PickDistro;
  SetPhase(1);
  if not EnsureDistro or not EnsureUser then Exit;
  SetPhase(2);
  if not InstallPackages then Exit;
  SetPhase(3);
  { Before lerd's wsl:setup, which leaves starting lerd's agent to the app
    when it finds it registered, rather than to a Run entry of its own. }
  if not InstallDesktopApp then Exit;
  SetPhase(4);
  if not GrantSudo then Exit;
  Config := ReadWSLConfig;
  try
    if not InstallLerd then Exit;
  finally
    RemoveSudoers;
    NoteWSLConfig(Config);
  end;
  SetPhase(6);
  { StartLerd stops the app, so it comes back even when lerd does not. }
  Started := StartLerd;
  StartDesktopApp;
  if Started then SetPhase(7);
end;

{ UpdateDesktopApp is /apponly's whole job: the app, only where it is already
  installed, then whichever copy is in place started again as the signed-in
  user, so a failed swap never leaves the tray empty. }
procedure UpdateDesktopApp;
begin
  if not FileExists(DesktopExe) then
  begin
    Failed := CustomMessage('ErrNoInstalledApp');
    Exit;
  end;
  SetPhase(0);
  if InstallDesktopApp then
    SetPhase(1);
  if FileExists(DesktopExe) then
    StartDesktopApp;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
  begin
    if AppOnly then
      UpdateDesktopApp
    else
      InstallLerdStack;
    if Failed <> '' then
    begin
      Log('Setup failed: ' + Failed);
      AddDetail('');
      AddDetail('ERROR: ' + Failed);
    end;
  end;
end;

function Succeeded: Boolean;
begin
  Result := Failed = '';
end;

procedure ShowFinish;
var
  Finished: TNewStaticText;
begin
  Finished := WizardForm.FinishedLabel;
  Finished.StyleElements := Finished.StyleElements - [seFont];
  Finished.Font.Color := Bright;
  if Failed <> '' then
  begin
    FinishTitle.Caption := CM('FailedHeading');
    Finished.Caption := FmtMessage(CM('FailedText'), [Failed, ExpandConstant('{log}')]);
  end
  else
    Finished.Caption := FmtMessage(CM('DoneText'), [Distro, LinuxUser]);
  if Warnings <> '' then
    Finished.Caption := Finished.Caption + NL + Warnings;
  { Setup laid the page out for its own, shorter text. }
  Finished.SetBounds(0, FinishTitle.Top + ScaleY(38), WizardForm.OuterNotebook.Width, ScaleY(15));
  Finished.AdjustHeight;
  WizardForm.RunList.Left := 0;
  WizardForm.RunList.Width := WizardForm.OuterNotebook.Width;
  WizardForm.RunList.Top := Finished.Top + Finished.Height + ScaleY(12);
  WizardForm.RunList.Height := WizardForm.OuterNotebook.Height - WizardForm.RunList.Top;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  ShowStep(CurPageID);
  if CurPageID = PortsPage.ID then
    FillPorts
  else if CurPageID = ToolsPage.ID then
    FillTools
  else if CurPageID = ReadyPage.ID then
    FillReady
  else if CurPageID = wpFinished then
    ShowFinish;

  { With no Ready page of its own Inno calls every button Next. }
  if (CurPageID = ReadyPage.ID) or (CurPageID = wpReady) then
    WizardForm.NextButton.Caption := SetupMessage(msgButtonInstall)
  else if (CurPageID = ChecksPage.ID) and not FeaturesOn then
    WizardForm.NextButton.Caption := CM('TurnOnWSL')
  else if CurPageID = wpFinished then
    WizardForm.NextButton.Caption := SetupMessage(msgButtonFinish)
  else
    WizardForm.NextButton.Caption := SetupMessage(msgButtonNext);

  { The whole logo greets, and from there on it lights up with the progress. }
  if CurPageID = WelcomePage.ID then
    Dim.Visible := False
  else if (CurPageID <> wpInstalling) and (CurPageID <> wpFinished) then
    Dim.Visible := True;
end;

{ ---- uninstall ----------------------------------------------------------- }

{ Someone who starts the uninstaller gets pages of its own. Inno shows its own
  questions before any of ours unless it runs silently, so the uninstaller starts
  itself again that way, with /pages. A silent one from outside asks nothing and
  keeps the distro and the data. }

const
  UnUbuntu = 0;
  UnMore = 1;
  UnReady = 2;
  UnProgress = 3;
  UnFinish = 4;

var
  UnPages: array of TPanel;
  UnSteps: TTexts;
  UnShown: Integer;
  UnBack, UnNext, UnCancel: TNewButton;
  Paged, Working, Confirmed, NeedsRestart: Boolean;
  HasDistro, OnlyDistro, OurWSL: Boolean;
  Packages: TArrayOfString;
  RFate: TRadios;
  PackagesBox, WSLBox: TNewCheckBox;
  PackagesHelp, WSLHelp: TNewStaticText;
  GoesText, StaysText, NoUndo, UnFinishText: TNewStaticText;
  HasMise: Boolean;
  NotRemoved, KeptPackages: String;

function GetCurrentProcessId: DWORD;
  external 'GetCurrentProcessId@kernel32.dll stdcall';

function PagesAsked: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if CompareText(ParamStr(I), '/pages') = 0 then
      Result := True;
end;

{ StartPages runs the uninstaller again once this one has let go of its files. }
procedure StartPages;
var
  Code: Integer;
begin
  Exec(PowerShellExe, PSParams(Format('Wait-Process -Id %d -ErrorAction SilentlyContinue; ', [GetCurrentProcessId]) +
    'Start-Process -FilePath ''' + ExpandConstant('{uninstallexe}') + ''' -ArgumentList ''/VERYSILENT /NORESTART /pages'''),
    '', SW_HIDE, ewNoWait, Code);
end;

function DeletesDistro: Boolean;
begin
  Result := HasDistro and Paged and RFate[2].Checked;
end;

function DeletesData: Boolean;
begin
  Result := HasDistro and Paged and RFate[1].Checked;
end;

{ WSL goes only when Setup brought it and no other distro is left that needs it. }
function MayRemoveWSL: Boolean;
begin
  Result := OurWSL and ((HasDistro and OnlyDistro and RFate[2].Checked) or (not HasDistro and OnlyDistro));
end;

function MayRemovePackages: Boolean;
begin
  Result := HasDistro and not RFate[2].Checked and (GetArrayLength(Packages) > 0);
end;

function RemovesPackages: Boolean;
begin
  Result := Paged and MayRemovePackages and PackagesBox.Checked;
end;

function RemovesWSL: Boolean;
begin
  Result := Paged and MayRemoveWSL and WSLBox.Checked;
end;

{ ReadUninstallFacts looks up what the pages depend on. Podman stays off the list
  while it has containers that are not lerd's. }
procedure ReadUninstallFacts;
var
  Lines: TArrayOfString;
  S: String;
begin
  HasDistro := DistroInstalled;
  OnlyDistro := FileExists(RealWSLExe);
  if CaptureLines(WSLExe, '-l -q', Lines) = 0 then
    OnlyDistro := (GetArrayLength(Lines) = 0) or (HasDistro and (GetArrayLength(Lines) = 1));
  OurWSL := RegQueryStringValue(HKCU, LerdKey, 'WSL', S) or RegQueryStringValue(HKCU, LerdKey, 'Features', S);
  if not HasDistro then
    Exit;
  LinuxUser := ExistingUser;
  HasMise := (LinuxUser <> '') and (CaptureLines(WSLExe, AsUser('[ -x ~/.local/bin/mise ]'), Lines) = 0);
  if (LinuxUser <> '') and (CaptureLines(WSLExe, AsUser(
    'f=~/.local/share/lerd/installed-packages; [ -s $f ] || exit 0' + #10 +
    'podman ps -a --format "{{.Names}}" | grep -qv ^lerd- && own=podman' + #10 +
    'for p in $(sort -u $f); do [ $p = "$own" ] || echo $p; done'), Lines) = 0) then
    Packages := Lines;
end;

procedure AddTo(var List: String; const S: String);
begin
  if List <> '' then
    List := List + NL;
  List := List + S;
end;

function WhatGoes: String;
var
  S: String;
begin
  AddTo(Result, CM('UnGoLerd'));
  AddTo(Result, CM('UnGoWindows'));
  if RegQueryStringValue(HKCU, LerdKey, 'CAThumbprint', S) then
    AddTo(Result, CM('UnGoCA'));
  if RegQueryStringValue(HKCU, LerdKey, 'WSLConfig', S) then
    AddTo(Result, CM('UnGoConfig'));
  if DeletesDistro then
    AddTo(Result, FmtMessage(CM('UnGoUbuntu'), [Distro]));
  if DeletesData then
    AddTo(Result, CM('UnGoData'));
  if RemovesPackages then
    AddTo(Result, FmtMessage(CM('UnGoPackages'), [StringJoin(', ', Packages)]));
  if RemovesWSL then
    AddTo(Result, CM('UnGoWSL'));
end;

function WhatStays: String;
begin
  if HasDistro and not DeletesDistro then
    AddTo(Result, FmtMessage(CM('UnStayUbuntu'), [Distro]));
  if HasDistro and RFate[0].Checked then
    AddTo(Result, CM('UnStayData'));
  if MayRemovePackages and not RemovesPackages then
    AddTo(Result, FmtMessage(CM('UnStayPackages'), [StringJoin(', ', Packages)]));
  if HasMise and not DeletesDistro then
    AddTo(Result, CM('UnStayMise'));
  if KeptPackages <> '' then
    AddTo(Result, FmtMessage(CM('UnKeptPackages'), [KeptPackages]));
  if FileExists(RealWSLExe) and not RemovesWSL then
    AddTo(Result, CM('UnStayWSL'));
end;

{ ---- the work }

{ UntrustCA removes the root CA TrustCA added. Windows asks before a root
  certificate leaves the store, as it asked when it came in, so a silent
  uninstall, with nobody to answer, leaves it trusted and says so in the log. }
procedure UntrustCA;
var
  Thumb: String;
  Code: Integer;
begin
  if not RegQueryStringValue(HKCU, LerdKey, 'CAThumbprint', Thumb) or (Thumb = '') then
    Exit;
  if not Paged then
  begin
    Log('Left Lerd''s CA ' + Thumb + ' trusted: removing it needs Windows'' confirmation');
    Exit;
  end;
  SetStatus(CustomMessage('UnStepCA'));
  Exec(ExpandConstant('{sys}\certutil.exe'), '-delstore -user Root ' + Thumb, '', SW_HIDE, ewWaitUntilTerminated, Code);
  Log(Format('certutil -delstore exited with %d', [Code]));
  if RegKeyExists(HKCU, 'Software\Microsoft\SystemCertificates\Root\Certificates\' + Thumb) then
    AddTo(NotRemoved, CM('CANotRemoved'));
end;

{ UnpinDeadFolders clears Explorer's pins to a Lerd folder that is gone, which
  removing a distro by hand leaves behind. lerd's own uninstall only knows the
  pins of the distro it runs in. }
procedure UnpinDeadFolders;
var
  Lines: TArrayOfString;
begin
  PowerShell(
    '$have = @(& ''' + WSLExe + ''' -l -q | ForEach-Object { $_.Trim() }); ' +
    '(New-Object -ComObject Shell.Application).Namespace(''shell:::{679f85cb-0220-4080-b29b-5540cc05aab6}'').Items() | ' +
    'Where-Object { $_.Path -match ''^\\\\wsl(\.localhost|\$)\\([^\\]+)\\.*\\Lerd$'' -and ' +
    '($have -notcontains $Matches[2] -or -not (Test-Path -LiteralPath $_.Path)) } | ' +
    'ForEach-Object { $_.Path; $_.InvokeVerb(''unpinfromhome'') }',
    Lines);
end;

{ RemoveWindowsSide undoes what `lerd wsl:setup` put on Windows. lerd uninstall
  does the same from inside the distro; this covers a distro that is gone. It
  also stops the desktop app, so its folder can go, and takes back what
  RegisterDesktopApp wrote. }
procedure RemoveWindowsSide;
var
  Lines: TArrayOfString;
begin
  SetStatus(CustomMessage('UninstallWindows'));
  StopDesktopApp;
  RegDeleteKeyIncludingSubkeys(HKCU, 'Software\Classes\lerd');
  RegDeleteValue(HKCU, RunKey, 'lerd-desktop');
  PowerShell(
    '$d = Join-Path $env:LOCALAPPDATA ''lerd''; ' +
    { The agent exits on its own once its config is gone. }
    'Remove-Item (Join-Path $d ''bin\lerd-wsl.conf'') -ErrorAction SilentlyContinue; ' +
    'Remove-ItemProperty -Path ''HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'' -Name ''lerd'' -ErrorAction SilentlyContinue; ' +
    'Remove-Item -Path ''HKCU:\Software\Classes\AppUserModelId\sh.lerd.Lerd'' -Recurse -ErrorAction SilentlyContinue; ' +
    '$b = Join-Path $d ''bin''; $p = [Environment]::GetEnvironmentVariable(''Path'', ''User''); ' +
    'if ($p) { [Environment]::SetEnvironmentVariable(''Path'', (($p -split '';'') | Where-Object { $_ -and $_ -ne $b }) -join '';'', ''User'') }; ' +
    'Get-DnsClientNrptRule | Where-Object { $_.Comment -eq ''lerd'' } | Remove-DnsClientNrptRule -Force; Clear-DnsClientCache; ' +
    'Remove-NetFirewallHyperVRule -Name ''lerd-lan'' -ErrorAction SilentlyContinue; ' +
    'Start-Sleep 3; ' +
    'Get-Process -Name lerd -ErrorAction SilentlyContinue | Where-Object { $_.Path -like ($b + ''\*'') } | Stop-Process -Force; ' +
    'for ($i = 0; $i -lt 10 -and (Test-Path $d); $i++) { Remove-Item $d -Recurse -Force -ErrorAction SilentlyContinue; Start-Sleep 1 }',
    Lines);
end;

{ RemoveLerd runs lerd's own uninstall, also before the distro is deleted: only it
  knows the Explorer pin and the AI tools it set up in Windows. }
procedure RemoveLerd;
var
  How: String;
begin
  if LinuxUser = '' then
    Exit;
  if DeletesData then How := '--force' else How := '--keep-data';
  GrantSudo;
  if not Run(FmtMessage(CustomMessage('UninstallLerd'), [Distro]), WSLExe,
    AsUser('[ ! -x ~/.local/bin/lerd ] || ~/.local/bin/lerd uninstall ' + How)) and not DeletesDistro then
    AddTo(NotRemoved, FmtMessage(CM('UnFailedLerd'), [Distro]));
  RemoveSudoers;
end;

{ dpkg refuses to remove what another package needs, where apt-get would take that
  one along. }
procedure RemovePackages;
var
  I: Integer;
begin
  for I := 0 to GetArrayLength(Packages) - 1 do
    if not Run(CustomMessage('UnStepPackages'), WSLExe, AsRoot('dpkg --remove ' + Packages[I])) then
    begin
      if KeptPackages <> '' then
        KeptPackages := KeptPackages + ', ';
      KeptPackages := KeptPackages + Packages[I];
    end;
  Run(CustomMessage('UnStepPackages'), WSLExe, AsUser('rm -f ~/.local/share/lerd/installed-packages'));
end;

procedure RemoveWSL;
var
  Lines: TArrayOfString;
  Features: String;
  Code: Integer;
begin
  SetStatus(CustomMessage('UnStepWSL'));
  if RegValueExists(HKCU, LerdKey, 'WSL') and
    PowerShell('Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* | ' +
      'Where-Object { $_.DisplayName -eq ''Windows Subsystem for Linux'' } | ForEach-Object { $_.PSChildName }', Lines) and
    (GetArrayLength(Lines) > 0) then
    if not Exec(ExpandConstant('{sys}\msiexec.exe'), '/x ' + Lines[0] + ' /qn /norestart', '', SW_HIDE, ewWaitUntilTerminated, Code)
      or ((Code <> 0) and (Code <> 3010)) then
      AddTo(NotRemoved, CM('UnStayWSL'));
  if RegQueryStringValue(HKCU, LerdKey, 'Features', Features) then
  begin
    if PowerShell('Disable-WindowsOptionalFeature -Online -NoRestart -FeatureName ' + Features + ' | Out-Null', Lines) then
      NeedsRestart := True
    else
      AddTo(NotRemoved, Features);
  end;
end;

procedure RemoveEverything;
begin
  SetPhase(0);
  if HasDistro then
    RemoveLerd;
  SetPhase(1);
  if DeletesDistro then
  begin
    if not Run(FmtMessage(CustomMessage('UninstallDistro'), [Distro]), WSLExe, '--unregister ' + Distro) then
      AddTo(NotRemoved, Distro);
  end
  else if RemovesPackages then
    RemovePackages;
  SetPhase(2);
  RemoveWindowsSide;
  UnpinDeadFolders;
  RestoreWSLConfig;
  UntrustCA;
  SetPhase(3);
  if RemovesWSL then
    RemoveWSL;
  RegDeleteValue(HKCU, LerdKey, 'CAThumbprint');
  RegDeleteValue(HKCU, LerdKey, 'WSLConfig');
  { While WSL stays, so does the note that Setup brought it: a later install and
    uninstall could not offer to remove it otherwise. }
  if not OurWSL or RemovesWSL then
    RegDeleteKeyIncludingSubkeys(HKCU, LerdKey);
  RegDeleteValue(HKCU, 'Software\Microsoft\Windows\CurrentVersion\RunOnce', 'lerd-setup');
  SetPhase(4);
end;

{ ---- its window }

procedure NewUninstallPage;
var
  N: Integer;
begin
  N := GetArrayLength(UnPages);
  SetArrayLength(UnPages, N + 1);
  UnPages[N] := TPanel.Create(Host);
  UnPages[N].Parent := Host;
  UnPages[N].BevelOuter := bvNone;
  UnPages[N].StyleElements := UnPages[N].StyleElements - [seClient];
  UnPages[N].Color := Back;
  UnPages[N].SetBounds(ScaleX(302), 0, AreaWidth, AreaHeight);
  UnPages[N].Visible := False;
  Area := UnPages[N];
end;

function UninstallPageSkipped(N: Integer): Boolean;
begin
  Result := ((N = UnUbuntu) and not HasDistro) or ((N = UnMore) and not MayRemovePackages and not MayRemoveWSL);
end;

procedure FillUninstallReady;
begin
  GoesText.Caption := WhatGoes;
  GoesText.AdjustHeight;
  UnSteps[3].Top := GoesText.Top + GoesText.Height + ScaleY(14);
  StaysText.Caption := WhatStays;
  StaysText.AdjustHeight;
  StaysText.Top := UnSteps[3].Top + ScaleY(18);
  UnSteps[3].Visible := StaysText.Caption <> '';
  NoUndo.Visible := DeletesDistro;
  NoUndo.Top := StaysText.Top + StaysText.Height + ScaleY(14);
  if StaysText.Caption = '' then
    NoUndo.Top := UnSteps[3].Top;
end;

procedure ShowUninstallPage(N: Integer);
var
  I, Step, All: Integer;
begin
  UnShown := N;
  PackagesBox.Visible := MayRemovePackages;
  PackagesHelp.Visible := PackagesBox.Visible;
  WSLBox.Visible := MayRemoveWSL;
  WSLHelp.Visible := WSLBox.Visible;
  if N = UnReady then
    FillUninstallReady;
  for I := UnUbuntu to UnReady do
    if not UninstallPageSkipped(I) then
    begin
      All := All + 1;
      if I <= N then
        Step := Step + 1;
    end;
  if N <= UnReady then
    UnSteps[N].Caption := FmtMessage(CM('StepOf'), [IntToStr(Step), IntToStr(All)]);
  for I := 0 to GetArrayLength(UnPages) - 1 do
    UnPages[I].Visible := I = N;
  UnBack.Visible := (N <= UnReady) and (Step > 1);
  UnCancel.Visible := N <> UnFinish;
  UnCancel.Enabled := N <= UnReady;
  UnNext.Visible := N <> UnProgress;
  if N = UnReady then
    UnNext.Caption := CM('UnButton')
  else if N = UnFinish then
  begin
    UnNext.Caption := CM('UnClose');
    UnNext.Left := UnCancel.Left;
  end
  else
    UnNext.Caption := SetupMessage(msgButtonNext);
end;

{ ShowUninstallPhases leaves out the phases with nothing to do. }
procedure ShowUninstallPhases;
var
  I, Top: Integer;
begin
  Names[0].Visible := HasDistro;
  Names[1].Visible := DeletesDistro or RemovesPackages;
  Names[3].Visible := RemovesWSL;
  Top := Names[0].Top;
  for I := 0 to GetArrayLength(Names) - 1 do
  begin
    Marks[I].Visible := Names[I].Visible;
    Names[I].Top := Top;
    Marks[I].Top := Top;
    if Names[I].Visible then
      Top := Top + ScaleY(20);
  end;
end;

procedure UninstallBackClick(Sender: TObject);
var
  N: Integer;
begin
  N := UnShown - 1;
  while UninstallPageSkipped(N) do
    N := N - 1;
  ShowUninstallPage(N);
end;

procedure UninstallNextClick(Sender: TObject);
var
  N: Integer;
begin
  if UnShown = UnFinish then
    Host.Close
  else if UnShown < UnReady then
  begin
    N := UnShown + 1;
    while UninstallPageSkipped(N) do
      N := N + 1;
    ShowUninstallPage(N);
  end
  else
  begin
    ShowUninstallPhases;
    ShowUninstallPage(UnProgress);
    Working := True;
    try
      RemoveEverything;
    finally
      Working := False;
    end;
    Confirmed := True;
    Host.Close;
  end;
end;

procedure UninstallCancelClick(Sender: TObject);
begin
  Host.Close;
end;

procedure UninstallCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := not Working;
end;

function FooterButton(const S: String; L: Integer; Click: TNotifyEvent): TNewButton;
begin
  Result := TNewButton.Create(Host);
  Result.Parent := Host;
  Result.SetBounds(ScaleX(L), ScaleY(464), ScaleX(80), ScaleY(25));
  Result.Caption := S;
  Result.OnClick := Click;
end;

procedure CreateUninstallWindow;
var
  Phases: TArrayOfString;
  Top: Integer;
begin
  { As wide and high as Setup, whose size WizardSizePercent sets. }
  Host := CreateCustomForm(796, 499, True, True);
  Host.Caption := 'Uninstall - Lerd';
  Host.Position := poScreenCenter;
  Host.OnCloseQuery := @UninstallCloseQuery;
  SetLook;
  AreaHeight := ScaleY(452);
  AreaWidth := Host.ClientWidth - ScaleX(302 + 34);
  DrawFrame(ScaleX(302), AreaHeight);
  Dim.Visible := False;
  SetArrayLength(UnSteps, 4);

  NewUninstallPage;
  UnSteps[UnUbuntu] := Heading(FmtMessage(CM('UnUbuntuTitle'), [Distro]), True);
  Radio(RFate, FmtMessage(CM('UnKeep'), [Distro]), CM('UnKeepHelp'));
  Radio(RFate, FmtMessage(CM('UnData'), [Distro]), CM('UnDataHelp'));
  Radio(RFate, FmtMessage(CM('UnDelete'), [Distro]), CM('UnDeleteHelp'));
  Centre(Area);

  { Only one of the two shows, so they share a place. }
  NewUninstallPage;
  UnSteps[UnMore] := Heading(CM('UnMoreTitle'), True);
  Top := Y;
  PackagesBox := Check(CM('UnPackages'), True);
  PackagesHelp := Help(PackagesBox, FmtMessage(CM('UnPackagesHelp'), [StringJoin(', ', Packages)]));
  Y := Top;
  WSLBox := Check(CM('UnWSL'), False);
  WSLHelp := Help(WSLBox, CM('UnWSLHelp'));
  Centre(Area);

  NewUninstallPage;
  UnSteps[UnReady] := Heading(CM('UnReadyTitle'), True);
  Text(Area, CM('UnGoes'), 0, Y, AreaWidth, Muted);
  GoesText := Text(Area, ' ', 0, Y + ScaleY(18), AreaWidth, Bright);
  UnSteps[3] := Text(Area, CM('UnStays'), 0, Y, AreaWidth, Muted);
  StaysText := Text(Area, ' ', 0, Y, AreaWidth, Bright);
  NoUndo := Text(Area, FmtMessage(CM('UnNoUndo'), [Distro]), 0, Y, AreaWidth, Accent);
  Y := Y + ScaleY(210);
  Centre(Area);

  NewUninstallPage;
  Phases := ['Lerd', 'Ubuntu', 'Windows', 'WSL'];
  CreateProgress(Phases, [0, 45, 65, 90, 100]);
  Centre(Area);

  NewUninstallPage;
  Heading(CM('UnDoneTitle'), False);
  UnFinishText := Text(Area, ' ', 0, Y, AreaWidth, Bright);
  Y := Y + ScaleY(100);
  Centre(Area);

  UnBack := FooterButton(SetupMessage(msgButtonBack), 534, @UninstallBackClick);
  UnNext := FooterButton(SetupMessage(msgButtonNext), 615, @UninstallNextClick);
  UnNext.Default := True;
  UnCancel := FooterButton(SetupMessage(msgButtonCancel), 706, @UninstallCancelClick);
  UnCancel.Cancel := True;
end;

function InitializeUninstall: Boolean;
begin
  Result := True;
  SetEnvironmentVariable('WSL_UTF8', '1');
  if not UninstallSilent then
  begin
    StartPages;
    Result := False;
    Exit;
  end;
  PickDistro;
  ReadUninstallFacts;
  Paged := PagesAsked;
  if not Paged then
    Exit;
  CreateUninstallWindow;
  if HasDistro then
    ShowUninstallPage(UnUbuntu)
  else if MayRemoveWSL then
    ShowUninstallPage(UnMore)
  else
    ShowUninstallPage(UnReady);
  Host.ShowModal;
  Result := Confirmed;
  { Still there while Inno removes the program's files. }
  if Confirmed then
    Host.Show;
end;

procedure ShowUninstallFinish;
var
  S, Stays: String;
begin
  Stays := WhatStays;
  if Stays <> '' then
    S := CM('UnDoneStays') + NL + Stays
  else
    S := CM('UnDoneNothing');
  if NotRemoved <> '' then
    S := S + NL + NL + CM('UnDoneFailed') + NL + NotRemoved;
  if NeedsRestart then
    S := S + NL + NL + CM('UnRestart');
  UnFinishText.Caption := S;
  UnFinishText.AdjustHeight;
  Host.Hide;
  ShowUninstallPage(UnFinish);
  Host.ShowModal;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if (CurUninstallStep = usUninstall) and not Paged then
    RemoveEverything
  else if (CurUninstallStep = usDone) and Paged then
    ShowUninstallFinish;
end;
