Unicode true
RequestExecutionLevel admin
SetCompressor /SOLID lzma

!define APPNAME   "AutoDarkModeX"
!define DISPNAME  "Auto Dark Mode X"
!define APPEXE    "AutoDarkModeX.exe"
!ifndef APPVER
  !define APPVER "0.0"
!endif
!ifndef APPVER4
  !define APPVER4 "0.0.0.0"
!endif
!define PUBLISHER "Shax"
!define COPYRIGHT "Copyright (c) 2026 Created by Shax"
!define UNINSTKEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\AutoDarkModeX"
; the program's earlier name "Auto Dark Mode": removed when AutoDarkModeX is installed
!define OLDKEY    "Software\Microsoft\Windows\CurrentVersion\Uninstall\AutoDarkMode"
!define OLDEXE    "AutoDarkMode.exe"

Name "${DISPNAME}"
OutFile "AutoDarkModeX-Setup-${APPVER}.exe"
; standard location; the user can pick another folder on the directory page
InstallDir "$PROGRAMFILES64\${APPNAME}"
BrandingText "${COPYRIGHT}"

VIProductVersion "${APPVER4}"
VIAddVersionKey "ProductName"     "${DISPNAME} Setup"
VIAddVersionKey "FileDescription" "${DISPNAME} Installer"
VIAddVersionKey "FileVersion"     "${APPVER}"
VIAddVersionKey "ProductVersion"  "${APPVER}"
VIAddVersionKey "CompanyName"     "${PUBLISHER}"
VIAddVersionKey "LegalCopyright"  "${COPYRIGHT}"

!include "MUI2.nsh"
!include "x64.nsh"
!include "LogicLib.nsh"

Var Harden
Var OldDir
Var LegacyDir
Var DeskChk
Var StartChk

!define MUI_ICON   "assets/app.ico"
!define MUI_UNICON "assets/app.ico"
!define MUI_ABORTWARNING

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN
!define MUI_FINISHPAGE_RUN_FUNCTION LaunchApp
!define MUI_FINISHPAGE_RUN_TEXT "$(RUNTEXT)"
; second checkbox (checked by default): start with Windows
!define MUI_FINISHPAGE_SHOWREADME ""
!define MUI_FINISHPAGE_SHOWREADME_TEXT "$(STARTUPTEXT)"
!define MUI_FINISHPAGE_SHOWREADME_FUNCTION EnableAutostart
; third and fourth checkboxes (checked by default): desktop and Start menu shortcuts - added in FinishShow
!define MUI_PAGE_CUSTOMFUNCTION_SHOW FinishShow
!define MUI_PAGE_CUSTOMFUNCTION_LEAVE FinishLeave
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"
!insertmacro MUI_LANGUAGE "Russian"
!insertmacro MUI_LANGUAGE "French"
!insertmacro MUI_LANGUAGE "Dutch"
!insertmacro MUI_LANGUAGE "German"
!insertmacro MUI_LANGUAGE "Ukrainian"
!insertmacro MUI_LANGUAGE "Spanish"
!insertmacro MUI_LANGUAGE "Italian"
!insertmacro MUI_LANGUAGE "PortugueseBR"
!insertmacro MUI_LANGUAGE "Polish"
!insertmacro MUI_LANGUAGE "Turkish"

LangString RUNTEXT ${LANG_ENGLISH} "Launch Auto Dark Mode X"
LangString RUNTEXT ${LANG_RUSSIAN} "Запустить Auto Dark Mode X"
LangString RUNTEXT ${LANG_FRENCH}  "Lancer Auto Dark Mode X"
LangString RUNTEXT ${LANG_DUTCH}   "Auto Dark Mode X starten"
LangString RUNTEXT ${LANG_GERMAN}  "Auto Dark Mode X starten"
LangString RUNTEXT ${LANG_UKRAINIAN} "Запустити Auto Dark Mode X"
LangString RUNTEXT ${LANG_SPANISH} "Iniciar Auto Dark Mode X"
LangString RUNTEXT ${LANG_ITALIAN} "Avvia Auto Dark Mode X"
LangString RUNTEXT ${LANG_PORTUGUESEBR} "Iniciar o Auto Dark Mode X"
LangString RUNTEXT ${LANG_POLISH} "Uruchom Auto Dark Mode X"
LangString RUNTEXT ${LANG_TURKISH} "Auto Dark Mode X'i başlat"

