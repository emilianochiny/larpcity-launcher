; Instalador del VODKA/LARP Launcher.
; Instala por usuario en %LOCALAPPDATA%\LarpCityLauncher\app, sin pedir
; permisos de administrador y sin tocar el juego, los saves ni los mods.

Unicode true
!include "MUI2.nsh"

!ifndef VERSION
  !define VERSION "1.10.0"
!endif
!ifndef FOURPART
  !define FOURPART "1.10.0.0"
!endif

!define APP_NAME "VODKA/LARP Launcher"
!define APP_ID "LarpCityLauncher"

Name "${APP_NAME}"
Caption "${APP_NAME} ${VERSION}"
OutFile "Instalar LarpCity Launcher.exe"
InstallDir "$LOCALAPPDATA\${APP_ID}"
InstallDirRegKey HKCU "Software\${APP_ID}" "InstallDir"
RequestExecutionLevel user
SetCompressor /SOLID lzma
BrandingText "${APP_NAME} ${VERSION}"

VIProductVersion "${FOURPART}"
VIAddVersionKey /LANG=3082 "ProductName" "${APP_NAME}"
VIAddVersionKey /LANG=3082 "FileDescription" "Instalador del launcher VODKA/LARP"
VIAddVersionKey /LANG=3082 "FileVersion" "${VERSION}"
VIAddVersionKey /LANG=3082 "ProductVersion" "${VERSION}"
VIAddVersionKey /LANG=3082 "CompanyName" "LarpCity"
VIAddVersionKey /LANG=3082 "LegalCopyright" "LarpCity Launcher"
VIAddVersionKey /LANG=3082 "Comments" "Instalador para el usuario actual. No requiere administrador."

!define MUI_ICON "app.ico"
!define MUI_UNICON "app.ico"
!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "${APP_NAME} ${VERSION}"
!define MUI_WELCOMEPAGE_TEXT "Instala el launcher VODKA/LARP en tu carpeta de usuario.$\r$\n$\r$\nNo necesita permisos de administrador y no modifica el juego, los saves ni los mods.$\r$\n$\r$\nAl terminar lo vas a poder abrir desde el acceso directo del Escritorio o del menú Inicio.$\r$\n$\r$\nSi no tenés LarpCity, el launcher igual abre la página GTA 6 · VODKA."
!define MUI_FINISHPAGE_TITLE "Instalación completa"
!define MUI_FINISHPAGE_TEXT "${APP_NAME} ${VERSION} quedó instalado.$\r$\n$\r$\nUsá el acceso directo del Escritorio o del menú Inicio para abrirlo.$\r$\n$\r$\nNo incluye GTA 6, LarpCity ni VODKA: para instalar o actualizar VODKA entrá a GTA 6 · VODKA dentro del launcher."
!define MUI_FINISHPAGE_RUN
!define MUI_FINISHPAGE_RUN_FUNCTION LaunchLauncher
!define MUI_FINISHPAGE_RUN_TEXT "Abrir ${APP_NAME} ahora"
!define MUI_FINISHPAGE_SHOWREADME "$INSTDIR\app\LEEME-LAUNCHER.txt"
!define MUI_FINISHPAGE_SHOWREADME_TEXT "Ver la guía (LEEME-LAUNCHER.txt)"
!define MUI_FINISHPAGE_SHOWREADME_NOTCHECKED
!define MUI_UNFINISHPAGE_NOAUTOCLOSE

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "LICENSE"
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Spanish"

Function LaunchLauncher
  ; wscript.exe directo evita problemas si .vbs no está asociado a WSH.
  ExecShell "open" "$SYSDIR\wscript.exe" '"$INSTDIR\app\LarpCity Launcher.vbs"'
FunctionEnd

Section "Launcher" SecLauncher
  SectionIn RO
  SetOutPath "$INSTDIR\app"
  File "LarpCity Launcher.ps1"
  File "LarpCity Launcher.cmd"
  File "LarpCity Launcher.vbs"
  File "update-source.txt"
  File "LEEME-LAUNCHER.txt"
  File "LICENSE"
  File "/oname=LarpCityLauncher.ico" "app.ico"

  WriteUninstaller "$INSTDIR\Desinstalar.exe"

  CreateShortcut "$DESKTOP\VODKA LARP Launcher.lnk" "$SYSDIR\wscript.exe" '"$INSTDIR\app\LarpCity Launcher.vbs"' "$INSTDIR\app\LarpCityLauncher.ico" 0
  CreateDirectory "$SMPROGRAMS\VODKA LARP Launcher"
  CreateShortcut "$SMPROGRAMS\VODKA LARP Launcher\VODKA LARP Launcher.lnk" "$SYSDIR\wscript.exe" '"$INSTDIR\app\LarpCity Launcher.vbs"' "$INSTDIR\app\LarpCityLauncher.ico" 0
  CreateShortcut "$SMPROGRAMS\VODKA LARP Launcher\Desinstalar.lnk" "$INSTDIR\Desinstalar.exe"

  WriteRegStr HKCU "Software\${APP_ID}" "InstallDir" "$INSTDIR"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "DisplayName" "${APP_NAME}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "Publisher" "LarpCity"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "DisplayIcon" "$INSTDIR\app\LarpCityLauncher.ico"
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "UninstallString" '"$INSTDIR\Desinstalar.exe"'
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "NoModify" 1
  WriteRegDWORD HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}" "NoRepair" 1
SectionEnd

Section "Uninstall"
  ; Quita solo lo que instala el instalador. Conserva game-root.txt y las
  ; carpetas backups (actualizaciones del launcher) dentro de app.
  Delete "$DESKTOP\VODKA LARP Launcher.lnk"
  Delete "$SMPROGRAMS\VODKA LARP Launcher\VODKA LARP Launcher.lnk"
  Delete "$SMPROGRAMS\VODKA LARP Launcher\Desinstalar.lnk"
  RMDir "$SMPROGRAMS\VODKA LARP Launcher"

  Delete "$INSTDIR\app\LarpCity Launcher.ps1"
  Delete "$INSTDIR\app\LarpCity Launcher.cmd"
  Delete "$INSTDIR\app\LarpCity Launcher.vbs"
  Delete "$INSTDIR\app\update-source.txt"
  Delete "$INSTDIR\app\LEEME-LAUNCHER.txt"
  Delete "$INSTDIR\app\LICENSE"
  Delete "$INSTDIR\app\LarpCityLauncher.ico"
  RMDir "$INSTDIR\app"
  Delete "$INSTDIR\Desinstalar.exe"
  RMDir "$INSTDIR"

  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}"
  DeleteRegKey HKCU "Software\${APP_ID}"
SectionEnd