LangString STARTUPTEXT ${LANG_ENGLISH} "Start with Windows"
LangString STARTUPTEXT ${LANG_RUSSIAN} "Запускать вместе с Windows"
LangString STARTUPTEXT ${LANG_FRENCH}  "Démarrer avec Windows"
LangString STARTUPTEXT ${LANG_DUTCH}   "Starten met Windows"
LangString STARTUPTEXT ${LANG_GERMAN}  "Mit Windows starten"
LangString STARTUPTEXT ${LANG_UKRAINIAN} "Запускати разом із Windows"
LangString STARTUPTEXT ${LANG_SPANISH} "Iniciar con Windows"
LangString STARTUPTEXT ${LANG_ITALIAN} "Avvia con Windows"
LangString STARTUPTEXT ${LANG_PORTUGUESEBR} "Iniciar com o Windows"
LangString STARTUPTEXT ${LANG_POLISH} "Uruchamiaj z systemem Windows"
LangString STARTUPTEXT ${LANG_TURKISH} "Windows ile başlat"
LangString DESKTEXT ${LANG_ENGLISH} "Create a desktop shortcut"
LangString DESKTEXT ${LANG_RUSSIAN} "Добавить ярлык на рабочий стол"
LangString DESKTEXT ${LANG_FRENCH} "Créer un raccourci sur le bureau"
LangString DESKTEXT ${LANG_DUTCH} "Snelkoppeling op het bureaublad maken"
LangString DESKTEXT ${LANG_GERMAN} "Verknüpfung auf dem Desktop erstellen"
LangString DESKTEXT ${LANG_UKRAINIAN} "Додати ярлик на робочий стіл"
LangString DESKTEXT ${LANG_SPANISH} "Crear un acceso directo en el escritorio"
LangString DESKTEXT ${LANG_ITALIAN} "Crea un collegamento sul desktop"
LangString DESKTEXT ${LANG_PORTUGUESEBR} "Criar um atalho na área de trabalho"
LangString DESKTEXT ${LANG_POLISH} "Utwórz skrót na pulpicie"
LangString DESKTEXT ${LANG_TURKISH} "Masaüstü kısayolu oluştur"
LangString STARTMENUTEXT ${LANG_ENGLISH} "Add to the Start menu"
LangString STARTMENUTEXT ${LANG_RUSSIAN} "Добавить иконку в меню «Пуск»"
LangString STARTMENUTEXT ${LANG_FRENCH} "Ajouter au menu Démarrer"
LangString STARTMENUTEXT ${LANG_DUTCH} "Toevoegen aan het menu Start"
LangString STARTMENUTEXT ${LANG_GERMAN} "Zum Startmenü hinzufügen"
LangString STARTMENUTEXT ${LANG_UKRAINIAN} "Додати іконку в меню «Пуск»"
LangString STARTMENUTEXT ${LANG_SPANISH} "Agregar al menú Inicio"
LangString STARTMENUTEXT ${LANG_ITALIAN} "Aggiungi al menu Start"
LangString STARTMENUTEXT ${LANG_PORTUGUESEBR} "Adicionar ao menu Iniciar"
LangString STARTMENUTEXT ${LANG_POLISH} "Dodaj do menu Start"
LangString STARTMENUTEXT ${LANG_TURKISH} "Başlat menüsüne ekle"

Function .onInit
  ; earlier AutoDarkModeX install: offer the same folder again
  ReadRegStr $OldDir HKLM "${UNINSTKEY}" "InstallLocation"
  ${If} $OldDir != ""
    StrCpy $INSTDIR $OldDir
  ${EndIf}
  ; the old "Auto Dark Mode" (any version): its folder is cleaned up during install
  ReadRegStr $LegacyDir HKLM "${OLDKEY}" "InstallLocation"
FunctionEnd

Function EnableAutostart
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "AutoDarkModeX" '"$INSTDIR\${APPEXE}" --tray'
  ; clear a "disabled" mark from Task Manager -> Startup apps
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" "AutoDarkModeX"
FunctionEnd

; Adds the "desktop shortcut" checkbox under the other two on the finish page
Function FinishShow
  StrCpy $DeskChk ""
  StrCpy $StartChk ""
  StrCmp $mui.FinishPage.ShowReadme "" done
  System::Call '*(i,i,i,i,i,i,i,i) p .r1'
  IntOp $2 $1 + 16
  System::Call 'user32::GetWindowRect(p $mui.FinishPage.Run, p r1)'
  System::Call 'user32::GetWindowRect(p $mui.FinishPage.ShowReadme, p r2)'
  System::Call 'user32::MapWindowPoints(p 0, p $mui.FinishPage, p r1, i 4)'
  System::Call '*$1(i .r3, i .r4, i, i, i .r5, i .r6, i .r7, i .r8)'
  System::Free $1
  ; $3,$4 = run left/top; $5,$6,$7,$8 = second checkbox left/top/right/bottom
  IntOp $9 $6 - $4          ; distance between the checkboxes
  IntOp $0 $6 + $9          ; top of the new one
  IntOp $7 $7 - $5          ; width
  IntOp $8 $8 - $6          ; height
  System::Call 'user32::CreateWindowExW(i 0, w "BUTTON", w "$(DESKTEXT)", i 0x54012C03, i r5, i r0, i r7, i r8, p $mui.FinishPage, p 1300, p 0, p 0) p .s'
  Pop $DeskChk
  SendMessage $mui.FinishPage.ShowReadme ${WM_GETFONT} 0 0 $1
  SendMessage $DeskChk ${WM_SETFONT} $1 1
  SetCtlColors $DeskChk "${MUI_TEXTCOLOR}" "${MUI_BGCOLOR}"
  SendMessage $DeskChk ${BM_SETCHECK} 1 0
  ; fourth checkbox: Start menu shortcut, one row lower
  IntOp $0 $0 + $9
  System::Call 'user32::CreateWindowExW(i 0, w "BUTTON", w "$(STARTMENUTEXT)", i 0x54012C03, i r5, i r0, i r7, i r8, p $mui.FinishPage, p 1301, p 0, p 0) p .s'
  Pop $StartChk
  SendMessage $StartChk ${WM_SETFONT} $1 1
  SetCtlColors $StartChk "${MUI_TEXTCOLOR}" "${MUI_BGCOLOR}"
  SendMessage $StartChk ${BM_SETCHECK} 1 0
  done:
FunctionEnd

; The shortcuts are made during the install; take them away again if a box was unticked
Function FinishLeave
  StrCmp $DeskChk "" done
  SendMessage $DeskChk ${BM_GETCHECK} 0 0 $0
  ${If} $0 != 1
    SetShellVarContext all
    Delete "$DESKTOP\${DISPNAME}.lnk"
    SetShellVarContext current
  ${EndIf}
  StrCmp $StartChk "" done
  SendMessage $StartChk ${BM_GETCHECK} 0 0 $0
  ${If} $0 != 1
    SetShellVarContext all
    Delete "$SMPROGRAMS\${DISPNAME}\${DISPNAME}.lnk"
    RMDir "$SMPROGRAMS\${DISPNAME}"
    SetShellVarContext current
  ${EndIf}
  done:
FunctionEnd

; Start the app as the normal (non-elevated) user, so it edits the right HKCU
Function LaunchApp
  Exec '"$WINDIR\explorer.exe" "$INSTDIR\${APPEXE}"'
FunctionEnd

Section "Install"
  SetShellVarContext current

  ; Lock down the program folder (only administrators may change files there) when it is new
  ; or an earlier Auto Dark Mode folder. A folder with other content keeps its permissions.
  StrCpy $Harden 1
  IfFileExists "$INSTDIR\*.*" 0 harden_checked
    IfFileExists "$INSTDIR\${APPEXE}" harden_checked 0
    StrCpy $Harden 0
  harden_checked:

  SetOutPath "$INSTDIR"

  ; close a running copy (also of the old "Auto Dark Mode") so files can be replaced
  nsExec::Exec 'taskkill /F /IM ${APPEXE}'
  nsExec::Exec 'taskkill /F /IM ${OLDEXE}'
  Sleep 400

  File "${APPEXE}"
  File "assets/app.ico"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  ; Inside Program Files the folder simply keeps the normal Program Files permissions (only
  ; administrators may change files; Windows' own apps such as the Start menu may read them) -
  ; earlier versions replaced them, which made the Start menu hide the shortcut, so reset them.
  ; Elsewhere a new folder is locked down: Administrators + SYSTEM full control, Users and
  ; "All (restricted) application packages" read & run (SIDs work in every Windows language).
  StrLen $1 "$PROGRAMFILES64\"
  StrCpy $2 "$INSTDIR" $1
  ${If} $2 == "$PROGRAMFILES64\"
    nsExec::Exec 'icacls "$INSTDIR" /reset /T /C /Q'
  ${ElseIf} $Harden == 1
    nsExec::Exec 'icacls "$INSTDIR" /inheritance:r /grant:r *S-1-5-32-544:(OI)(CI)F *S-1-5-18:(OI)(CI)F *S-1-5-32-545:(OI)(CI)RX *S-1-15-2-1:(OI)(CI)RX *S-1-15-2-2:(OI)(CI)RX /T /C /Q'
  ${EndIf}

  ; moved to a new folder: remove the program files from the old one (only our own files)
  ${If} $OldDir != ""
  ${AndIf} $OldDir != $INSTDIR
  ${AndIf} ${FileExists} "$OldDir\${APPEXE}"
    Delete "$OldDir\${APPEXE}"
    Delete "$OldDir\app.ico"
    Delete "$OldDir\Uninstall.exe"
    RMDir "$OldDir"
    ; autostart pointed to the old folder: move it along
    ReadRegStr $0 HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "AutoDarkModeX"
    ${If} $0 != ""
      Call EnableAutostart
    ${EndIf}
  ${EndIf}

  ; ---- remove the old "Auto Dark Mode" ----
  ; settings are taken over first (only if AutoDarkModeX has none yet)
  CreateDirectory "$APPDATA\AutoDarkModeX"
  ${IfNot} ${FileExists} "$APPDATA\AutoDarkModeX\settings.ini"
  ${AndIf} ${FileExists} "$APPDATA\AutoDarkMode\settings.ini"
    CopyFiles /SILENT "$APPDATA\AutoDarkMode\settings.ini" "$APPDATA\AutoDarkModeX"
  ${EndIf}
  ${If} $LegacyDir != ""
  ${AndIf} ${FileExists} "$LegacyDir\${OLDEXE}"
    Delete "$LegacyDir\${OLDEXE}"
    Delete "$LegacyDir\app.ico"
    Delete "$LegacyDir\Uninstall.exe"
    RMDir "$LegacyDir"
  ${EndIf}
  ${If} ${FileExists} "C:\AutoDarkMode\${OLDEXE}"
    Delete "C:\AutoDarkMode\${OLDEXE}"
    Delete "C:\AutoDarkMode\app.ico"
    Delete "C:\AutoDarkMode\Uninstall.exe"
    RMDir "C:\AutoDarkMode"
  ${EndIf}
  DeleteRegKey HKLM "${OLDKEY}"
  Delete "$DESKTOP\Auto Dark Mode.lnk"
  RMDir /r "$APPDATA\AutoDarkMode"
  ; old autostart entry: replaced by the new one
  ReadRegStr $0 HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "AutoDarkMode"
  ${If} $0 != ""
    DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "AutoDarkMode"
    DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" "AutoDarkMode"
    Call EnableAutostart
  ${EndIf}

  ; silent install (/S) has no finish page: turn autostart on there
  IfSilent 0 +2
    Call EnableAutostart

  ; Desktop shortcut
  ; shortcuts of earlier versions were made for the current user only
  Delete "$DESKTOP\${APPNAME}.lnk"
  Delete "$DESKTOP\${DISPNAME}.lnk"
  Delete "$SMPROGRAMS\${DISPNAME}.lnk"
  ; Desktop and Start menu shortcuts for all users (C:\ProgramData\...\Start Menu\Programs), like other programs
  SetShellVarContext all
  CreateShortCut "$DESKTOP\${DISPNAME}.lnk" "$INSTDIR\${APPEXE}" "" "$INSTDIR\${APPEXE}" 0
  CreateDirectory "$SMPROGRAMS\${DISPNAME}"
  CreateShortCut "$SMPROGRAMS\${DISPNAME}\${DISPNAME}.lnk" "$INSTDIR\${APPEXE}" "" "$INSTDIR\${APPEXE}" 0
  SetShellVarContext current

  ; Add / Remove Programs entry
  WriteRegStr   HKLM "${UNINSTKEY}" "DisplayName"     "${DISPNAME}"
  WriteRegStr   HKLM "${UNINSTKEY}" "DisplayVersion"  "${APPVER}"
  WriteRegStr   HKLM "${UNINSTKEY}" "Publisher"       "${PUBLISHER}"
  WriteRegStr   HKLM "${UNINSTKEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr   HKLM "${UNINSTKEY}" "DisplayIcon"     "$INSTDIR\app.ico"
  WriteRegStr   HKLM "${UNINSTKEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr   HKLM "${UNINSTKEY}" "Comments"        "${COPYRIGHT}"
  WriteRegDWORD HKLM "${UNINSTKEY}" "NoModify" 1
  WriteRegDWORD HKLM "${UNINSTKEY}" "NoRepair" 1
  WriteRegDWORD HKLM "${UNINSTKEY}" "EstimatedSize" 200
SectionEnd

Section "Uninstall"
  SetShellVarContext current
  nsExec::Exec 'taskkill /F /IM ${APPEXE}'
  Sleep 400

  Delete "$DESKTOP\${APPNAME}.lnk"
  Delete "$DESKTOP\${DISPNAME}.lnk"
  Delete "$SMPROGRAMS\${DISPNAME}.lnk"
  SetShellVarContext all
  Delete "$DESKTOP\${DISPNAME}.lnk"
  Delete "$SMPROGRAMS\${DISPNAME}\${DISPNAME}.lnk"
  RMDir "$SMPROGRAMS\${DISPNAME}"
  SetShellVarContext current
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "AutoDarkModeX"
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run" "AutoDarkModeX"
  RMDir /r "$APPDATA\AutoDarkModeX"
  DeleteRegKey HKLM "${UNINSTKEY}"

  Delete "$INSTDIR\${APPEXE}"
  Delete "$INSTDIR\app.ico"
  Delete "$INSTDIR\Uninstall.exe"
  SetOutPath "$TEMP"
  RMDir "$INSTDIR"
SectionEnd
