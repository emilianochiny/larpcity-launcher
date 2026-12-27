# VODKA/LARP Launcher - launcher para LarpCity v1.3.x (AMD/NVIDIA), con modo VODKA para GTA 6.
# Se actualiza solo: reemplaza unicamente archivos del launcher, con firma SHA256 y backup.
# No toca saves, cache, settings.ini ni la carpeta del juego salvo que confirmes
# explicitamente "Traer partidas", que copia saves con backup previo.
# El panel Graficos escribe unicamente lo que guardes, con backup de settings.ini.
# El modo VODKA lanza GTA 6 con vodka.exe y actualiza VODKA desde GitHub con backup.
# Cierra esta ventana y el juego sigue; el proceso del juego es independiente.

param([switch]$Historial, [switch]$Diagnostico, [switch]$Graficos, [switch]$SinIntro, [switch]$SinNovedades)

$script:LauncherVersion = '1.12.0'
$script:PublishedIntroVideoUrl = 'https://raw.githubusercontent.com/emilianochiny/larpcity-launcher/main/intro-video.mp4'
$script:PublishedIntroVideoSha256 = '74C1386B5A2542CDF679705704A3FA338CA8772FA1B77EBBDF2D891A139A1E1F'

# Novedades que se muestran una vez al estrenar una version del launcher.
$script:LauncherNovedades = [ordered]@{
    '1.12.0' = @(
        'El launcher ahora abre aunque no tengas LarpCity instalado. La página GTA 6 · VODKA queda disponible para instalar, actualizar y configurar VODKA por separado.',
        'Si falta LarpCity, solo se desactiva el botón de jugar LarpCity; el launcher no copia archivos a ninguna carpeta Larp ni vuelve a pedir esa carpeta al iniciar.'
    )
    '1.11.0' = @(
        'La intro con video vuelve a reproducirse en la instalación y en modo portable: video de 20 segundos con su música, barra de progreso y tips.',
        'Usa el video local de intro-video.txt o, si no hay, descarga una vez el MP4 público y verifica su SHA-256. La canción local opcional sigue disponible para la intro animada.'
    )
    '1.10.0' = @(
        'La recuperación segura detecta cierres conocidos de VODKA en los logs y reintenta una sola vez en modo diagnóstico.',
        'El intento queda registrado, no toca saves y si vuelve a fallar se detiene sin repetir el ciclo.'
    )
    '1.9.9' = @(
        'La intro publicada incluye el video autorizado de 20 segundos con su música, barra de progreso y tips.',
        'Si no existe un video local, el launcher descarga el MP4 público una vez y verifica su SHA-256 antes de usarlo.'
    )
    '1.9.8' = @(
        'La intro admite un video local opcional desde intro-video.txt o LARPCITY_INTRO_VIDEO.',
        'El video muestra barra de progreso, porcentaje y tips rotativos; el video local puede ser propio o contar con permiso de uso.'
    )
    '1.9.7' = @(
        'La intro admite una canción local opcional y puede durar hasta 20 segundos.',
        'El audio se configura con intro-audio.txt o LARPCITY_INTRO_AUDIO; nunca se sube al repositorio público.'
    )
    '1.9.6' = @(
        'Sistema ahora muestra si la instalación tiene FSR, FSR Frame Generation, DLSS y DLSS Frame Generation.',
        'La compatibilidad se informa con los archivos reales de cada instalación; no promete runtimes que no estén presentes.'
    )
    '1.9.5' = @(
        'Nueva acción "Traer partidas" en Partidas: elegís otra instalación y copia tus saves al launcher nuevo.',
        'Antes de copiar, guarda un backup completo de los saves que ya tenga esta instalación. No borra la instalación anterior.',
        'El launcher usa FSR en Radeon y DLSS en NVIDIA solo cuando las DLLs compatibles existen en la instalación.'
    )
    '1.9.4' = @(
        'Diseño renovado: portadas neón para LarpCity y GTA 6 X VODKA, tarjetas con bordes suaves y detalles verdes.',
        'Botones con iluminación progresiva al pasar el mouse, respuesta al pulsar y foco visible para teclado.',
        'Incluye la intro GTA 6 X VODKA y las transiciones corregidas. Se mantiene la versión 1.9.4.',
        'Diagnóstico automático de cierres de VODKA y pruebas de recuperación de un solo inicio para firmas conocidas.'
    )
    '1.9.3' = @(
        'Launcher bilingüe: Español e English. Se elige en Sistema › Idioma; si no elegís, usa el idioma de Windows.',
        'Al cambiar el idioma, la ventana se vuelve a abrir al instante en el idioma elegido, sin tocar saves, ajustes ni mods.'
    )
    '1.9.2' = @(
        'Botón "Copiar mods de LarpCity a VODKA" en la página GTA 6 · VODKA: crea VODKA\mods si no existe, copia los mods y respalda lo que reemplaza.'
    )
    '1.9.1' = @(
        'Nueva marca VODKA/LARP en la barra lateral, el título de la ventana, la intro y Registros.',
        'Cronómetro en vivo para LarpCity y GTA 6 con VODKA: cuenta el tiempo de juego cada segundo.',
        'El tiempo de juego aparece en SESIÓN ACTUAL, en Jugar (Sesión) y en la página GTA 6 · VODKA.',
        'Página GTA 6 · VODKA: detecta, lanza, instala o actualiza VODKA con SHA-256 y backup, sin tocar saves.',
        'Ventana de Novedades: se muestra una vez al actualizar el launcher y podés reabrirla desde Sistema.'
    )
}
$script:LauncherNovedadesEn = [ordered]@{
    '1.12.0' = @(
        'The launcher now opens even when LarpCity is not installed. The GTA 6 · VODKA page remains available to install, update and configure VODKA separately.',
        'When LarpCity is missing, only the LarpCity play button is disabled; the launcher does not copy files into any Larp folder or ask for that folder at startup.'
    )
    '1.11.0' = @(
        'The video intro plays again in the installed and portable launcher: 20-second video with its music, progress bar and tips.',
        'It uses the local video from intro-video.txt or, if missing, downloads the public MP4 once and verifies its SHA-256. The optional local song is still available for the animated intro.'
    )
    '1.10.0' = @(
        'Safe recovery detects known VODKA exits in the logs and retries once in diagnostic mode.',
        'The attempt is recorded, never touches saves, and stops without looping if it fails again.'
    )
    '1.9.9' = @(
        'The published intro includes the authorized 20-second video with its music, progress bar and tips.',
        'If no local video exists, the launcher downloads the public MP4 once and verifies its SHA-256 before using it.'
    )
    '1.9.8' = @(
        'The intro supports an optional local video from intro-video.txt or LARPCITY_INTRO_VIDEO.',
        'The video shows a progress bar, percentage and rotating tips; local video must be owned or licensed.'
    )
    '1.9.7' = @(
        'The intro supports an optional local song and can last up to 20 seconds.',
        'Audio is configured with intro-audio.txt or LARPCITY_INTRO_AUDIO; it is never uploaded to the public repository.'
    )
    '1.9.6' = @(
        'System now shows whether the installation has FSR, FSR Frame Generation, DLSS and DLSS Frame Generation.',
        'Compatibility is reported from the actual files in each installation; it never promises runtimes that are not present.'
    )
    '1.9.5' = @(
        'New "Import saves" action in Saves: choose another installation and copy your saves to the new launcher.',
        'Before copying, it creates a full backup of the saves already in this installation. It never deletes the old installation.',
        'The launcher uses FSR on Radeon and DLSS on NVIDIA only when compatible DLLs exist in the installation.'
    )
    '1.9.4' = @(
        'Refreshed design: neon covers for LarpCity and GTA 6 X VODKA, soft card borders and green accents.',
        'Buttons with smooth hover lighting, pressed feedback and visible keyboard focus.',
        'Includes the GTA 6 X VODKA intro and corrected transitions. Version remains 1.9.4.',
        'Automatic VODKA crash reports and single-launch recovery trials for known signatures.'
    )
    '1.9.3' = @(
        'Bilingual launcher: Español and English. Pick it in System › Language; otherwise it follows the Windows language.',
        'Changing the language reopens the window instantly in the selected language, without touching saves, settings or mods.'
    )
    '1.9.2' = @(
        'New "Copy mods from LarpCity to VODKA" button on the GTA 6 · VODKA page: creates VODKA\mods if missing, copies the mods and backs up whatever it replaces.'
    )
    '1.9.1' = @(
        'New VODKA/LARP branding in the sidebar, window title, intro and Logs.',
        'Live session timer for LarpCity and GTA 6 with VODKA: counts play time every second.',
        'Play time is shown in CURRENT SESSION, in Play (Session) and on the GTA 6 · VODKA page.',
        'GTA 6 · VODKA page: detects, launches, installs or updates VODKA with SHA-256 and backup, without touching saves.',
        'What''s New window: shown once after updating the launcher and can be reopened from System.'
    )
}
$script:SkipNovedades = [bool]($SinNovedades -or $Historial -or $Graficos -or $Diagnostico)

# --- idioma (es / en) ------------------------------------------------------
# Preferencia guardada en launcher-idioma.txt junto al launcher. Si no existe,
# se usa LARPCITY_LANG (pruebas) o el idioma de Windows (es -> es, otro -> en).
$script:LangDir = $PSScriptRoot
if (-not $script:LangDir) {
    try { $script:LangDir = Split-Path -Parent $MyInvocation.MyCommand.Path } catch {}
}
$script:LangFile = ''
if ($script:LangDir) { $script:LangFile = Join-Path $script:LangDir 'launcher-idioma.txt' }

function Get-SavedUiLanguage {
    try {
        if ($script:LangFile -and (Test-Path -LiteralPath $script:LangFile -PathType Leaf)) {
            $v = @(Get-Content -LiteralPath $script:LangFile -TotalCount 1 -ErrorAction SilentlyContinue)
            if ($v.Count -gt 0 -and $v[0]) {
                $t = ([string]$v[0]).Trim().ToLowerInvariant()
                if ($t -eq 'es' -or $t -eq 'en') { return $t }
            }
        }
    } catch {}
    return ''
}
function Get-EnvUiLanguage {
    $v = [Environment]::GetEnvironmentVariable('LARPCITY_LANG')
    if ($v) {
        $t = ([string]$v).Trim().ToLowerInvariant()
        if ($t -eq 'es' -or $t -eq 'en') { return $t }
    }
    return ''
}
function Get-SystemUiLanguage {
    try {
        $n = [string][System.Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName
        if ($n -and $n.ToLowerInvariant() -eq 'es') { return 'es' }
    } catch {}
    return 'en'
}
$script:UiLang = Get-SavedUiLanguage
if (-not $script:UiLang) { $script:UiLang = Get-EnvUiLanguage }
if (-not $script:UiLang) { $script:UiLang = Get-SystemUiLanguage }

$script:EnAudit = [Environment]::GetEnvironmentVariable('LARPCITY_LANG_AUDIT')
if ($script:EnAudit -and $script:UiLang -ne 'en') { $script:EnAudit = '' }
if ($script:EnAudit) { try { [System.IO.File]::WriteAllText($script:EnAudit, '', (New-Object System.Text.UTF8Encoding($false))) } catch {} }

# [lang-en] bloque generado desde dict-*.tsv (no editar a mano)
$script:En = @{
    "-" = "-"
    "  (no disponible)" = "  (not available)"
    "  Abrir carpeta de registros" = "  Open logs folder"
    "  Cerrar el juego" = "  Close the game"
    "  EN PARTIDA" = "  IN GAME"
    "  LISTO PARA JUGAR" = "  READY TO PLAY"
    "  Listo. Se guarda solo lo elegido, con backup previo de settings.ini." = "  Ready. Only what you chose is saved, with a previous settings.ini backup."
    "  No existe settings.ini. Abre el juego una vez para crear el perfil." = "  settings.ini does not exist. Open the game once to create the profile."
    " (PID {0})" = " (PID {0})"
    " + launcher" = " + launcher"
    " · Clic para revisar." = " · Click to check."
    " Abrir carpeta de registros" = " Open logs folder"
    " Compatible" = " Compatible"
    " game_scarlett_master.exe encontrado" = " game_scarlett_master.exe found"
    " Instalado (version desconocida)" = " Installed (version unknown)"
    " Instalado v{0}" = " Installed v{0}"
    " No compatible" = " Not compatible"
    " Sin GPU" = " No GPU"
    "`n`nAviso: no se pudieron verificar todos los runtimes ({0}).`nRevisa el log: {1}`nCuando tengas conexion puedes ejecutar scripts\get-runtimes.ps1 desde la carpeta VODKA." = "`n`nWarning: not all runtimes could be verified ({0}).`nCheck the log: {1}`nWhen you have a connection you can run scripts\get-runtimes.ps1 from the VODKA folder."
    "`n`nCierra GTA 6 y VODKA (incluido VODKA Launcher) y vuelve a intentar. No se cierran procesos automaticamente." = "`n`nClose GTA 6 and VODKA (including VODKA Launcher) and try again. Processes are not closed automatically."
    "`n`nEsta operación no cierra procesos automáticamente." = "`n`nThis operation does not close processes automatically."
    "`n`nEsta operacion no cierra procesos automaticamente. (VODKA Launcher tambien debe estar cerrado.)" = "`n`nThis operation does not close processes automatically. (VODKA Launcher must also be closed.)"
    "`n`nNo se pudo comprobar el proceso de runtimes." = "`n`nCouldn't check the runtimes process."
    "`n`nNo se pudo iniciar el script de runtimes: {0}" = "`n`nCouldn't start the runtimes script: {0}"
    "`n`nNo se verificaron los runtimes: falta scripts\get-runtimes.ps1." = "`n`nRuntimes weren't verified: scripts\get-runtimes.ps1 is missing."
    "`n`nRuntimes D3D12, FSR y SDL3 verificados con el script oficial de VODKA." = "`n`nRuntimes D3D12, FSR and SDL3 verified with the official VODKA script."
    "`nBackup de lo reemplazado: {0}" = "`nBackup of what was replaced: {0}"
    "`nEl backup quedo en {0} (no se pudo restaurar todo: {1})" = "`nThe backup is at {0} (couldn't restore everything: {1})"
    "`nFaltan: {0}" = "`nMissing: {0}"
    "`nNo se pudo limpiar del todo la copia parcial: {0}" = "`nCouldn't fully clean up the partial copy: {0}"
    "`nSe restauro el estado anterior desde el backup." = "`nThe previous state was restored from backup."
    "!  {0}" = "!  {0}"
    "!  {0} de 6 correctas · revisa los avisos" = "!  {0} of 6 passed · check the warnings"
    "!  Juego abierto (PID {0}). Ciérralo para cambiar settings.ini." = "!  Game open (PID {0}). Close it to change settings.ini."
    "! Elige la carpeta con game_scarlett_master.exe" = "! Pick the folder with game_scarlett_master.exe"
    "! Falta vodka.exe o shader-replace" = "! Missing vodka.exe or shader-replace"
    "! VRAM justa" = "! Tight VRAM"
    "{0:N1} fps · {1:N0} draws" = "{0:N1} fps · {1:N0} draws"
    "{0:N1} GB · {1:N1} libres" = "{0:N1} GB · {1:N1} free"
    "{0}  6 de 6 comprobaciones correctas" = "{0}  6 of 6 checks passed"
    "{0}  AVISO NVIDIA · BUILD AMD" = "{0}  NVIDIA NOTICE · AMD BUILD"
    "{0}  AVISO NVIDIA · DLSS OFF" = "{0}  NVIDIA NOTICE · DLSS OFF"
    "{0}  AVISO NVIDIA · PERFIL PENDIENTE" = "{0}  NVIDIA NOTICE · PROFILE PENDING"
    "{0} (carpeta de LarpCity)" = "{0} (LarpCity folder)"
    "{0} (con avisos)" = "{0} (with warnings)"
    "{0} (respaldo LarpCity)" = "{0} (LarpCity fallback)"
    "{0} (sin game_scarlett_master.exe)" = "{0} (no game_scarlett_master.exe)"
    "{0} {1}" = "{0} {1}"
    "{0} · launcher v{1}" = "{0} · launcher v{1}"
    "{0} archivos · {1:N1} MB" = "{0} files · {1:N1} MB"
    "{0} MiB (por defecto)" = "{0} MiB (default)"
    "¿Copiar mods de LarpCity a VODKA?`n`nOrigen:`n{0}`n`nDestino:`n{1}`n`n{2}`n`n{3}`nSe omiten *.log, *.bak-* y *.disabled.`n`nSi se reemplaza algo, antes se guarda en backups\vodka-mods-<fecha> dentro de VODKA.`n`nContinuar?" = "Copy mods from LarpCity to VODKA?`n`nSource:`n{0}`n`nDestination:`n{1}`n`n{2}`n`n{3}`n*.log, *.bak-* and *.disabled are skipped.`n`nIf something is replaced, it is first saved in backups\vodka-mods-<date> inside VODKA.`n`nContinue?"
    "¿Usar esta carpeta para GTA 6 Xbox?`n`n{0}" = "Use this folder for GTA 6 Xbox?`n`n{0}"
    "00:00" = "00:00"
    "1. Descarga el ZIP NVIDIA FULL de LarpCity v1.3.x." = "1. Download the NVIDIA FULL ZIP of LarpCity v1.3.x."
    "2. Cierra el juego y el launcher. Extráelo en una carpeta NUEVA y vacía (no dentro de la carpeta del juego)." = "2. Close the game and the launcher. Extract it into a NEW empty folder (not inside the game folder)."
    "2x (1 fotograma extra)" = "2x (1 extra frame)"
    "3. En la carpeta nueva ejecuta update-from-old-folder.cmd y elige tu carpeta Larp actual: trae partidas, ajustes, mods y game-dir.txt." = "3. In the new folder run update-from-old-folder.cmd and choose your current Larp folder: it brings saves, settings, mods and game-dir.txt."
    "3x (2 fotogramas extra)" = "3x (2 extra frames)"
    "4. Como administrador, en la carpeta nueva Larp\bin: .\larp.exe nv-profile --mb 2048" = "4. As administrator, in the new Larp\bin folder: .\larp.exe nv-profile --mb 2048"
    "4x (3 fotogramas extra)" = "4x (3 extra frames)"
    "5. Inicia con series-s.cmd. El primer arranque reconstruye la caché de shaders (30-60 min); déjalo terminar." = "5. Start with series-s.cmd. The first launch rebuilds the shader cache (30-60 min); let it finish."
    "5x (4 fotogramas extra)" = "5x (4 extra frames)"
    "6. En Ajustes > ajustes gráficos: DLSS Quality. FG 2x solo en RTX 40/50." = "6. In Settings > graphics settings: DLSS Quality. FG 2x only on RTX 40/50."
    "60 fps" = "60 fps"
    "6x (5 fotogramas extra)" = "6x (5 extra frames)"
    "8 GB o más de VRAM recomendado para 1080p." = "8 GB or more of VRAM recommended for 1080p."
    "8 ms" = "8 ms"
    "abierto" = "open"
    "Abrir ajustes gráficos" = "Open graphics settings"
    "Abrir Backups" = "Open Backups"
    "Abrir carpeta de diagnósticos" = "Open diagnostics folder"
    "Abrir carpeta de logs" = "Open logs folder"
    "Abrir carpeta del juego" = "Open game folder"
    "Abrir carpeta Mods" = "Open Mods folder"
    "Abrir carpeta VODKA" = "Open VODKA folder"
    "Abrir launcher-config.json" = "Open launcher-config.json"
    "Abrir LEEME" = "Open README"
    "Abrir Registros" = "Open Logs"
    "Abrir Saves" = "Open Saves"
    "Abrir settings.ini" = "Open settings.ini"
    "Abrir VODKA Launcher" = "Open VODKA Launcher"
    "Aceptar" = "Accept"
    "Actualizacion cancelada: hay procesos de VODKA o GTA 6 abiertos." = "Update cancelled: VODKA or GTA 6 processes are open."
    "ACTUALIZACIÓN DISPONIBLE" = "UPDATE AVAILABLE"
    "ACTUALIZACIÓN INSTALADA" = "UPDATE INSTALLED"
    "Actualizacion v{0} disponible. Clic para instalarla." = "Update v{0} available. Click to install it."
    "Actualizado a v{0}" = "Updated to v{0}"
    "Actualizado de v{0} a v{1}. Tus partidas, ajustes y mods no se tocaron." = "Updated from v{0} to v{1}. Your saves, settings and mods were not touched."
    "ACTUALIZAR / INSTALAR" = "UPDATE / INSTALL"
    "Actualizar / reparar descarga solo el release oficial de github.com/emilianochiny/lumen-runtime-local, verifica SHA-256, hace backup y conserva data, cache, bindings.ini, launcher-config.json, vodka-portable.txt y runtimes. Nunca cierra procesos abiertos." = "Update / repair downloads only the official release from github.com/emilianochiny/lumen-runtime-local, verifies SHA-256, backs up and keeps data, cache, bindings.ini, launcher-config.json, vodka-portable.txt and runtimes. It never closes open processes."
    "Actualizar / reparar VODKA" = "Update / repair VODKA"
    "Actualizar / reparar VODKA en:`n`n{0}`nVersion instalada: {1}`n`nSe descarga el ultimo release oficial (vodka-win64.zip y SHA256SUMS.txt), se verifica SHA-256 y se hace backup en backups\vodka-update-<fecha>.`n`nSe reemplazan vodka.exe, vodka-launcher.exe, README.md, CHANGELOG.md, LICENSE, shader-replace y las carpetas del paquete.`n`nSe conservan data, cache, bindings.ini, launcher-config.json, vodka-portable.txt y los runtimes (D3D12, fsr, SDL3.dll).`n`nContinuar?" = "Update / repair VODKA in:`n`n{0}`nInstalled version: {1}`n`nThe latest official release is downloaded (vodka-win64.zip and SHA256SUMS.txt), SHA-256 is verified and a backup is made in backups\vodka-update-<date>.`n`nvodka.exe, vodka-launcher.exe, README.md, CHANGELOG.md, LICENSE, shader-replace and the package folders are replaced.`n`ndata, cache, bindings.ini, launcher-config.json, vodka-portable.txt and the runtimes (D3D12, fsr, SDL3.dll) are kept.`n`nContinue?"
    "Ajustes" = "Settings"
    "AJUSTES DE IMAGEN" = "IMAGE SETTINGS"
    "Al lanzar GTA 6 de nuevo, VODKA carga los mods de la carpeta mods. No se tocaron saves, ajustes ni datos del juego." = "When you launch GTA 6 again, VODKA loads the mods from the mods folder. Saves, settings and game data were not touched."
    "AMD FidelityFX frame generation (2x)." = "AMD FidelityFX frame generation (2x)."
    "Aplicar ahora" = "Apply now"
    "Aplicar perfil NVIDIA (2048 MB)" = "Apply NVIDIA profile (2048 MB)"
    "Aplicar recomendado para esta GPU" = "Apply recommended for this GPU"
    "Archivo no permitido en la actualizacion: {0}" = "File not allowed in the update: {0}"
    "Archivos copiados: {0} ({1} nuevos, {2} reemplazados)." = "Files copied: {0} ({1} new, {2} replaced)."
    "Archivos del juego presentes · WorldSmith no instalado" = "Game files present · WorldSmith not installed"
    "Archivos del juego y WorldSmith presentes" = "Game files and WorldSmith present"
    "Archivos respaldados: " = "Backed up files: "
    "Archivos: {0} ({1} nuevos, {2} ya existen y se reemplazan)." = "Files: {0} ({1} new, {2} already exist and will be replaced)."
    "Archivos: {0} (todos nuevos)." = "Files: {0} (all new)."
    "Armas" = "Weapons"
    "Arrancando el juego" = "Starting the game"
    "Arrancando vodka.exe..." = "Starting vodka.exe..."
    "Autoguardado" = "Autosave"
    "AVISO NVIDIA" = "NVIDIA NOTICE"
    "Aviso NVIDIA: {0}" = "NVIDIA notice: {0}"
    "ayer " = "yesterday "
    "Backup automático de settings.ini antes de guardar." = "Automatic settings.ini backup before saving."
    "Backup creado:`n`n{0}" = "Backup created:`n`n{0}"
    "Backup de las partidas actuales: {0}" = "Backup of the current saves: {0}"
    "Backup de mods de VODKA antes de copiar mods de LarpCity" = "VODKA mods backup before copying LarpCity mods"
    "Backup de VODKA antes de {0}" = "VODKA backup before {0}"
    "Backup: " = "Backup: "
    "Backup: {0}" = "Backup: {0}"
    "Borrar" = "Clear"
    "Borrar solo limpia esta vista; play.log y crashes.log no se modifican." = "Clear only empties this view; play.log and crashes.log are not modified."
    "BROWSE" = "BROWSE"
    "BROWSE solo cambia game-dir.txt. Los logs son de solo lectura." = "BROWSE only changes game-dir.txt. Logs are read-only."
    "Build AMD en GPU NVIDIA: cambiar al build NVIDIA FULL." = "AMD build on an NVIDIA GPU: switch to the NVIDIA FULL build."
    "Build del juego: {0}{1}" = "Game build: {0}{1}"
    "Build NVIDIA + DLSS Quality ({0}). Sin avisos." = "NVIDIA build + DLSS Quality ({0}). No notices."
    "BUILD Y NVIDIA" = "BUILD AND NVIDIA"
    "Buscando actualizacion..." = "Checking for updates..."
    "Buscando la ultima version de VODKA en GitHub..." = "Looking for the latest VODKA version on GitHub..."
    "Buscando..." = "Searching..."
    "Buscar actualizacion" = "Check for updates"
    "Buscar actualización" = "Check for updates"
    "Buscar actualizacion consulta el ultimo release oficial en GitHub. Actualizar / reparar (o Instalar si no hay VODKA) descarga vodka-win64.zip y SHA256SUMS.txt, verifica el SHA-256 y aplica con backup." = "Check for updates queries the latest official GitHub release. Update / repair (or Install if VODKA is missing) downloads vodka-win64.zip and SHA256SUMS.txt, verifies SHA-256 and applies with backup."
    "BY EMILIO C." = "BY EMILIO C."
    "Calidad" = "Quality"
    "Calidad: {0}" = "Quality: {0}"
    "Cambiar carpeta del juego" = "Change game folder"
    "Cambiar carpeta VODKA" = "Change VODKA folder"
    "Cancelar" = "Cancel"
    "CARGANDO" = "LOADING"
    "Carpeta de partidas" = "Saves folder"
    "Carpeta del juego" = "Game folder"
    "CARPETA DEL JUEGO  ·  GTA 6 XBOX" = "GAME FOLDER  ·  GTA 6 XBOX"
    "Carpeta guardada:`n`n{0}" = "Folder saved:`n`n{0}"
    "Carpeta VODKA" = "VODKA folder"
    "Carpeta: {0}" = "Folder: {0}"
    "CARPETAS Y ARCHIVOS" = "FOLDERS AND FILES"
    "Cerrá GTA 6 y VODKA antes de copiar mods.`n`nProcesos abiertos:`n  " = "Close GTA 6 and VODKA before copying mods.`n`nOpen processes:`n  "
    "cerrado" = "closed"
    "Cerrados" = "Closed"
    "Cerrando el juego..." = "Closing the game..."
    "Cerrar" = "Close"
    "Cerrar LarpCity ahora? Si la partida no se ha guardado, puedes perder el progreso." = "Close LarpCity now? If the save hasn't been stored, you may lose progress."
    "Cierra el juego antes de cambiar la carpeta de GTA 6 Xbox." = "Close the game before changing the GTA 6 Xbox folder."
    "Cierra el juego antes de cambiar settings.ini. Mientras juega, el juego mantiene y reescribe ese archivo." = "Close the game before changing settings.ini. While playing, the game keeps and rewrites that file."
    "Cierra el juego antes de editar settings.ini. Mientras juega, el juego mantiene y reescribe ese archivo." = "Close the game before editing settings.ini. While playing, the game keeps and rewrites that file."
    "Cierra el juego antes de hacer el backup: asi la partida y los ajustes se copian completos." = "Close the game before making the backup, so the save and settings are copied completely."
    "Cierra el juego antes de traer partidas: así no se copia ningún archivo a medio escribir." = "Close the game before importing saves, so no half-written file is copied."
    "Cierra GTA 6 y VODKA antes de actualizar.`n`nProcesos abiertos:`n  " = "Close GTA 6 and VODKA before updating.`n`nOpen processes:`n  "
    "Cierra y vuelve a abrir el launcher para aplicar los cambios. Tus partidas, ajustes y mods no se han tocado." = "Close and reopen the launcher to apply the changes. Your saves, settings and mods were not touched."
    "CLIC / SHIFT PARA SALTAR" = "CLICK / SHIFT TO SKIP"
    "Clic para buscar actualizacion" = "Click to check for updates"
    "codigo de salida {0}" = "exit code {0}"
    "CÓMO CAMBIAR AL BUILD NVIDIA" = "HOW TO SWITCH TO THE NVIDIA BUILD"
    "COMPATIBILIDAD" = "COMPATIBILITY"
    "Comprobar todo de nuevo" = "Check everything again"
    "Conectando con GitHub para descargar vodka-win64.zip..." = "Connecting to GitHub to download vodka-win64.zip..."
    "CONSEJO: " = "TIP: "
    "Consejo: NVIDIA RTX 40/50 → DLSS Quality + 2x. AMD → FSR Quality y FG Off. Se aplica al iniciar el juego." = "Tip: NVIDIA RTX 40/50 → DLSS Quality + 2x. AMD → FSR Quality and FG Off. Applied when the game starts."
    "Consulta las sesiones, los crashes y el diagnóstico en la consola de Registros. También puedes abrir la carpeta de logs." = "Check sessions, crashes and diagnostics in the Logs console. You can also open the logs folder."
    "Consultando el ultimo release oficial de VODKA en GitHub..." = "Checking the latest official VODKA release on GitHub..."
    "CONTROLES Y NOTAS" = "CONTROLS AND NOTES"
    "Copia ajustes y partida en un ZIP con fecha. Solo funciona con el juego cerrado, para no capturar archivos a medio escribir." = "Copies settings and save into a dated ZIP. Only works with the game closed, so no half-written files are captured."
    "COPIA COMPLETA" = "FULL COPY"
    "Copia de mods cancelada: falló el backup." = "Mod copy cancelled: the backup failed."
    "Copia de mods cancelada: hay procesos de VODKA o GTA 6 abiertos." = "Mod copy cancelled: VODKA or GTA 6 processes are open."
    "Copiadas " = "Copied "
    "Copiadas {0} lineas" = "Copied {0} lines"
    "Copiando archivos nuevos..." = "Copying new files..."
    "Copiando mods de LarpCity a VODKA..." = "Copying mods from LarpCity to VODKA..."
    "Copiar" = "Copy"
    "Copiar partidas desde otra instalación" = "Import saves from another installation"
    "Copiar diagnostico" = "Copy diagnostic"
    "Copiar mods de LarpCity a VODKA" = "Copy mods from LarpCity to VODKA"
    "CPU" = "CPU"
    "CPU: {0}" = "CPU: {0}"
    "Creando backup de los archivos actuales..." = "Creating a backup of the current files..."
    "Crear backup completo" = "Create full backup"
    "¿Traer partidas al launcher nuevo?`n`nOrigen:`n{0}`n`nDestino:`n{1}`n`nArchivos de origen: {2}`nArchivos actuales que se respaldarán: {3}`n`nSe copia el origen encima del destino, sin borrar la instalación anterior. Antes se crea un backup de los saves actuales.`n`n¿Continuar?" = "Import saves into the new launcher?`n`nSource:`n{0}`n`nDestination:`n{1}`n`nSource files: {2}`nCurrent files to back up: {3}`n`nThe source is copied over the destination without deleting the old installation. The current saves are backed up first.`n`nContinue?"
    "DATOS DE LA INSTALACION" = "INSTALLATION DATA"
    "default" = "default"
    "Default (juego)" = "Default (game)"
    "Descarga completa. Verificando SHA-256..." = "Download complete. Verifying SHA-256..."
    "Descargando VODKA... {0:N1} MB" = "Downloading VODKA... {0:N1} MB"
    "Descargando VODKA... {0}% ({1:N1} / {2:N1} MB)" = "Downloading VODKA... {0}% ({1:N1} / {2:N1} MB)"
    "Descargando vodka-win64.zip..." = "Downloading vodka-win64.zip..."
    "desconocida" = "unknown"
    "Desplazamiento automatico" = "Auto-scroll"
    "Destino: " = "Destination: "
    "Destino: {0}" = "Destination: {0}"
    "DETECCIÓN" = "DETECTION"
    "Detectando hardware..." = "Detecting hardware..."
    "Detectando VODKA..." = "Detecting VODKA..."
    "Diagnostico copiado al portapapeles" = "Diagnostic copied to clipboard"
    "Diagnóstico creado:`n`n{0}" = "Diagnostic created:`n`n{0}"
    "DittoSR FG" = "DittoSR FG"
    "DLSS FG" = "DLSS FG"
    "DLSS FG real necesita RTX 40/50. En RTX 20/30 usa FSR o MVFG." = "Real DLSS FG needs RTX 40/50. On RTX 20/30 use FSR or MVFG."
    "DLSS no está activo" = "DLSS is not active"
    "Driver: {0}" = "Driver: {0}"
    "DualSense compatible. Gatillos adaptativos activados." = "DualSense compatible. Adaptive triggers enabled."
    "El archivo {0} no coincide con la firma." = "File {0} doesn't match the signature."
    "El archivo de actualizacion no es de LarpCity." = "The update file is not from LarpCity."
    "El archivo de actualizacion no es JSON valido." = "The update file is not valid JSON."
    "El build AMD no activa DLSS ni el perfil NVIDIA. Pasa al build NVIDIA FULL; tus partidas y ajustes se conservan." = "The AMD build does not enable DLSS or the NVIDIA profile. Switch to the NVIDIA FULL build; your saves and settings are kept."
    "El build AMD no usa DLSS ni el perfil NVIDIA. Cambia al build NVIDIA FULL; tus partidas y ajustes se conservan." = "The AMD build doesn't use DLSS or the NVIDIA profile. Switch to the NVIDIA FULL build; your saves and settings are kept."
    "El cambio se aplica al instante: la ventana se vuelve a abrir en el idioma elegido." = "The change applies instantly: the window reopens in the selected language."
    "El contenido de {0} no es valido." = "The content of {0} is not valid."
    "El diagnóstico es de solo lectura y no copia saves." = "The diagnostic is read-only and doesn't copy saves."
    "El generador propio de DittoSR (2x)." = "DittoSR's own generator (2x)."
    "El juego está cerrado" = "The game is closed"
    "El juego se está iniciando con el mismo launch.ps1 de siempre." = "The game is starting with the usual launch.ps1."
    "El launcher no cambia estos valores por su cuenta." = "The launcher doesn't change these values on its own."
    "El launcher nuevo es v{0}, pero la actualizacion dice v{1}." = "The new launcher is v{0}, but the update says v{1}."
    "El launcher nuevo no declara su version." = "The new launcher doesn't declare its version."
    "El launcher nuevo tiene errores de sintaxis; no se instalo." = "The new launcher has syntax errors; it was not installed."
    "El MFG Unlocker configurado no es un archivo .dll valido: {0}" = "The configured MFG Unlocker is not a valid .dll file: {0}"
    "El release {0} no incluye SHA256SUMS.txt." = "Release {0} doesn't include SHA256SUMS.txt."
    "El release {0} no incluye vodka-win64.zip." = "Release {0} doesn't include vodka-win64.zip."
    "El release {0} no tiene URL de descarga para SHA256SUMS.txt." = "Release {0} has no download URL for SHA256SUMS.txt."
    "El release {0} no tiene URL de descarga para vodka-win64.zip." = "Release {0} has no download URL for vodka-win64.zip."
    "El release de GitHub no tiene una version valida (tag '{0}')." = "The GitHub release doesn't have a valid version (tag '{0}')."
    "El SHA-256 de vodka-win64.zip no coincide.`nEsperado: {0}`nObtenido: {1}`nSe descarta la descarga." = "The SHA-256 of vodka-win64.zip doesn't match.`nExpected: {0}`nGot: {1}`nThe download is discarded."
    "El SHA-256 publicado en el release no coincide con SHA256SUMS.txt (asset: {0}, sums: {1}). Se cancela por seguridad." = "The SHA-256 published in the release doesn't match SHA256SUMS.txt (asset: {0}, sums: {1}). Cancelling for safety."
    "El shader heap de NVIDIA está en 512 MB (por defecto), lo que puede causar crashes 0x887A0005.`n`nSe ejecutará una vez larp.exe nv-profile --mb 2048 como administrador (Windows pedirá permiso). Solo cambia el perfil de NVIDIA: no toca partidas, ajustes ni archivos del juego. Si el juego está abierto, ciérralo y vuelve a abrirlo después." = "The NVIDIA shader heap is at 512 MB (default), which can cause 0x887A0005 crashes.`n`nlarp.exe nv-profile --mb 2048 will run once as administrator (Windows will ask for permission). It only changes the NVIDIA profile: it doesn't touch saves, settings or game files. If the game is open, close it and reopen it afterwards."
    "El shader heap está en {0} MB, el valor por defecto, y puede causar crashes 0x887A0005. Se recomienda aplicar 2048 MB una vez con nv-profile --mb 2048." = "The shader heap is at {0} MB, the default value, and can cause 0x887A0005 crashes. Applying 2048 MB once with nv-profile --mb 2048 is recommended."
    "El vestuario nuevo esta en Clothes y en Tactical." = "The new wardrobe is in Clothes and Tactical."
    "El ZIP contiene una ruta fuera del destino: {0}" = "The ZIP contains a path outside the destination: {0}"
    "El ZIP contiene una ruta no permitida: {0}" = "The ZIP contains a disallowed path: {0}"
    "El ZIP oficial no contiene '{0}' en la raiz. Se cancela la operacion." = "The official ZIP does not contain '{0}' at the root. The operation is cancelled."
    "Elementos respaldados: {0}" = "Backed up items: {0}"
    "Elige la carpeta de GTA 6 (debe contener game_scarlett_master.exe)." = "Choose the GTA 6 folder (it must contain game_scarlett_master.exe)."
    "Elige la carpeta de GTA 6 Xbox (debe contener game_scarlett_master.exe)." = "Choose the GTA 6 Xbox folder (it must contain game_scarlett_master.exe)."
    "Elige la carpeta de VODKA (debe contener vodka.exe y shader-replace)." = "Choose the VODKA folder (it must contain vodka.exe and shader-replace)."
    "Elige la carpeta donde instalar VODKA (puedes crear una nueva, por ejemplo C:\Games\VODKA)." = "Choose the folder to install VODKA in (you can create a new one, for example C:\Games\VODKA)."
    "Elige una carpeta propia para VODKA, no la raiz de una unidad (por ejemplo C:\Games\VODKA)." = "Choose a dedicated folder for VODKA, not a drive root (for example C:\Games\VODKA)."
    "Elegí la instalación anterior o directamente su carpeta de saves." = "Choose the old installation or its saves folder directly."
    "En ejecucion" = "Running"
    "En ejecucion · " = "Running · "
    "EN PARTIDA" = "IN GAME"
    "EN PARTIDA - {0}{1}" = "IN GAME - {0}{1}"
    "En partida con VODKA.`nTiempo: {0}`n`nSi no ves la ventana, pulsa Traer al frente." = "In game with VODKA.`nTime: {0}`n`nIf you don't see the window, press Bring to front."
    "En una GPU NVIDIA se recomienda DLSS Quality para el perfil Series S. Puedes cambiarlo en Ajustes > ajustes gráficos; se guarda con backup de settings.ini." = "On an NVIDIA GPU, DLSS Quality is recommended for the Series S profile. You can change it in Settings > graphics settings; it is saved with a settings.ini backup."
    "En una GPU NVIDIA se recomienda DLSS Quality para el perfil Series S. Se abrirá el panel de ajustes gráficos; solo cambia settings.ini cuando pulses Guardar y el juego esté cerrado." = "On an NVIDIA GPU, DLSS Quality is recommended for the Series S profile. The graphics settings panel will open; settings.ini only changes when you press Save and the game is closed."
    "En VODKA hay una carpeta donde debería ir un archivo de mod:`n{0}`n`nNo se copió nada." = "In VODKA there is a folder where a mod file should go:`n{0}`n`nNothing was copied."
    "English" = "English"
    "Entendido" = "Got it"
    "Error al actualizar: {0}" = "Update error: {0}"
    "Error al copiar los archivos de VODKA: {0}{1}" = "Error copying VODKA files: {0}{1}"
    "Error al copiar mods a VODKA." = "Error copying mods to VODKA."
    "ERROR: no se encontro LarpCity. Ejecuta INSTALAR.cmd o coloca el launcher junto a la carpeta Larp." = "ERROR: LarpCity was not found. Run INSTALAR.cmd or place the launcher next to the Larp folder."
    "Esa carpeta contiene otra instalacion de VODKA ({0}).`n`nElige una carpeta propia para esta instalacion, por ejemplo C:\Games\VODKA, o usa 'Cambiar carpeta VODKA' para seleccionar la existente." = "That folder contains another VODKA installation ({0}).`n`nChoose a dedicated folder for this installation, for example C:\Games\VODKA, or use 'Change VODKA folder' to select the existing one."
    "Esa carpeta es la carpeta de GTA 6 o la contiene (`n{0}`n).`n`nElige una carpeta propia para VODKA, por ejemplo C:\Games\VODKA." = "That folder is the GTA 6 folder or contains it (`n{0}`n).`n`nChoose a dedicated folder for VODKA, for example C:\Games\VODKA."
    "Esa carpeta no contiene game_scarlett_master.exe.`n`nElige la carpeta del juego GTA 6 Xbox." = "That folder does not contain game_scarlett_master.exe.`n`nChoose the GTA 6 Xbox game folder."
    "Esa carpeta no parece una instalacion de VODKA.`n`nDebe contener vodka.exe y la carpeta shader-replace.`n`nPara instalar VODKA desde cero usa 'Instalar VODKA (ultima version)'." = "That folder doesn't look like a VODKA installation.`n`nIt must contain vodka.exe and the shader-replace folder.`n`nTo install VODKA from scratch use 'Install VODKA (latest)'."
    "Esa carpeta ya tiene una instalacion de VODKA valida:`n`n{0}`n`nSe usara como destino y se actualizara / reparara con la ultima version oficial (con backup). Continuar?" = "That folder already has a valid VODKA installation:`n`n{0}`n`nIt will be used as the target and updated / repaired with the latest official version (with backup). Continue?"
    "Esa es la carpeta de GTA 6 (contiene game_scarlett_master.exe).`n`nElige una carpeta propia para VODKA, por ejemplo C:\Games\VODKA." = "That's the GTA 6 folder (it contains game_scarlett_master.exe).`n`nChoose a dedicated folder for VODKA, for example C:\Games\VODKA."
    "Escalado" = "Upscaling"
    "Escalado actual no es DLSS Quality: recomendar DLSS Quality." = "Current upscaler is not DLSS Quality: recommend DLSS Quality."
    "Escalado y generación de fotogramas · se guarda en settings.ini" = "Upscaling and frame generation · saved to settings.ini"
    "Escalado: {0} {1}" = "Upscaling: {0} {1}"
    "Escalador" = "Upscaler"
    "Escalador: {0}" = "Upscaler: {0}"
    "Ese escalador no esta disponible en esta instalacion.`n`nRevisa la columna DETECCION antes de guardar." = "That upscaler isn't available in this installation.`n`nCheck the DETECTION column before saving."
    "Español" = "Español"
    "Espera a que termine la operación de VODKA antes de copiar mods." = "Wait for the VODKA operation to finish before copying mods."
    "Espera a que termine la operacion de VODKA." = "Wait for the VODKA operation to finish."
    "Espera unos segundos" = "Wait a few seconds"
    "ESTADO" = "STATUS"
    "Estado de la partida y verificación previa" = "Save status and pre-flight check"
    "Esto es lo nuevo del launcher. Tus partidas, ajustes y mods no se tocan." = "This is what's new in the launcher. Your saves, settings and mods are not touched."
    "Existe un archivo llamado 'mods' en la carpeta VODKA:`n{0}`n`nRenombralo o eliminalo para poder crear la carpeta de mods." = "A file named 'mods' exists in the VODKA folder:`n{0}`n`nRename or delete it so the mods folder can be created."
    "Extrayendo el paquete oficial en una carpeta temporal..." = "Extracting the official package to a temporary folder..."
    "F6  ·  actuar sobre la opción marcada" = "F6  ·  act on the selected option"
    "F6 ejecuta la opcion marcada en el menu." = "F6 runs the highlighted option in the menu."
    "F8  ·  abrir menú" = "F8  ·  open menu"
    "F8 abre el menu de WorldSmith dentro del juego." = "F8 opens the WorldSmith menu in game."
    "F8 menú · F6 actuar" = "F8 menu · F6 act"
    "Falta el contenido de {0}." = "Missing the content of {0}."
    "Falta el perfil NVIDIA (shader heap)" = "NVIDIA profile missing (shader heap)"
    "Falta elegir la carpeta de GTA 6 Xbox" = "The GTA 6 Xbox folder hasn't been chosen"
    "Falta la carpeta de GTA 6.`n`nConfigurala en Jugar (LarpCity)." = "The GTA 6 folder is missing.`n`nSet it on Play (LarpCity)."
    "Falta launcher-config.json en {0}.`n`nUsa 'Instalar / actualizar VODKA' para repararlo o abre VODKA Launcher una vez." = "launcher-config.json is missing in {0}.`n`nUse 'Install / update VODKA' to repair it, or open VODKA Launcher once."
    "Falta launcher-config.json.`n`nUsa Actualizar / reparar VODKA." = "launcher-config.json is missing.`n`nUse Update / repair VODKA."
    "Faltan archivos del juego (larp.exe / launch.ps1)" = "Game files are missing (larp.exe / launch.ps1)"
    "faltan: {0}" = "missing: {0}"
    "Fecha local: {0}" = "Local date: {0}"
    "Fecha: " = "Date: "
    "Fecha: {0}" = "Date: {0}"
    "Filtrar lineas..." = "Filter lines..."
    "Frame Generation: {0}" = "Frame Generation: {0}"
    "Frame Generation: {0} ({1})" = "Frame Generation: {0} ({1})"
    "Frames extra" = "Extra frames"
    "FSR FG" = "FSR FG"
    "FSR y DittoSR generan 2x. MVFG llega a 6x en cualquier GPU." = "FSR and DittoSR generate 2x. MVFG reaches 6x on any GPU."
    "Generación de fotogramas" = "Frame generation"
    "Generador automático: {0} · {1}`n{2}" = "Automatic generator: {0} · {1}`n{2}"
    "Generador propio de la capa: 2x a 6x en cualquier GPU." = "The layer's own generator: 2x to 6x on any GPU."
    "Generador: {0} ({1})" = "Generator: {0} ({1})"
    "Generador: no se usa (FG Off).`nSe puede activar cuando elijas DLSS, FSR o DittoSR." = "Generator: not used (FG Off).`nIt can be enabled when you choose DLSS, FSR or DittoSR."
    "GitHub devolvio una respuesta que no es JSON valido." = "GitHub returned a response that is not valid JSON."
    "GitHub devolvio una respuesta vacia." = "GitHub returned an empty response."
    "GitHub no devolvio contenido para vodka-win64.zip." = "GitHub returned no content for vodka-win64.zip."
    "GitHub respondio {0}." = "GitHub responded {0}."
    "GitHub respondio {0}: {1}" = "GitHub responded {0}: {1}"
    "GPU no detectada" = "GPU not detected"
    "GPU no disponible" = "GPU unavailable"
    "GPU no NVIDIA: no aplica." = "Non-NVIDIA GPU: not applicable."
    "GPU no NVIDIA: sin aviso NVIDIA." = "Non-NVIDIA GPU: no NVIDIA notice."
    "GPU: {0}" = "GPU: {0}"
    "GPU: no detectada" = "GPU: not detected"
    "GRÁFICOS" = "GRAPHICS"
    "GTA 6 (VODKA): {0}" = "GTA 6 (VODKA): {0}"
    "GTA 6 · VODKA" = "GTA 6 · VODKA"
    "GTA 6 abierto" = "GTA 6 open"
    "GTA 6 con VODKA" = "GTA 6 with VODKA"
    "GTA 6 en partida con VODKA. El launcher no modifica la partida, los ajustes ni la configuracion mientras juegas." = "GTA 6 in game with VODKA. The launcher does not modify the save, settings or config while you play."
    "GTA 6 X VODKA" = "GTA 6 X VODKA"
    "Guardado en settings.ini.`n`nBackup: {0}`n`nSe aplica la proxima vez que abras el juego. No se han tocado saves ni cache." = "Saved to settings.ini.`n`nBackup: {0}`n`nIt applies the next time you open the game. Saves and cache were not touched."
    "GUARDADOS" = "SAVES"
    "Guardados, backups e historial de sesiones" = "Saves, backups and session history"
    "Guardar en settings.ini" = "Save to settings.ini"
    "HARDWARE" = "HARDWARE"
    "Hardware no detectado" = "Hardware not detected"
    "Hardware, versiones y diagnóstico" = "Hardware, versions and diagnostics"
    "Hay procesos abiertos que usan VODKA:`n  " = "There are open processes using VODKA:`n  "
    "Hay una operacion de VODKA en curso (actualizacion o instalacion). Espera a que termine antes de jugar." = "A VODKA operation is in progress (update or install). Wait for it to finish before playing."
    "Hay una versión nueva del launcher. Se actualiza solo el launcher, con backup y sin tocar partidas." = "There's a new launcher version. Only the launcher is updated, with backup and without touching saves."
    "Hay una version nueva: v{0} (instalada: v{1}). Usa Actualizar / reparar VODKA." = "There is a new version: v{0} (installed: {1}). Use Update / repair VODKA."
    "heap {0}" = "heap {0}"
    "heap no comprobado" = "heap not checked"
    "HISTORIAL" = "HISTORY"
    "hoy " = "today "
    "IDIOMA / LANGUAGE" = "IDIOMA / LANGUAGE"
    "IMAGEN" = "IMAGE"
    "Imagen, rendimiento y archivos del launcher" = "Image, performance and launcher files"
    "Imagen: {0} · {1} · FG {2}" = "Image: {0} · {1} · FG {2}"
    "IMPORTANTE" = "IMPORTANT"
    "INICIANDO" = "STARTING"
    "Iniciando GTA 6 con VODKA. El primer arranque tras actualizar puede preparar shaders; espera a que abra la ventana." = "Starting GTA 6 with VODKA. The first launch after an update may prepare shaders; wait for the window to open."
    "Iniciando GTA 6 con VODKA..." = "Starting GTA 6 with VODKA..."
    "INICIANDO..." = "STARTING..."
    "Instalada" = "Installed"
    "Instalado (version desconocida)" = "Installed (version unknown)"
    "Instalar ahora" = "Install now"
    "Instalar VODKA (ultima version oficial de GitHub) en:`n`n{0}`n`nCarpeta de GTA 6:`n{1}{2}`n`nSe descargan vodka-win64.zip y SHA256SUMS.txt, se verifica SHA-256 y se crea la configuracion portable (launcher-config.json, vodka-portable.txt, data y cache). Si faltan runtimes (D3D12, FSR, SDL3) se descargan con el script oficial de VODKA.`n`nContinuar?" = "Install VODKA (latest official GitHub version) in:`n`n{0}`n`nGTA 6 folder:`n{1}{2}`n`nvodka-win64.zip and SHA256SUMS.txt are downloaded, SHA-256 is verified and the portable configuration is created (launcher-config.json, vodka-portable.txt, data and cache). If runtimes are missing (D3D12, FSR, SDL3) they are downloaded with the official VODKA script.`n`nContinue?"
    "Instalar VODKA (ultima version)" = "Install VODKA (latest)"
    "Ir al final" = "Go to end"
    "Juego" = "Game"
    "Juego abierto" = "Game open"
    "Juego cerrado" = "Game closed"
    "Juego cerrado · " = "Game closed · "
    "Juego cerrado · listo para lanzar" = "Game closed · ready to launch"
    "Juego en marcha · cierra para editar o hacer backup" = "Game running · close it to edit or make a backup"
    "Juego en marcha: puedes cerrar esta ventana, la partida sigue. Cierra el juego para usar Gráficos o backup." = "Game running: you can close this window, the session continues. Close the game to use Graphics or backup."
    "Juego: {0}" = "Game: {0}"
    "JUGAR" = "PLAY"
    "JUGAR GTA 6 (VODKA)" = "PLAY GTA 6 (VODKA)"
    "Jugar usa la configuracion actual de VODKA (launcher-config.json y el perfil activo): mismos argumentos, entorno y carpeta de trabajo que VODKA Launcher. El launcher no cambia opciones, no toca saves ni datos del juego." = "Play uses the current VODKA configuration (launcher-config.json and the active profile): same arguments, environment and working folder as VODKA Launcher. The launcher doesn't change options or touch saves or game data."
    "La actualizacion no incluye el launcher." = "The update doesn't include the launcher."
    "La carpeta de mods de LarpCity y la de VODKA son la misma. No se copió nada." = "LarpCity's mods folder and VODKA's are the same. Nothing was copied."
    "La carpeta mods ya existe: se copia ahí sin borrar otros archivos." = "The mods folder already exists: files are copied there without deleting other files."
    "La carpeta no esta vacia: no se borran archivos ajenos. Si existiera algun archivo con el mismo nombre que el del paquete o la configuracion, se guarda antes en backups\vodka-install-<fecha>." = "The folder is not empty: files that aren't ours are not deleted. If a file with the same name as the package or configuration already exists, it is saved first in backups\vodka-install-<date>."
    "La carpeta VODKA ya no es una instalacion valida: {0}" = "The VODKA folder is no longer a valid installation: {0}"
    "La copia termino pero no se encontro vodka.exe y shader-replace en {0}." = "The copy finished but vodka.exe and shader-replace weren't found in {0}."
    "La generacion de fotogramas necesita DLSS, FSR o DittoSR. Elige un escalador o desactiva FG." = "Frame generation needs DLSS, FSR or DittoSR. Choose an upscaler or turn FG off."
    "La generación necesita DLSS, FSR o DittoSR." = "Frame generation needs DLSS, FSR or DittoSR."
    "La partida se guarda automáticamente." = "The save is stored automatically."
    "La última salida fue código {0}" = "The last exit was code {0}"
    "La última sesión cerró bien" = "The last session closed cleanly"
    "La verificacion fallo y se restauro el settings.ini anterior." = "Verification failed and the previous settings.ini was restored."
    "La version del archivo de actualizacion no es valida." = "The update file version is not valid."
    "La version del launcher nuevo no es valida." = "The new launcher version is not valid."
    "La version instalada (v{0}) es mas nueva que la publicada (v{1})." = "The installed version (v{0}) is newer than the published one (v{1})."
    "Lanzador" = "Launcher"
    "Lanzar GTA 6 con VODKA, version instalada, actualizacion e instalacion" = "Launch GTA 6 with VODKA, installed version, update and installation"
    "larp.exe terminó con código {0}" = "larp.exe exited with code {0}"
    "LARPCITY" = "LARPCITY"
    "LarpCity - cambio desde el launcher" = "LarpCity - change from the launcher"
    "LarpCity - VODKA" = "LarpCity - VODKA"
    "LarpCity {0} - Diagnostico de Registros" = "LarpCity {0} - Logs diagnostic"
    "LarpCity · Actualizacion" = "LarpCity · Update"
    "LarpCity · Build NVIDIA" = "LarpCity · NVIDIA Build"
    "LarpCity · Gráficos" = "LarpCity · Graphics"
    "LarpCity · NVIDIA" = "LarpCity · NVIDIA"
    "LAUNCHER" = "LAUNCHER"
    "LAUNCHER GTA 6 + LARPCITY" = "GTA 6 + LARPCITY LAUNCHER"
    "LAUNCHER OFICIAL" = "OFFICIAL LAUNCHER"
    "launcher v{0} · {1}" = "launcher v{0} · {1}"
    "launcher v{0} · arrancando" = "launcher v{0} · starting"
    "launcher v{0} · sesión activa" = "launcher v{0} · session active"
    "Launcher: v{0} AMD/NVIDIA" = "Launcher: v{0} AMD/NVIDIA"
    "Leyendo SHA256SUMS.txt del release oficial..." = "Reading SHA256SUMS.txt from the official release..."
    "Límite" = "Limit"
    "Límite de fotogramas" = "Frame limit"
    "Limite: {0}" = "Limit: {0}"
    "listo" = "ready"
    "LISTO PARA JUGAR" = "READY TO PLAY"
    "Listo para lanzar.`n`nUsa la configuracion actual de VODKA." = "Ready to launch.`n`nUses the current VODKA configuration."
    "Listo. Al jugar se ejecuta vodka.exe run con la configuracion actual de VODKA (launcher-config.json y el perfil activo), sin cambiar opciones." = "Ready. Playing runs vodka.exe run with the current VODKA configuration (launcher-config.json and the active profile), without changing options."
    "Listo. Se guarda solo lo elegido, con backup previo de settings.ini." = "Ready. Only what you chose is saved, with a previous settings.ini backup."
    "Lo nuevo del launcher. Tus partidas, ajustes y mods no se tocan." = "What's new in the launcher. Your saves, settings and mods are not touched."
    "Los cambios gráficos se aplican al volver a abrir el juego. settings.ini se copia antes de guardar." = "Graphics changes apply when you reopen the game. settings.ini is copied before saving."
    "Margen de pipelines" = "Pipeline margin"
    "Más tarde" = "Later"
    "Mejoras y correcciones del launcher." = "Launcher improvements and fixes."
    "Mejoras y correcciones del launcher. Tus partidas, ajustes y mods no se tocan." = "Launcher improvements and fixes. Your saves, settings and mods are not touched."
    "Mods" = "Mods"
    "Mods copiados a VODKA ({0} archivos)." = "Mods copied to VODKA ({0} files)."
    "Mods copiados a VODKA." = "Mods copied to VODKA."
    "Ninguna linea coincide con la busqueda." = "No lines match the search."
    "Ninguna línea coincide con la búsqueda." = "No lines match the search."
    "Ninguno" = "None"
    "No detectada" = "Not detected"
    "no detectado" = "not detected"
    "no disponible" = "unavailable"
    "No existe settings.ini. Abre el juego una vez para crear el perfil." = "settings.ini does not exist. Open the game once to create the profile."
    "No existe:`n{0}" = "Does not exist:`n{0}"
    "No hay archivos de mods para copiar en:`n{0}`n`nSe omiten *.log, *.bak-* y *.disabled." = "There are no mod files to copy in:`n{0}`n`n*.log, *.bak-* and *.disabled are skipped."
    "No hay carpeta VODKA configurada." = "No VODKA folder is configured."
    "No hay generador disponible para esa combinacion.`n`n{0}" = "No generator is available for that combination.`n`n{0}"
    "No hay lineas para este filtro." = "No lines for this filter."
    "No hay líneas para este filtro." = "No lines for this filter."
    "No hay lineas visibles para copiar" = "No visible lines to copy"
    "No hay un enlace de actualizaciones configurado.`n`nCrea update-source.txt junto al launcher con el enlace, o define LARPCITY_UPDATE_URL." = "No update link is configured.`n`nCreate update-source.txt next to the launcher with the link, or define LARPCITY_UPDATE_URL."
    "No hay una instalacion de VODKA valida." = "There is no valid VODKA installation."
    "No hay una instalación de VODKA válida.`n`nElegí 'Cambiar carpeta VODKA' o instalá VODKA primero." = "There is no valid VODKA installation.`n`nChoose 'Change VODKA folder' or install VODKA first."
    "No hay una instalacion de VODKA valida.{0}`n`nUsa 'Cambiar carpeta VODKA' para elegirla o 'Instalar / actualizar VODKA' para descargar la ultima version oficial de GitHub." = "There is no valid VODKA installation.{0}`n`nUse 'Change VODKA folder' to pick it, or 'Install / update VODKA' to download the latest official release from GitHub."
    "no identificado" = "unidentified"
    "no instalado" = "not installed"
    "No instales VODKA dentro de otra instalacion de VODKA:`n{0}`n`nElige una carpeta propia, por ejemplo C:\Games\VODKA." = "Don't install VODKA inside another VODKA installation:`n{0}`n`nChoose a dedicated folder, for example C:\Games\VODKA."
    "No se encontro game_scarlett_master.exe en:`n{0}`n`nVODKA necesita la carpeta que contiene el ejecutable del juego. Configura la carpeta en Jugar (LarpCity) o en VODKA Launcher y vuelve a intentar." = "game_scarlett_master.exe was not found in:`n{0}`n`nVODKA needs the folder that contains the game executable. Set the folder on Play (LarpCity) or in VODKA Launcher and try again."
    "No se encontro game_scarlett_master.exe.`n`nElige la carpeta de GTA 6 en la pagina Jugar (LarpCity) o abre VODKA Launcher y configura la carpeta del juego." = "game_scarlett_master.exe was not found.`n`nChoose the GTA 6 folder on the Play (LarpCity) page or open VODKA Launcher and set the game folder."
    "No se encontró la carpeta de mods de LarpCity:`n{0}`n`nNo hay nada para copiar." = "LarpCity's mods folder was not found:`n{0}`n`nThere is nothing to copy."
    "No se encontro LarpCity. Coloca el launcher en la carpeta del juego (junto a Larp) o ejecuta INSTALAR.cmd y selecciona esa carpeta." = "LarpCity was not found. Put the launcher in the game folder (next to Larp) or run INSTALAR.cmd and select that folder."
    "No se encontro launcher-config.json en la carpeta VODKA." = "launcher-config.json was not found in the VODKA folder."
    "No se encontro settings.ini. Abre el juego una vez para que LarpCity cree el perfil." = "settings.ini was not found. Open the game once so LarpCity creates the profile."
    "No se encontraron partidas en la carpeta elegida.`n`nElegí una instalación de LarpCity/VODKA que tenga data\<ID>\saves, o seleccioná directamente la carpeta saves." = "No saves were found in the selected folder.`n`nChoose a LarpCity/VODKA installation containing data\<ID>\saves, or select the saves folder directly."
    "El origen y el destino son la misma carpeta. No se copió nada." = "The source and destination are the same folder. Nothing was copied."
    "No se encontro vodka-launcher.exe en {0}." = "vodka-launcher.exe was not found in {0}."
    "No se generan fotogramas extra." = "No extra frames are generated."
    "No se pudieron copiar todos los mods a VODKA:`n{0}`n`nArchivos copiados: {1} de {2}." = "Couldn't copy all mods to VODKA:`n{0}`n`nFiles copied: {1} of {2}."
    "No se pudo abrir el panel Graficos:`n`n{0}" = "Could not open the Graphics panel:`n`n{0}"
    "No se pudo abrir launcher-config.json:`n{0}" = "Could not open launcher-config.json:`n{0}"
    "No se pudo abrir Registros:`n`n{0}" = "Could not open Logs:`n`n{0}"
    "No se pudo abrir VODKA Launcher:`n{0}" = "Could not open VODKA Launcher:`n{0}"
    "No se pudo aplicar" = "Could not apply"
    "No se pudo cerrar el juego" = "Could not close the game"
    "No se pudo completar la operacion de VODKA:`n{0}" = "Couldn't complete the VODKA operation:`n{0}"
    "No se pudo comprobar la actualizacion.`n`n{0}" = "Could not check for updates.`n`n{0}"
    "No se pudo comprobar la version de VODKA:`n{0}" = "Couldn't check the VODKA version:`n{0}"
    "No se pudo copiar el diagnostico" = "Could not copy the diagnostic"
    "No se pudo copiar los mods a VODKA:`n{0}" = "Could not copy the mods to VODKA:`n{0}"
    "No se pudo crear el backup de los mods actuales de VODKA:`n{0}`n`nNo se copió nada." = "Couldn't create the backup of the current VODKA mods:`n{0}`n`nNothing was copied."
    "No se pudo crear el backup:`n{0}" = "Could not create the backup:`n{0}"
    "No se pudo importar las partidas:`n{0}" = "Could not import the saves:`n{0}"
    "No se pudo crear el diagnóstico:`n{0}" = "Could not create the diagnostic:`n{0}"
    "No se pudo descargar vodka-win64.zip: GitHub respondio {0} {1}." = "Couldn't download vodka-win64.zip: GitHub responded {0} {1}."
    "No se pudo ejecutar nv-profile --mb 2048:`n{0}`n`nPuedes ejecutarlo a mano en Larp\bin como administrador." = "Couldn't run nv-profile --mb 2048:`n{0}`n`nYou can run it manually in Larp\bin as administrator."
    "No se pudo escribir launcher-config.json." = "Couldn't write launcher-config.json."
    "No se pudo guardar el idioma en:`n{0}" = "Could not save the language to:`n{0}"
    "No se pudo guardar game-dir.txt:`n{0}" = "Could not save game-dir.txt:`n{0}"
    "No se pudo guardar settings.ini:`n`n{0}" = "Could not save settings.ini:`n`n{0}"
    "No se pudo iniciar el juego:`n{0}" = "Could not start the game:`n{0}"
    "No se pudo iniciar GTA 6 con VODKA.`n`nRevisa el log o vuelve a intentar." = "Could not start GTA 6 with VODKA.`n`nCheck the log or try again."
    "No se pudo iniciar GTA 6 con VODKA:`n{0}" = "Could not start GTA 6 with VODKA:`n{0}"
    "No se pudo iniciar la busqueda de actualizacion.`n`n{0}" = "Could not start the update check.`n`n{0}"
    "No se pudo iniciar la comprobacion de VODKA:`n{0}" = "Couldn't start the VODKA check:`n{0}"
    "No se pudo iniciar la operacion de VODKA:`n{0}" = "Couldn't start the VODKA operation:`n{0}"
    "No se pudo iniciar VODKA:`n{0}" = "Could not start VODKA:`n{0}"
    "No se pudo leer la carpeta de mods de LarpCity:`n{0}" = "Could not read LarpCity's mods folder:`n{0}"
    "No se pudo preparar el lanzamiento de VODKA:`n{0}" = "Could not prepare the VODKA launch:`n{0}"
    "No se pudo reiniciar el launcher.`n`n{0}" = "Could not restart the launcher.`n`n{0}"
    "No se tocan saves, caché ni opciones de rendimiento." = "Saves, cache and performance options are not touched."
    "No toca saves ni archivos de registro." = "Doesn't touch saves or log files."
    "No toca saves ni caché." = "Doesn't touch saves or cache."
    "No toca saves ni caché. Gráficos escribe settings.ini y BROWSE game-dir.txt, siempre con backup." = "Doesn't touch saves or cache. Graphics writes settings.ini and BROWSE writes game-dir.txt (with backup)."
    "No toca saves ni caché. Gráficos y BROWSE escriben con backup." = "Doesn't touch saves or cache. Graphics and BROWSE write with backup."
    "No toca saves, caché ni opciones de rendimiento. Los cambios se aplican al abrir el juego." = "Doesn't touch saves, cache or performance options. Changes apply when the game opens."
    "Nombre de archivo no permitido: {0}" = "File name not allowed: {0}"
    "NOTAS" = "NOTES"
    "NOVEDADES · VODKA/LARP LAUNCHER" = "WHAT'S NEW · VODKA/LARP LAUNCHER"
    "Novedades de v{0}" = "What's new in v{0}"
    "Nunca borra ni reemplaza la partida original." = "Never deletes or replaces the original save."
    "NVIDIA DLSS frame generation." = "NVIDIA DLSS frame generation."
    "nv-profile --mb 2048" = "nv-profile --mb 2048"
    "Off (escalado del juego)" = "Off (game upscaling)"
    "OPCIONAL" = "OPTIONAL"
    "Operacion completada con avisos. Revisa el mensaje." = "Operation completed with warnings. Check the message."
    "Operacion completada." = "Operation completed."
    "Operacion en curso.`n`nJugar se habilita al terminar." = "Operation in progress.`n`nPlay is enabled when it finishes."
    "Partidas importadas: {0} archivos.`n`nOrigen: {1}`nDestino: {2}{3}" = "Imported saves: {0} files.`n`nSource: {1}`nDestination: {2}{3}"
    "`nBackup de los saves anteriores: {0}" = "`nBackup of the previous saves: {0}"
    "`nNo había saves anteriores para respaldar." = "`nThere were no previous saves to back up."
    "Origen: " = "Source: "
    "Origen: {0}" = "Source: {0}"
    "PARTIDA" = "SAVE"
    "Partida: autoguardado {0}" = "Save: autosave {0}"
    "Partida: sin autoguardados todavía" = "Save: no autosaves yet"
    "Partidas" = "Saves"
    "Perfil" = "Profile"
    "Perfil activo" = "Active profile"
    "Perfil AMD recomendado: 1080p, FSR Quality y generación de fotogramas desactivada." = "Recommended AMD profile: 1080p, FSR Quality and frame generation off."
    "Perfil AMD: 1080p, FSR Quality, FG Off, 60 fps y stream_budget default." = "AMD profile: 1080p, FSR Quality, FG Off, 60 fps and default stream_budget."
    "Perfil de juego" = "Game profile"
    "Perfil NVIDIA aplicado" = "NVIDIA profile applied"
    "Perfil NVIDIA recomendado: 1080p, DLSS Quality (o FSR) y FG DLSS/FSR según la GPU." = "Recommended NVIDIA profile: 1080p, DLSS Quality (or FSR) and DLSS/FSR FG depending on the GPU."
    "Perfil NVIDIA: 1080p, DLSS o FSR Quality, FG según la RTX, 60 fps y stream_budget default." = "NVIDIA profile: 1080p, DLSS or FSR Quality, FG depending on the RTX, 60 fps and default stream_budget."
    "Perfil Performance, sin maximizar mejoras." = "Performance profile, without maxing out improvements."
    "Perfil por defecto" = "Default profile"
    "Perfil recomendado: 1080p con escalado Quality; FG según la GPU." = "Recommended profile: 1080p with Quality upscaling; FG depending on the GPU."
    "Perfil recomendado: 1080p, escalado Quality, 60 fps y stream_budget default." = "Recommended profile: 1080p, Quality upscaling, 60 fps and default stream_budget."
    "Perfil recomendado: AMD usa 1080p + FSR Quality + FG Off; NVIDIA usa DLSS o FSR Quality." = "Recommended profile: AMD uses 1080p + FSR Quality + FG Off; NVIDIA uses DLSS or FSR Quality."
    "Perfil Series S: 1080p, escalado Quality, 60 fps y stream_budget default." = "Series S profile: 1080p, Quality upscaling, 60 fps and default stream_budget."
    "Perfil: {0}" = "Profile: {0}"
    "Perfil: no detectado" = "Profile: not detected"
    "Performance · 382 m" = "Performance · 382 m"
    "Pipelines: margen de 8 ms (se aplica al arrancar)" = "Pipelines: 8 ms margin (applies on launch)"
    "Pipelines: margen de 8 ms activo" = "Pipelines: 8 ms margin active"
    "Pipelines: sin margen de 8 ms (opcional)" = "Pipelines: no 8 ms margin (optional)"
    "play.log + crashes.log" = "play.log + crashes.log"
    "play.log · crashes.log" = "play.log · crashes.log"
    "POR EMILIO C." = "BY EMILIO C."
    "Problemas" = "Problems"
    "Procesos" = "Processes"
    "RAM" = "RAM"
    "RAM: {0:N1} GB total, {1:N1} GB libres" = "RAM: {0:N1} GB total, {1:N1} GB free"
    "Registros" = "Logs"
    "Registros, crashes y diagnóstico del launcher y del juego." = "Logs, crashes and diagnostics for the launcher and the game."
    "Reiniciar ahora" = "Restart now"
    "RENDIMIENTO" = "PERFORMANCE"
    "Rendimiento: {0} · stream_budget {1}" = "Performance: {0} · stream_budget {1}"
    "Resolución" = "Resolution"
    "Resolucion: {0}" = "Resolution: {0}"
    "Respaldando los mods actuales de VODKA..." = "Backing up the current VODKA mods..."
    "Revisar" = "Check"
    "Runtimes: {0}" = "Runtimes: {0}"
    "RTX 40/50" = "RTX 40/50"
    "RTX 40+" = "RTX 40+"
    "Se agoto el tiempo de espera de la conexion con GitHub." = "The connection to GitHub timed out."
    "Se canceló el permiso de administrador. El perfil NVIDIA no se modificó; puedes intentarlo de nuevo cuando quieras." = "The administrator permission was cancelled. The NVIDIA profile was not modified; you can try again whenever you want."
    "Se creó la carpeta mods en VODKA." = "The mods folder was created in VODKA."
    "Se ejecutó nv-profile --mb 2048. El cambio se aplica la próxima vez que inicies el juego. Cierra el juego y vuelve a abrirlo." = "nv-profile --mb 2048 was run. The change applies the next time you start the game. Close the game and reopen it."
    "Se guardara en settings.ini:`n`n{0}`n`nAntes se hara un backup del archivo. Continuar?" = "It will be saved to settings.ini:`n`n{0}`n`nA backup of the file will be made first. Continue?"
    "Selecciona la carpeta principal de LarpCity (debe contener la carpeta Larp)." = "Select the main LarpCity folder (it must contain the Larp folder)."
    "Series S" = "Series S"
    "Series S  ·  1080p  ·  FSR Quality  ·  60 fps" = "Series S  ·  1080p  ·  FSR Quality  ·  60 fps"
    "Series S · {0} · {1} · {2}" = "Series S · {0} · {1} · {2}"
    "SERIES S · 1080p · 60 FPS" = "SERIES S · 1080p · 60 FPS"
    "Sesión" = "Session"
    "Sesión activa" = "Session active"
    "SESION ACTUAL" = "CURRENT SESSION"
    "SESIÓN ACTUAL" = "CURRENT SESSION"
    "Sesión en curso" = "Session in progress"
    "Sesion: {0}" = "Session: {0}"
    "SHA256SUMS.txt no contiene una linea valida para vodka-win64.zip." = "SHA256SUMS.txt doesn't contain a valid line for vodka-win64.zip."
    "Shader heap en {0} MB. Cierra el juego y vuelve a abrirlo para que lo use. El aviso desaparece cuando el perfil y DLSS Quality estén activos." = "Shader heap set to {0} MB. Close the game and reopen it so it picks it up. The notice disappears when the profile and DLSS Quality are active."
    "Shader heap NVIDIA en {0} MB: aplicar nv-profile --mb 2048." = "NVIDIA shader heap at {0} MB: apply nv-profile --mb 2048."
    "Shader heap NVIDIA: {0}" = "NVIDIA shader heap: {0}"
    "Shader heap NVIDIA: no comprobado (build AMD)" = "NVIDIA shader heap: not checked (AMD build)"
    "Shaders" = "Shaders"
    "Sin cambios" = "No changes"
    "Sin carpeta del juego" = "No game folder"
    "Sin carpeta seleccionada" = "No folder selected"
    "Sin carpeta VODKA" = "No VODKA folder"
    "Sin comprobar" = "Not checked"
    "Sin comprobar. Usa Buscar actualizacion, o Actualizar / reparar VODKA (Instalar si todavia no lo tienes)." = "Not checked. Use Check for updates, or Update / repair VODKA (Install if you don't have it yet)."
    "Sin datos" = "No data"
    "sin DLL" = "no DLL"
    "sin driver NVIDIA" = "no NVIDIA driver"
    "Sin escalador" = "No upscaler"
    "sin larp.exe" = "no larp.exe"
    "Sin lineas cargadas." = "No lines loaded."
    "sin respuesta" = "no response"
    "sin sesion activa" = "no active session"
    "Sin settings.ini (valores por defecto)" = "No settings.ini (defaults)"
    "Sin VODKA no se puede lanzar GTA 6 desde este modo. Instalar VODKA descarga el ZIP oficial de GitHub, verifica su SHA-256 y hace backup antes de copiar." = "Without VODKA you can't launch GTA 6 from this mode. Install VODKA downloads the official GitHub ZIP, verifies its SHA-256 and backs up before copying."
    "Sistema" = "System"
    "Sistema operativo" = "Operating system"
    "SO: {0} {1} build {2}" = "OS: {0} {1} build {2}"
    "Solo lectura: no modifica partidas, ajustes ni archivos del juego." = "Read-only: doesn't modify saves, settings or game files."
    "solo NVIDIA" = "NVIDIA only"
    "SOPORTE" = "SUPPORT"
    "stream_budget" = "stream_budget"
    "stream_budget: {0}" = "stream_budget: {0}"
    "También podés abrir esta ventana desde Sistema › Ver novedades." = "You can also open this window from System › View what's new."
    "Tarjeta gráfica" = "Graphics card"
    "Traer partidas" = "Import saves"
    "Teclas" = "Keys"
    "Tiempo " = "Time "
    "Tiempo de juego" = "Play time"
    "Tiempo: {0}" = "Time: {0}"
    "Todavia no hay registros." = "No logs yet."
    "Todavia no hay registros. Abre el juego para empezar a escribir en play.log." = "No logs yet. Open the game to start writing to play.log."
    "Todo" = "All"
    "Todo {0} · Juego {1} · Shaders {2} · Lanzador {3} · Problemas {4}" = "All {0} · Game {1} · Shaders {2} · Launcher {3} · Problems {4}"
    "Trabajando..." = "Working..."
    "TRAER AL FRENTE" = "BRING TO FRONT"
    "Tu GPU es NVIDIA, pero el juego instalado es AMD" = "Your GPU is NVIDIA, but the installed game is AMD"
    "ultima sesion " = "last session "
    "Ultima version" = "Latest version"
    "Ultima version en GitHub: v{0}. No se pudo leer la version instalada de VODKA." = "Latest version on GitHub: v{0}. Could not read the installed VODKA version."
    "Ultima version en GitHub: v{0}. VODKA no esta instalado; usa Instalar VODKA (ultima version)." = "Latest version on GitHub: v{0}. VODKA is not installed; use Install VODKA (latest)."
    "ULTIMAS LINEAS" = "LATEST LINES"
    "Último crash" = "Last crash"
    "Ultra Performance" = "Ultra Performance"
    "Ultra Quality" = "Ultra Quality"
    "Usar esta carpeta de VODKA?`n`n{0}`n`nSolo guarda la ruta en vodka-root.txt junto al launcher; no mueve ni modifica VODKA." = "Use this VODKA folder?`n`n{0}`n`nIt only saves the path in vodka-root.txt next to the launcher; it doesn't move or modify VODKA."
    "v{0} disponible · clic para instalar" = "v{0} available · click to install"
    "v{0} lista" = "v{0} ready"
    "v{0} lista · clic para reiniciar" = "v{0} ready · click to restart"
    "Vehículos" = "Vehicles"
    "Ver novedades" = "View what's new"
    "VERIFICACIÓN PRE-VUELO" = "PRE-FLIGHT CHECK"
    "Verificando SHA-256 del ZIP descargado..." = "Verifying SHA-256 of the downloaded ZIP..."
    "Verificando y descargando runtimes (D3D12, FSR, SDL3) con el script oficial..." = "Verifying and downloading runtimes (D3D12, FSR, SDL3) with the official script..."
    "Version anterior: {0}" = "Previous version: {0}"
    "version desconocida" = "unknown version"
    "Version instalada" = "Installed version"
    "Version nueva: {0}" = "New version: {0}"
    "Vista limpiada; los archivos siguen intactos" = "View cleared; the files are still intact"
    "VODKA actualizado a v{0}." = "VODKA updated to v{0}."
    "VODKA esta al dia: v{0} es la ultima version publicada." = "VODKA is up to date: v{0} is the latest published version."
    "VODKA esta instalado pero sin configuracion. La reparacion crea lo minimo sin tocar data, cache ni runtimes." = "VODKA is installed but has no config. The repair creates the minimum without touching data, cache or runtimes."
    "VODKA esta instalado, pero no se encontro game_scarlett_master.exe en la carpeta configurada." = "VODKA is installed, but game_scarlett_master.exe was not found in the configured folder."
    "VODKA Launcher abierto{0}" = "VODKA Launcher open{0}"
    "VODKA no esta instalado.`n`nUsa Instalar VODKA a la derecha." = "VODKA is not installed.`n`nUse Install VODKA on the right."
    "VODKA no tiene carpeta mods: se crea automáticamente." = "VODKA has no mods folder: it will be created automatically."
    "VODKA termino con codigo {0}. Revisa el log: {1}" = "VODKA exited with code {0}. Check the log: {1}"
    "VODKA v{0} instalado correctamente." = "VODKA v{0} installed successfully."
    "VODKA/LARP" = "VODKA/LARP"
    "VODKA/LARP · Novedades" = "VODKA/LARP · What's New"
    "VODKA/LARP · Registros" = "VODKA/LARP · Logs"
    "VODKA/LARP Launcher" = "VODKA/LARP Launcher"
    "Volver al launcher" = "Back to launcher"
    "VRAM" = "VRAM"
    "VRAM sesión" = "Session VRAM"
    "VRAM: {0:N1} GB" = "VRAM: {0:N1} GB"
    "Windows 10" = "Windows 10"
    "Windows 11" = "Windows 11"
    "WORLDSMITH" = "WORLDSMITH"
    "WORLDSMITH · F8 / F6" = "WORLDSMITH · F8 / F6"
    "WorldSmith no es obligatorio: si falta, el launcher avisa pero puedes jugar igual. Para instalarlo o actualizarlo, usa la carpeta Mods." = "WorldSmith is optional: if missing, the launcher warns you but you can still play. To install or update it, use the Mods folder."
    "WORLDSMITH PRESENTA" = "WORLDSMITH PRESENTS"
    "WorldSmith y complementos instalados" = "WorldSmith and installed add-ons"
    "WorldSmith: {0} · {1} armas · {2} vehículos" = "WorldSmith: {0} · {1} weapons · {2} vehicles"
    "WorldSmith: perf={0}, {1} armas, {2} vehiculos" = "WorldSmith: perf={0}, {1} weapons, {2} vehicles"
    "Ya tienes la ultima version (v{0})." = "You already have the latest version (v{0})."
    "Acceso invalido con VISE en la pila. No demuestra que VISE sea la causa." = "Invalid memory access with VISE on the stack. This does not prove VISE caused it."
    "La GPU dejo de responder. El registro no determina la causa; DRED recoge mas detalles." = "The GPU stopped responding. The log does not establish the cause; DRED collects more details."
    "Acceso a memoria invalida. No hay una reparacion automatica comprobada." = "Invalid memory access. No verified automatic repair is available."
    "Cierre sin causa identificada. No hay una reparacion automatica comprobada." = "Exit with no identified cause. No verified automatic repair is available."
    "La prueba termino sin un crash registrado. Esto no confirma una reparacion." = "The trial ended without a recorded crash. This does not confirm a repair."
    "Diagnostico de VODKA" = "VODKA diagnostics"
    "Diagnostico VODKA" = "VODKA diagnostics"
    "Cancelar prueba pendiente" = "Cancel pending trial"
    "Estado: diagnostico / prueba de aislamiento; reparacion NO confirmada." = "Status: diagnostics / isolation trial; repair NOT confirmed."
    "mods-off: un inicio sin VISE y mods nativos. gpu-diagnostics: un inicio con detalles DRED." = "mods-off: one launch without VISE and native mods. gpu-diagnostics: one launch with DRED details."
    "La recuperacion automatica solo reintenta una vez para cada firma conocida y se detiene si vuelve a fallar." = "Automatic recovery retries only once for each known signature and stops if it fails again."
    "Inicio de diagnostico: {0}. Es una prueba, no una reparacion confirmada." = "Diagnostic launch: {0}. This is a trial, not a confirmed repair."
    "Informe guardado: {0}" = "Report saved: {0}"
    "Proximo inicio: {0}, solo una vez. Puedes cancelarlo en Sistema." = "Next launch: {0}, once only. You can cancel it in System."
    "Prueba pendiente cancelada. El siguiente inicio usara tu configuracion habitual." = "Pending trial cancelled. The next launch will use your usual configuration."
    "Crash detectado. Reintentando una vez en modo seguro: {0}" = "Crash detected. Retrying once in safe mode: {0}"
    "No se pudo iniciar la recuperacion automatica: {0}" = "Automatic recovery could not start: {0}"
    "El intento seguro tambien fallo. No se repetira automaticamente." = "The safe attempt also failed. It will not repeat automatically."
    "Recuperando el inicio...`n`nSe hara un unico reintento seguro." = "Recovering the launch...`n`nOne safe retry will be made."
}
$script:EnVals = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($v in $script:En.Values) { [void]$script:EnVals.Add([string]$v) }
# [/lang-en]

function T {
    param(
        [Parameter(Mandatory = $true, Position = 0)][AllowEmptyString()][string]$Es,
        [Parameter(Position = 1, ValueFromRemainingArguments = $true)][object[]]$Fmt
    )
    $out = $Es
    # Las plantillas con una comilla pueden traer `n, `r o `t literales: se normalizan.
    if ($Es -and $Es.IndexOf([char]96) -ge 0) {
        $Es = $Es.Replace([string][char]96 + 'n', [string][char]10).Replace([string][char]96 + 'r', [string][char]13).Replace([string][char]96 + 't', [string][char]9)
        $out = $Es
    }
    if ($script:UiLang -eq 'en' -and $Es) {
        if ($script:EnVals.Contains($Es)) {
            # ya esta en ingles (evita traducir dos veces el mismo texto)
        } elseif ($script:En.ContainsKey($Es)) {
            $out = [string]$script:En[$Es]
        } elseif ($script:EnAudit) {
            try { [System.IO.File]::AppendAllText($script:EnAudit, $Es + "`n---`n", (New-Object System.Text.UTF8Encoding($false))) } catch {}
        }
    }
    if ($out -and $null -ne $Fmt -and $Fmt.Count -gt 0 -and $out.IndexOf('{') -ge 0) {
        try { $out = [string]::Format([System.Globalization.CultureInfo]::InvariantCulture, $out, $Fmt) } catch {}
    }
    return $out
}

function Save-UiLanguage {
    param([string]$Lang)
    if ($Lang -ne 'es' -and $Lang -ne 'en') { return $false }
    try {
        if (-not $script:LangFile) { return $false }
        [System.IO.File]::WriteAllText($script:LangFile, $Lang + [Environment]::NewLine, (New-Object System.Text.UTF8Encoding($false)))
        return $true
    } catch { return $false }
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms.DataVisualization
try { Add-Type -AssemblyName System.Net.Http -ErrorAction Stop } catch {}
[System.Windows.Forms.Application]::EnableVisualStyles()
[System.Windows.Forms.Application]::SetCompatibleTextRenderingDefault($false)

# Si el acceso directo arranca PowerShell oculto, el primer ShowWindow del proceso
# hereda ese estado. Lo gastamos ocultando la consola para que el formulario salga normal.
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class ConsoleWin {
    [DllImport("kernel32.dll")] public static extern IntPtr GetConsoleWindow();
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
}
'@
$consoleHandle = [ConsoleWin]::GetConsoleWindow()
if ($consoleHandle -ne [IntPtr]::Zero) { [void][ConsoleWin]::ShowWindow($consoleHandle, 0) }

$ErrorActionPreference = 'Stop'

# --- carpeta del juego (portable) -----------------------------------------
# Si el launcher esta dentro de LarpCity, usa esa carpeta. Si esta en una
# carpeta aparte, lee game-root.txt o pregunta una vez y lo guarda.
function Resolve-LarpCityRoot {
    param([string]$ScriptDir)
    $candidates = New-Object System.Collections.ArrayList
    if ($ScriptDir) {
        [void]$candidates.Add($ScriptDir)
        $parent = Split-Path -Parent $ScriptDir
        if ($parent) { [void]$candidates.Add($parent) }
    }
    if ($ScriptDir) {
        $marker = Join-Path $ScriptDir 'game-root.txt'
        if (Test-Path -LiteralPath $marker) {
            try {
                $saved = ([System.IO.File]::ReadAllLines($marker) | Select-Object -First 1).Trim().Trim('"')
                if ($saved) { [void]$candidates.Add($saved) }
            } catch {}
        }
    }
    $searchBases = @('C:\Games')
    if ($ScriptDir) {
        try { $searchBases += (Split-Path -Parent $ScriptDir) } catch {}
    }
    $seenBases = @{}
    foreach ($base in $searchBases) {
        if (-not $base -or $seenBases.ContainsKey(([string]$base).ToLowerInvariant())) { continue }
        $seenBases[([string]$base).ToLowerInvariant()] = $true
        if (-not (Test-Path -LiteralPath $base -PathType Container)) { continue }
        try {
            foreach ($d in @(Get-ChildItem -LiteralPath $base -Directory -Filter 'LarpCity*' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)) {
                [void]$candidates.Add($d.FullName)
            }
        } catch {}
    }
    foreach ($c in $candidates) {
        if ($c -and (Test-Path -LiteralPath (Join-Path $c 'Larp\bin\launch.ps1'))) {
            try { return (Resolve-Path -LiteralPath $c).Path } catch { return $c }
        }
    }
    return $null
}

$ScriptDir = $PSScriptRoot
if (-not $ScriptDir) {
    try { $ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path } catch {}
}
$Root = Resolve-LarpCityRoot -ScriptDir $ScriptDir
$script:HasLarpCity = [bool]$Root
if ($Root) { $Root = (Resolve-Path -LiteralPath $Root).Path }

# El launcher puede vivir solo. Cuando no hay LarpCity, los paths de la
# interfaz apuntan a un subdirectorio que no se crea automáticamente; así las
# funciones de lectura devuelven vacío sin escribir nada en el repositorio ni
# pedir/copiar una instalación de LarpCity. VODKA usa su propio root.
$script:LauncherDataRoot = if ($env:LOCALAPPDATA) {
    Join-Path $env:LOCALAPPDATA 'LarpCityLauncher\data'
} else {
    Join-Path $ScriptDir '.launcher-data'
}
$pathRoot = if ($Root) { $Root } else { Join-Path $script:LauncherDataRoot 'no-larpcity' }
$LarpDir = Join-Path $pathRoot 'Larp'

# Version real del juego, leida de Larp\BUILD.txt (v1.3.1-amd-rc.4, v1.3.1-rc.4...).
$GameVersion = 'v1.3.0'
try {
    $buildTxt = Join-Path $LarpDir 'BUILD.txt'
    if (Test-Path -LiteralPath $buildTxt) {
        $firstLine = Get-Content -LiteralPath $buildTxt -TotalCount 1 -ErrorAction SilentlyContinue
        if ($firstLine -and $firstLine -match 'LarpCity\s+(v[0-9][^\s]*)') { $GameVersion = $Matches[1] }
    }
} catch {}

# --- actualizaciones del launcher -----------------------------------------
# El enlace se lee de update-source.txt (una URL por linea, # para comentarios)
# o de la variable LARPCITY_UPDATE_URL, que sirve para probar sin tocar el archivo.
function Get-LauncherUpdateUrl {
    $envUrl = [Environment]::GetEnvironmentVariable('LARPCITY_UPDATE_URL')
    if ($envUrl) { return $envUrl.Trim() }
    $marker = Join-Path $ScriptDir 'update-source.txt'
    if (Test-Path -LiteralPath $marker) {
        try {
            foreach ($line in [System.IO.File]::ReadAllLines($marker)) {
                $t = $line.Trim()
                if ($t -and -not $t.StartsWith('#')) { return $t }
            }
        } catch {}
    }
    return ''
}

# OneDrive y Google Drive dan enlaces de "compartir", no de descarga directa.
# Los convertimos al formato que devuelve el contenido real.
function ConvertTo-DirectUpdateUrl {
    param([string]$Url)
    $u = ([string]$Url).Trim()
    if (-not $u) { return $u }
    try { $uri = [Uri]$u } catch { return $u }
    $hostName = $uri.Host.ToLowerInvariant()
    if ($hostName -eq '1drv.ms' -or $hostName -like '*onedrive.live.com' -or $hostName -like '*sharepoint.com') {
        if ($u -notmatch '(?i)([?&])download=1') {
            if ($u.Contains('?')) { $u += '&download=1' } else { $u += '?download=1' }
        }
    } elseif ($hostName -eq 'drive.google.com') {
        $id = $null
        $m = [regex]::Match($u, '/file/d/([^/]+)')
        if ($m.Success) { $id = $m.Groups[1].Value }
        if (-not $id) {
            $m = [regex]::Match($u, '[?&]id=([^&]+)')
            if ($m.Success) { $id = $m.Groups[1].Value }
        }
        if ($id) { $u = "https://drive.google.com/uc?export=download&id=$id" }
    }
    return $u
}

$LaunchPs1  = Join-Path $LarpDir 'bin\launch.ps1'
$Options    = Join-Path $LarpDir 'options.ini'
$PlayLog    = Join-Path $LarpDir 'logs\play.log'

# Perfil de LarpCity: normalmente Larp\data\<ID>. Se detecta solo para que
# funcione con cualquier cuenta y con builds AMD o NVIDIA.
$DataDir    = Join-Path $LarpDir 'data'
$ProfileDir = ''
try {
    $profiles = @(Get-ChildItem -LiteralPath $DataDir -Directory -ErrorAction SilentlyContinue | Where-Object {
        (Test-Path -LiteralPath (Join-Path $_.FullName 'settings.ini')) -or
        (Test-Path -LiteralPath (Join-Path $_.FullName 'saves'))
    } | Sort-Object {
        $s = Join-Path $_.FullName 'settings.ini'
        if (Test-Path -LiteralPath $s) { (Get-Item -LiteralPath $s).LastWriteTime } else { $_.LastWriteTime }
    } -Descending)
    if ($profiles.Count -gt 0) { $ProfileDir = $profiles[0].FullName }
} catch {}
$ProfileName = if ($ProfileDir) { Split-Path -Leaf $ProfileDir } else { '' }
$Settings   = if ($ProfileDir) { Join-Path $ProfileDir 'settings.ini' } else { Join-Path $DataDir 'settings.ini' }
$Crashes    = if ($ProfileDir) { Join-Path $ProfileDir 'crashes.log' } else { Join-Path $DataDir 'crashes.log' }
$SavesDir   = if ($ProfileDir) { Join-Path $ProfileDir 'saves' } else { Join-Path $DataDir 'saves' }

$ModsDir    = Join-Path $LarpDir 'mods'
$WsDir      = Join-Path $LarpDir 'mods\worldsmith'
$WsSettings = Join-Path $WsDir 'settings.txt'
$WsDll      = Join-Path $WsDir 'worldsmith_core.dll'
$Weapons    = Join-Path $WsDir 'weapons.txt'
$Vehicles   = Join-Path $WsDir 'vehicles.txt'
$Backups    = Join-Path $pathRoot 'backups'
$Diagnostics = Join-Path $pathRoot 'diagnosticos'
$HistoryCsv = Join-Path $pathRoot 'historial-sesiones.csv'
$Leeme      = if ($Root) { Join-Path $Root 'LEEME-LAUNCHER.txt' } else { Join-Path $ScriptDir 'LEEME-LAUNCHER.txt' }
if (-not (Test-Path -LiteralPath $Leeme)) {
    $pkgLeeme = Join-Path $ScriptDir 'LEEME-LAUNCHER.txt'
    if (Test-Path -LiteralPath $pkgLeeme) { $Leeme = $pkgLeeme }
    elseif ($Root -and (Test-Path -LiteralPath (Join-Path $Root 'LEEME-PRUEBA.txt'))) { $Leeme = Join-Path $Root 'LEEME-PRUEBA.txt' }
}
$LarpExe    = Join-Path $LarpDir 'bin\larp.exe'
$GameDirTxt = if ($Root) { Join-Path $LarpDir 'game-dir.txt' } else { Join-Path $script:LauncherDataRoot 'game-dir.txt' }

# Runtime de escalado / generacion de fotogramas que trae el juego.
$DlssDll    = Join-Path $LarpDir 'bin\dlss\nvngx_dlss.dll'
$DlssgDll   = Join-Path $LarpDir 'bin\dlss\nvngx_dlssg.dll'
$FsrDll     = Join-Path $LarpDir 'bin\fsr\amd_fidelityfx_upscaler_dx12.dll'
$FsrFgDll   = Join-Path $LarpDir 'bin\fsr\amd_fidelityfx_framegeneration_dx12.dll'
$DittoSrDll = Join-Path $LarpDir 'bin\dittosr\amd_fidelityfx_dx12.dll'

$script:GameDir = ''
try { $script:GameDir = ([System.IO.File]::ReadAllLines($GameDirTxt))[0].Trim() } catch {}
$script:GameExe = if ($script:GameDir) { Join-Path $script:GameDir 'game_scarlett_master.exe' } else { '' }

# ---------------------------------------------------------------- helpers

function Get-IniValue {
    param([string]$Path, [string]$Key)
    if (-not (Test-Path -LiteralPath $Path)) { return $null }
    try {
        foreach ($line in [System.IO.File]::ReadAllLines($Path)) {
            $t = ($line -replace '[;#].*$', '').Trim()
            if (-not $t) { continue }
            $i = $t.IndexOf('=')
            if ($i -lt 1) { continue }
            if ($t.Substring(0, $i).Trim() -ieq $Key) {
                return $t.Substring($i + 1).Trim()
            }
        }
    } catch {}
    return $null
}

function Set-IniValueText {
    param([string]$Text, [string]$Key, [string]$Value)
    $pattern = '(?im)^([ \t]*' + [regex]::Escape($Key) + '[ \t]*=[ \t]*)([^;\r\n]*)(.*)$'
    if ([regex]::IsMatch($Text, $pattern)) {
        $safe = $Value.Replace('$', '$$')
        return [regex]::Replace($Text, $pattern, ('${1}' + $safe + '${3}'))
    }
    $nl = if ($Text.Contains("`r`n")) { "`r`n" } else { "`n" }
    return $Text.TrimEnd([char[]]@([char]13, [char]10)) + $nl + "$Key = $Value" + $nl
}

function Get-ListCount {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) { return 0 }
    try {
        $n = 0
        foreach ($line in [System.IO.File]::ReadAllLines($Path)) {
            if ($line.Trim()) { $n++ }
        }
        return $n
    } catch { return 0 }
}

function Get-GameProcess {
    return Get-Process -Name 'larp' -ErrorAction SilentlyContinue | Select-Object -First 1
}

function Format-When {
    param([datetime]$When)
    if (-not $When) { return '-' }
    $now = Get-Date
    if ($When.Date -eq $now.Date) { return ((T 'hoy ') + $When.ToString('HH:mm')) }
    if ($When.Date -eq $now.AddDays(-1).Date) { return ((T 'ayer ') + $When.ToString('HH:mm')) }
    return $When.ToString('dd/MM HH:mm')
}

function Get-LastSave {
    return Get-ChildItem -LiteralPath $SavesDir -Recurse -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
}

function Get-LastCrashInfo {
    if (-not (Test-Path -LiteralPath $Crashes)) { return $null }
    try {
        $raw = [System.IO.File]::ReadAllText($Crashes)
        $blocks = [regex]::Split($raw, "\r?\n\r?\n") | Where-Object { $_ -match 'unix time (\d+)' }
        $last = $blocks | Select-Object -Last 1
        if (-not $last) { return $null }
        $null = $last -match 'unix time (\d+)'
        $when = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).LocalDateTime
        $code = ''
        $codes = [regex]::Matches($last, '0x[0-9A-Fa-f]{8}')
        if ($codes.Count -gt 0) {
            $rawCode = $codes[$codes.Count - 1].Value
            $code = '0x' + $rawCode.Substring(2).ToUpperInvariant()
        }
        return [pscustomobject]@{ Time = $when; Code = $code }
    } catch { return $null }
}

function Get-LastVramInfo {
    if (-not (Test-Path -LiteralPath $PlayLog)) { return $null }
    try {
        $line = Get-Content -LiteralPath $PlayLog -Tail 600 -ErrorAction Stop |
            Where-Object { $_ -match 'card memory.*in use (\d+) MB of a budget of (\d+) MB' } |
            Select-Object -Last 1
        if (-not $line) { return $null }
        $null = $line -match 'in use (\d+) MB of a budget of (\d+) MB'
        return [pscustomobject]@{ Used = [int]$Matches[1]; Budget = [int]$Matches[2] }
    } catch { return $null }
}

function Get-LastSessionStats {
    if (-not (Test-Path -LiteralPath $PlayLog)) { return $null }
    try {
        $line = Get-Content -LiteralPath $PlayLog -Tail 500 -ErrorAction Stop |
            Where-Object { $_ -match '([0-9]+\.[0-9]+) fps, ([0-9]+\.[0-9]+) ms/frame.*?([0-9]+) draws/frame' } |
            Select-Object -Last 1
        if (-not $line) { return $null }
        $null = $line -match '([0-9]+\.[0-9]+) fps, ([0-9]+\.[0-9]+) ms/frame.*?([0-9]+) draws/frame'
        $inv = [System.Globalization.CultureInfo]::InvariantCulture
        return [pscustomobject]@{
            Fps   = [double]::Parse($Matches[1], $inv)
            Ms    = [double]::Parse($Matches[2], $inv)
            Draws = [int]::Parse($Matches[3], $inv)
        }
    } catch { return $null }
}

function Get-GpuInfo {
    $gpus = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue |
        Where-Object { $_.Name -and $_.Name -notmatch 'Basic Display|Remote|Microsoft Basic' })
    if ($gpus.Count -eq 0) { return $null }
    # En portatiles con iGPU + dGPU, prioriza NVIDIA y luego AMD.
    $gpu = $gpus | Sort-Object @{ Expression = {
        if ($_.Name -match 'NVIDIA') { 0 }
        elseif ($_.Name -match 'AMD|Radeon') { 1 }
        else { 2 }
    } } | Select-Object -First 1
    $vram = [int64]0
    try {
        $base = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'
        foreach ($key in (Get-ChildItem -LiteralPath $base -ErrorAction SilentlyContinue)) {
            if ($key.PSChildName -notmatch '^\d{4}$') { continue }
            $p = Get-ItemProperty -LiteralPath $key.PSPath -ErrorAction SilentlyContinue
            if ($p.DriverDesc -eq $gpu.Name) {
                $q = $p.'HardwareInformation.qwMemorySize'
                if ($q) { $vram = [int64]$q; break }
                $q2 = $p.'HardwareInformation.MemorySize'
                if ($q2) { $vram = [int64]$q2; break }
            }
        }
    } catch {}
    if ($vram -le 0 -and $gpu.Name -match 'NVIDIA') {
        $smi = (Get-Command 'nvidia-smi.exe' -ErrorAction SilentlyContinue).Source
        if (-not $smi) {
            $smiPaths = @()
            if ($env:ProgramFiles) { $smiPaths += (Join-Path $env:ProgramFiles 'NVIDIA Corporation\NVSMI\nvidia-smi.exe') }
            if ($env:windir) { $smiPaths += (Join-Path $env:windir 'System32\nvidia-smi.exe') }
            foreach ($p in $smiPaths) {
                if (Test-Path -LiteralPath $p) { $smi = $p; break }
            }
        }
        if ($smi) {
            try {
                $mb = (& $smi --query-gpu=memory.total --format=csv,noheader,nounits 2>$null | Select-Object -First 1)
                if ($mb -match '^\s*([0-9]+)\s*$') { $vram = [int64]$Matches[1] * 1MB }
            } catch {}
        }
    }
    if ($vram -le 0) {
        try {
            $adapter = [uint64]$gpu.AdapterRAM
            if ($adapter -gt 0 -and $adapter -lt 64GB) { $vram = [int64]$adapter }
        } catch {}
    }
    $vendor = if ($gpu.Name -match 'NVIDIA') { 'NVIDIA' } elseif ($gpu.Name -match 'AMD|Radeon') { 'AMD' } elseif ($gpu.Name -match 'Intel') { 'Intel' } else { 'GPU' }
    $short = $gpu.Name -replace '^AMD Radeon\s+', '' -replace '^NVIDIA GeForce\s+', '' -replace '^NVIDIA\s+', ''
    return [pscustomobject]@{
        Name      = $short
        FullName  = $gpu.Name
        VramBytes = $vram
        Driver    = $gpu.DriverVersion
        Vendor    = $vendor
    }
}

function Get-SystemSnapshot {
    $now = Get-Date
    if ($script:sysCache -and (($now - $script:sysCacheAt).TotalSeconds -lt 15)) { return $script:sysCache }
    $gpu = Get-GpuInfo
    $cpu = ''
    try {
        $cpu = (Get-CimInstance Win32_Processor -ErrorAction Stop | Select-Object -First 1).Name
        $cpu = $cpu -replace '^\d+(?:st|nd|rd|th)\s+Gen\s+', ''
        $cpu = $cpu -replace '^AMD\s+', '' -replace '^Intel\(R\)\s+', '' -replace '^Intel\s+', ''
        $cpu = $cpu -replace '^Core\(TM\)\s+', '' -replace '^Core\s+', ''
        $cpu = $cpu -replace '\s+\d+-Core Processor.*$', '' -replace '\s+CPU\s+@.*$', ''
    } catch {}
    $ramTotal = [double]0
    $ramFree  = [double]0
    try { $ramTotal = [double](Get-CimInstance Win32_ComputerSystem -ErrorAction Stop).TotalPhysicalMemory } catch {}
    try { $ramFree  = [double](Get-CimInstance Win32_OperatingSystem -ErrorAction Stop).FreePhysicalMemory * 1KB } catch {}
    $snap = [pscustomobject]@{ Gpu = $gpu; Cpu = $cpu; RamTotal = $ramTotal; RamFree = $ramFree }
    $script:sysCache = $snap
    $script:sysCacheAt = $now
    return $snap
}

# ---------------------------------------------------------------- NVIDIA
# Build del juego (AMD o NVIDIA) segun BUILD.txt y los hashes oficiales.
$script:buildInfoKey = ''
$script:buildInfoCache = $null

function Get-GameBuildInfo {
    $buildTxt = Join-Path $LarpDir 'BUILD.txt'
    $key = ''
    try {
        if (Test-Path -LiteralPath $buildTxt) {
            $fi = Get-Item -LiteralPath $buildTxt -ErrorAction Stop
            $key += "$($fi.LastWriteTimeUtc.Ticks):$($fi.Length)|"
        }
        if (Test-Path -LiteralPath $LarpExe) {
            $fi = Get-Item -LiteralPath $LarpExe -ErrorAction Stop
            $key += "$($fi.LastWriteTimeUtc.Ticks):$($fi.Length)"
        }
    } catch {}
    if ($script:buildInfoCache -and $script:buildInfoKey -eq $key) { return $script:buildInfoCache }

    $kind = 'unknown'
    $source = ''
    if (Test-Path -LiteralPath $buildTxt) {
        try {
            $first = [System.IO.File]::ReadAllLines($buildTxt) | Select-Object -First 1
            if ($first -match '(?i)\bAMD\b') { $kind = 'AMD'; $source = 'BUILD.txt' }
            elseif ($first -match '(?i)\bNVIDIA\b') { $kind = 'NVIDIA'; $source = 'BUILD.txt' }
        } catch {}
    }
    if ($kind -eq 'unknown' -and (Test-Path -LiteralPath $LarpExe)) {
        try {
            $hash = (Get-FileHash -LiteralPath $LarpExe -Algorithm SHA256).Hash.ToUpperInvariant()
            if ($hash -eq 'A50D13ED91163236030E2C72CCB65831ED09431790933973930877D6AFB95B96') { $kind = 'AMD'; $source = 'hash larp.exe' }
            elseif ($hash -eq 'A8ADBCE46244E714F715E2BED0D6B56A47F12AB8DC01AC31A0AB1E869EA79782') { $kind = 'NVIDIA'; $source = 'hash larp.exe' }
        } catch {}
    }
    $label = if ($kind -eq 'AMD') { 'AMD' } elseif ($kind -eq 'NVIDIA') { 'NVIDIA' } else { (T 'no identificado') }
    $info = [pscustomobject]@{ Kind = $kind; Label = $label; Source = $source }
    $script:buildInfoCache = $info
    $script:buildInfoKey = $key
    return $info
}

# Shader heap de NVIDIA: consulta de solo lectura con larp.exe nv-profile.
$script:nvHeapKey = ''
$script:nvHeapCache = $null

function Get-NvHeapState {
    param([switch]$Refresh)
    $key = ''
    try {
        if (Test-Path -LiteralPath $LarpExe) {
            $fi = Get-Item -LiteralPath $LarpExe -ErrorAction Stop
            $key = "$($fi.LastWriteTimeUtc.Ticks):$($fi.Length)"
        }
    } catch {}
    if (-not $Refresh -and $script:nvHeapCache -and $script:nvHeapKey -eq $key) { return $script:nvHeapCache }

    $state = [pscustomobject]@{ Known = $false; Mb = 0; Default = $false; Text = 'no disponible'; Raw = '' }
    if (-not (Test-Path -LiteralPath $LarpExe)) {
        $state.Text = (T 'sin larp.exe')
        $script:nvHeapCache = $state
        $script:nvHeapKey = $key
        return $state
    }
    try {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $LarpExe
        $psi.Arguments = 'nv-profile'
        $psi.WorkingDirectory = (Split-Path -Parent $LarpExe)
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $true
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        $proc = New-Object System.Diagnostics.Process
        $proc.StartInfo = $psi
        [void]$proc.Start()
        $tOut = $proc.StandardOutput.ReadToEndAsync()
        $tErr = $proc.StandardError.ReadToEndAsync()
        if (-not $proc.WaitForExit(6000)) {
            try { $proc.Kill() } catch {}
            $state.Text = (T 'sin respuesta')
        } else {
            $out = ''
            $err = ''
            try { $out = [string]$tOut.Result } catch {}
            try { $err = [string]$tErr.Result } catch {}
            $raw = (($out + "`n" + $err) -replace "`r", '').Trim()
            $state.Raw = $raw
            $m = [regex]::Match($raw, '(?i)shader\s+heap\s*:\s*([0-9]+)\s*(?:MiB|MB)')
            if ($m.Success) {
                $mb = [int]$m.Groups[1].Value
                $isDefault = ($raw -match "(?i)driver'?s\s+default")
                $state.Known = $true
                $state.Mb = $mb
                $state.Default = ($isDefault -or $mb -le 512)
                $state.Text = if ($state.Default) { (T '{0} MiB (por defecto)' $mb) } else { "$mb MiB" }
            } elseif ($raw -match '(?i)nvapi64\.dll is not on this PC|no NVIDIA driver') {
                $state.Text = (T 'sin driver NVIDIA')
            } elseif ($raw -match '(?i)NvAPI_Initialize failed|no NVIDIA card') {
                $state.Text = (T 'GPU no disponible')
            } elseif ($raw) {
                $state.Text = (T 'sin datos')
            }
        }
        try { $proc.Dispose() } catch {}
    } catch {
        $state.Text = (T 'no disponible')
    }
    $script:nvHeapCache = $state
    $script:nvHeapKey = $key
    return $state
}

function Get-NvDiagnosis {
    param($Snap, [string]$Upscaler, [string]$Mode)
    $build = Get-GameBuildInfo
    $isNvGpu = [bool]($Snap -and $Snap.Gpu -and $Snap.Gpu.Vendor -eq 'NVIDIA')
    $heap = $null
    if ($isNvGpu -and $build.Kind -ne 'AMD') { $heap = Get-NvHeapState }
    $dot = [string][char]0x25CF
    $diag = [pscustomobject]@{
        IsNvGpu  = $isNvGpu
        Build    = $build
        Heap     = $heap
        Show     = $false
        Severity = 'ok'
        Action   = ''
        PillText = ''
        Title    = (T 'AVISO NVIDIA')
        Message  = ''
        Summary  = (T 'GPU no NVIDIA: no aplica.')
    }
    if (-not $isNvGpu) { return $diag }
    if ($build.Kind -eq 'AMD') {
        $diag.Show     = $true
        $diag.Severity = 'err'
        $diag.Action   = 'guide'
        $diag.PillText = (T '{0}  AVISO NVIDIA · BUILD AMD' $dot)
        $diag.Title    = (T 'Tu GPU es NVIDIA, pero el juego instalado es AMD')
        $diag.Message  = (T 'El build AMD no usa DLSS ni el perfil NVIDIA. Cambia al build NVIDIA FULL; tus partidas y ajustes se conservan.')
        $diag.Summary  = (T 'Build AMD en GPU NVIDIA: cambiar al build NVIDIA FULL.')
        return $diag
    }
    if ($heap -and $heap.Known -and $heap.Default) {
        $diag.Show     = $true
        $diag.Severity = 'warn'
        $diag.Action   = 'apply'
        $diag.PillText = (T '{0}  AVISO NVIDIA · PERFIL PENDIENTE' $dot)
        $diag.Title    = (T 'Falta el perfil NVIDIA (shader heap)')
        $diag.Message  = (T 'El shader heap está en {0} MB, el valor por defecto, y puede causar crashes 0x887A0005. Se recomienda aplicar 2048 MB una vez con nv-profile --mb 2048.' $heap.Mb)
        $diag.Summary  = (T 'Shader heap NVIDIA en {0} MB: aplicar nv-profile --mb 2048.' $heap.Mb)
        return $diag
    }
    if ($Upscaler -ne 'dlss' -or $Mode -ne 'quality') {
        $diag.Show     = $true
        $diag.Severity = 'warn'
        $diag.Action   = 'graphics'
        $diag.PillText = (T '{0}  AVISO NVIDIA · DLSS OFF' $dot)
        $diag.Title    = (T 'DLSS no está activo')
        $diag.Message  = (T 'En una GPU NVIDIA se recomienda DLSS Quality para el perfil Series S. Puedes cambiarlo en Ajustes > ajustes gráficos; se guarda con backup de settings.ini.')
        $diag.Summary  = (T 'Escalado actual no es DLSS Quality: recomendar DLSS Quality.')
        return $diag
    }
    $heapTxt = if ($heap -and $heap.Known) { (T 'heap {0}' $heap.Text) } else { (T 'heap no comprobado') }
    $diag.Summary = (T 'Build NVIDIA + DLSS Quality ({0}). Sin avisos.' $heapTxt)
    return $diag
}

function Get-Median {
    param([double[]]$Values)
    if (-not $Values -or $Values.Count -eq 0) { return [double]0 }
    $sorted = @($Values | Sort-Object)
    $n = $sorted.Count
    if ($n % 2 -eq 1) { return [double]$sorted[[int][math]::Floor($n / 2)] }
    return ([double]$sorted[[int]($n / 2 - 1)] + [double]$sorted[[int]($n / 2)]) / 2
}

function Format-Duration {
    param([TimeSpan]$Span)
    if ($Span.TotalSeconds -lt 60) { return "$([int]$Span.TotalSeconds) s" }
    if ($Span.TotalHours -lt 1) { return "$([int]$Span.TotalMinutes) min" }
    return "{0} h {1:00} min" -f [int]$Span.TotalHours, $Span.Minutes
}

function Format-PlayClock {
    param([TimeSpan]$Span)
    if ($Span.TotalSeconds -lt 0) { $Span = [TimeSpan]::Zero }
    $hours = [int][Math]::Floor($Span.TotalHours)
    if ($hours -ge 1) {
        return ('{0}:{1:00}:{2:00}' -f $hours, $Span.Minutes, $Span.Seconds)
    }
    $minutes = [int][Math]::Floor($Span.TotalMinutes)
    return ('{0:00}:{1:00}' -f $minutes, $Span.Seconds)
}

function Get-PlayLogData {
    if (-not (Test-Path -LiteralPath $PlayLog)) { return $null }
    try {
        $fs = [System.IO.File]::Open($PlayLog, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
        try {
            $sr = New-Object System.IO.StreamReader($fs)
            $raw = $sr.ReadToEnd()
            $sr.Dispose()
        } finally {
            $fs.Dispose()
        }
    } catch {
        return [pscustomobject]@{
            OK = $false; Error = $_.Exception.Message; Build = ''; Start = $null; End = $null
            Samples = @(); Vram = @(); Count = 0
            FpsMedian = 0; FpsMin = 0; FpsMax = 0; DrawsMedian = 0; DrawsMax = 0
            VramMax = 0; VramBudget = 0
        }
    }

    $ansiRegex = [regex]::Escape([string][char]27) + '\[[0-9;]*m'
    $fpsSamples = New-Object System.Collections.ArrayList
    $vramSamples = New-Object System.Collections.ArrayList
    $build = ''

    foreach ($line in ($raw -split "`r?`n")) {
        if (-not $line) { continue }
        $clean = $line -replace $ansiRegex, ''
        if (-not $clean) { continue }
        if (-not $build -and $clean -match '^larp\s+build\s+(.+)$') {
            $build = $Matches[1].Trim()
        }
        $mTs = [regex]::Match($clean, '^(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z)')
        if (-not $mTs.Success) { continue }
        try { $ts = [DateTimeOffset]::Parse($mTs.Groups[1].Value, [System.Globalization.CultureInfo]::InvariantCulture).LocalDateTime } catch { continue }
        $mFps = [regex]::Match($clean, '([0-9]+(?:\.[0-9]+)?) fps, ([0-9]+(?:\.[0-9]+)?) ms/frame.*?([0-9]+) draws/frame')
        if ($mFps.Success) {
            [void]$fpsSamples.Add([pscustomobject]@{
                Time  = $ts
                Fps   = [double]$mFps.Groups[1].Value
                Ms    = [double]$mFps.Groups[2].Value
                Draws = [int]$mFps.Groups[3].Value
            })
            continue
        }
        $mVram = [regex]::Match($clean, 'in use ([0-9]+) MB of a budget of ([0-9]+) MB')
        if ($mVram.Success) {
            [void]$vramSamples.Add([pscustomobject]@{
                Time   = $ts
                Used   = [int]$mVram.Groups[1].Value
                Budget = [int]$mVram.Groups[2].Value
            })
        }
    }

    $fps = @($fpsSamples | Sort-Object Time)
    if ($fps.Count -gt 1) {
        $startIdx = 0
        for ($i = 1; $i -lt $fps.Count; $i++) {
            if (($fps[$i].Time - $fps[$i - 1].Time).TotalMinutes -gt 10) { $startIdx = $i }
        }
        if ($startIdx -gt 0) { $fps = @($fps[$startIdx..($fps.Count - 1)]) }
    }

    $vram = @($vramSamples | Sort-Object Time)
    if ($fps.Count -gt 0) {
        $t0 = $fps[0].Time.AddMinutes(-2)
        $t1 = $fps[-1].Time.AddMinutes(2)
        $vram = @($vram | Where-Object { $_.Time -ge $t0 -and $_.Time -le $t1 })
    } elseif ($vram.Count -gt 1) {
        $startIdx = 0
        for ($i = 1; $i -lt $vram.Count; $i++) {
            if (($vram[$i].Time - $vram[$i - 1].Time).TotalMinutes -gt 10) { $startIdx = $i }
        }
        if ($startIdx -gt 0) { $vram = @($vram[$startIdx..($vram.Count - 1)]) }
    }

    $fpsValues = @($fps | ForEach-Object { [double]$_.Fps })
    $drawValues = @($fps | ForEach-Object { [double]$_.Draws })
    $fpsMed = Get-Median -Values $fpsValues
    $drawMed = Get-Median -Values $drawValues
    $fpsMin = 0; $fpsMax = 0; $drawMax = 0
    if ($fpsValues.Count -gt 0) {
        $m = $fpsValues | Measure-Object -Minimum -Maximum
        $fpsMin = [double]$m.Minimum
        $fpsMax = [double]$m.Maximum
        $drawMax = [double](($drawValues | Measure-Object -Maximum).Maximum)
    }
    $vramMax = 0; $vramBudget = 0
    if ($vram.Count -gt 0) {
        $vramMax = [int](($vram | Measure-Object Used -Maximum).Maximum)
        $vramBudget = [int](($vram | Measure-Object Budget -Maximum).Maximum)
    }

    $times = @()
    if ($fps.Count -gt 0) { $times += $fps[0].Time; $times += $fps[-1].Time }
    if ($vram.Count -gt 0) { $times += $vram[0].Time; $times += $vram[-1].Time }
    $start = $null; $end = $null
    if ($times.Count -gt 0) {
        $sortedTimes = @($times | Sort-Object)
        $start = $sortedTimes[0]
        $end = $sortedTimes[-1]
    }

    return [pscustomobject]@{
        OK = $true; Error = ''; Build = $build
        Start = $start; End = $end
        Samples = @($fps); Vram = @($vram); Count = $fps.Count
        FpsMedian = $fpsMed; FpsMin = $fpsMin; FpsMax = $fpsMax
        DrawsMedian = $drawMed; DrawsMax = $drawMax
        VramMax = $vramMax; VramBudget = $vramBudget
    }
}

function Get-CrashHistory {
    if (-not (Test-Path -LiteralPath $Crashes)) { return @() }
    try {
        $raw = [System.IO.File]::ReadAllText($Crashes)
        $blocks = [regex]::Split($raw, "\r?\n\r?\n") | Where-Object { $_ -match 'unix time (\d+)' }
        $list = New-Object System.Collections.ArrayList
        foreach ($block in $blocks) {
            if ($block -notmatch 'unix time (\d+)') { continue }
            $when = [DateTimeOffset]::FromUnixTimeSeconds([long]$Matches[1]).LocalDateTime
            $codes = [regex]::Matches($block, '0x[0-9A-Fa-f]{8}')
            $code = if ($codes.Count -gt 0) {
                $rawCode = $codes[$codes.Count - 1].Value
                '0x' + $rawCode.Substring(2).ToUpperInvariant()
            } else { '' }
            [void]$list.Add([pscustomobject]@{ Time = $when; Code = $code })
        }
        return @($list | Sort-Object Time -Descending)
    } catch { return @() }
}

function Update-SessionHistory {
    if (Get-GameProcess) { return }
    $data = Get-PlayLogData
    if (-not $data -or -not $data.OK -or $data.Count -lt 2 -or -not $data.Start -or -not $data.End) { return }
    $inv = [System.Globalization.CultureInfo]::InvariantCulture
    $startKey = $data.Start.ToString('yyyy-MM-dd HH:mm:ss', $inv)
    if (Test-Path -LiteralPath $HistoryCsv) {
        try {
            foreach ($line in [System.IO.File]::ReadAllLines($HistoryCsv)) {
                if ($line.StartsWith($startKey, [System.StringComparison]::Ordinal)) { return }
            }
        } catch {}
    }
    $durMin = [math]::Round(($data.End - $data.Start).TotalMinutes, 1)
    $row = [string]::Format(
        $inv,
        '{0};{1};{2:0.0};{3:0.0};{4:0.0};{5:0.0};{6:0};{7:0};{8:0};{9:0};{10}',
        $startKey,
        $data.End.ToString('yyyy-MM-dd HH:mm:ss', $inv),
        $durMin, $data.FpsMedian, $data.FpsMin, $data.FpsMax,
        $data.DrawsMedian, $data.DrawsMax, $data.VramMax, $data.VramBudget, $data.Build)
    try {
        $enc = New-Object System.Text.UTF8Encoding($false)
        if (-not (Test-Path -LiteralPath $HistoryCsv)) {
            $head = 'inicio;fin;minutos;fps_mediana;fps_min;fps_max;draws_mediana;draws_max;vram_max_mb;vram_presupuesto_mb;build' + "`r`n"
            [System.IO.File]::WriteAllText($HistoryCsv, $head, $enc)
        }
        [System.IO.File]::AppendAllText($HistoryCsv, $row + "`r`n", $enc)
    } catch {}
}

function Get-SessionHistory {
    if (-not (Test-Path -LiteralPath $HistoryCsv)) { return @() }
    $inv = [System.Globalization.CultureInfo]::InvariantCulture
    $list = New-Object System.Collections.ArrayList
    try {
        $lines = [System.IO.File]::ReadAllLines($HistoryCsv)
        foreach ($line in @($lines | Select-Object -Skip 1)) {
            if (-not $line -or -not $line.Trim()) { continue }
            $p = $line.Split(';')
            if ($p.Count -lt 10) { continue }
            try {
                [void]$list.Add([pscustomobject]@{
                    Start       = [datetime]::ParseExact($p[0], 'yyyy-MM-dd HH:mm:ss', $inv)
                    End         = [datetime]::ParseExact($p[1], 'yyyy-MM-dd HH:mm:ss', $inv)
                    Minutes     = [double]::Parse($p[2], $inv)
                    FpsMedian   = [double]::Parse($p[3], $inv)
                    FpsMin      = [double]::Parse($p[4], $inv)
                    FpsMax      = [double]::Parse($p[5], $inv)
                    DrawsMedian = [double]::Parse($p[6], $inv)
                    DrawsMax    = [double]::Parse($p[7], $inv)
                    VramMax     = [double]::Parse($p[8], $inv)
                    VramBudget  = [double]::Parse($p[9], $inv)
                })
            } catch {}
        }
    } catch {}
    return @($list | Sort-Object Start -Descending)
}

function Set-DarkTitleBar {
    param($Target)
    if (-not $Target) { $Target = $form }
    try {
        $v = 1
        $r = [DwmDark]::DwmSetWindowAttribute($Target.Handle, 20, [ref]$v, 4)
        if ($r -ne 0) { [void][DwmDark]::DwmSetWindowAttribute($Target.Handle, 19, [ref]$v, 4) }
    } catch {}
}

function Show-GameWindow {
    param($Game)
    try {
        if ($Game -and $Game.MainWindowHandle -ne 0) {
            [void][LarpWin]::ShowWindow($Game.MainWindowHandle, 9)
            [void][LarpWin]::SetForegroundWindow($Game.MainWindowHandle)
        }
    } catch {}
}

function Open-Folder {
    param([string]$Path)
    if (Test-Path -LiteralPath $Path) {
        Start-Process -FilePath $Path
    } else {
        [System.Windows.Forms.MessageBox]::Show((T 'No existe:`n{0}' $Path), 'LarpCity')
    }
}

function Open-SettingsFile {
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show((T 'Cierra el juego antes de editar settings.ini. Mientras juega, el juego mantiene y reescribe ese archivo.'), 'LarpCity') | Out-Null
        return
    }
    if (-not (Test-Path -LiteralPath $Settings)) {
        [System.Windows.Forms.MessageBox]::Show((T 'No se encontro settings.ini. Abre el juego una vez para que LarpCity cree el perfil.'), 'LarpCity') | Out-Null
        return
    }
    Start-Process -FilePath 'notepad.exe' -ArgumentList "`"$Settings`""
}

function Require-LarpCity {
    if ($script:HasLarpCity -and (Test-Path -LiteralPath $LaunchPs1 -PathType Leaf)) { return $true }
    [System.Windows.Forms.MessageBox]::Show(
        $form,
        (T 'LarpCity no esta instalado o no fue encontrado.`n`nEste launcher puede abrirse igual para usar GTA 6 · VODKA. Para jugar LarpCity, instala el juego y luego vuelve a abrir el launcher.'),
        'LarpCity Launcher',
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
    return $false
}

function Select-LarpCityFolder {
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Cierra LarpCity antes de cambiar su carpeta.'), 'LarpCity Launcher') | Out-Null
        return
    }
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = (T 'Elige la carpeta principal de LarpCity (debe contener Larp\bin\launch.ps1).')
    $dlg.ShowNewFolderButton = $false
    if ($Root -and (Test-Path -LiteralPath $Root -PathType Container)) { $dlg.SelectedPath = $Root }
    if ($dlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }
    $picked = $dlg.SelectedPath
    if (-not (Test-Path -LiteralPath (Join-Path $picked 'Larp\bin\launch.ps1') -PathType Leaf)) {
        $hits = @()
        try {
            $hits = @(Get-ChildItem -LiteralPath $picked -Directory -ErrorAction SilentlyContinue |
                Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'Larp\bin\launch.ps1') })
        } catch {}
        if ($hits.Count -eq 1) { $picked = $hits[0].FullName }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $picked 'Larp\bin\launch.ps1') -PathType Leaf)) {
        [System.Windows.Forms.MessageBox]::Show(
            $form,
            (T 'Esa carpeta no contiene Larp\bin\launch.ps1. Elegi la carpeta principal de LarpCity, no la carpeta Larp.'),
            'LarpCity Launcher') | Out-Null
        return
    }
    try {
        $full = ([System.IO.Path]::GetFullPath($picked)).TrimEnd('\')
        [System.IO.File]::WriteAllText(
            (Join-Path $ScriptDir 'game-root.txt'),
            $full + [Environment]::NewLine,
            (New-Object System.Text.UTF8Encoding($false)))
        [System.Windows.Forms.MessageBox]::Show(
            $form,
            (T 'Carpeta de LarpCity guardada:`n`n{0}`n`nEl launcher se reiniciara para cargarla.' $full),
            'LarpCity Launcher') | Out-Null
        Restart-Launcher -SkipIntro
    } catch {
        [System.Windows.Forms.MessageBox]::Show(
            $form,
            (T 'No se pudo guardar game-root.txt:`n{0}' $_.Exception.Message),
            'LarpCity Launcher') | Out-Null
    }
}

function Select-GameFolder {
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show((T 'Cierra el juego antes de cambiar la carpeta de GTA 6 Xbox.'), 'LarpCity') | Out-Null
        return
    }
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = (T 'Elige la carpeta de GTA 6 Xbox (debe contener game_scarlett_master.exe).')
    $dlg.ShowNewFolderButton = $false
    if ($script:GameDir -and (Test-Path -LiteralPath $script:GameDir)) { $dlg.SelectedPath = $script:GameDir }
    if ($dlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }

    $resolved = $dlg.SelectedPath
    if (-not (Test-Path -LiteralPath (Join-Path $resolved 'game_scarlett_master.exe'))) {
        $hits = @(Get-ChildItem -LiteralPath $resolved -Directory -ErrorAction SilentlyContinue |
            Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'game_scarlett_master.exe') })
        if ($hits.Count -eq 1) { $resolved = $hits[0].FullName }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $resolved 'game_scarlett_master.exe'))) {
        [System.Windows.Forms.MessageBox]::Show((T "Esa carpeta no contiene game_scarlett_master.exe.`n`nElige la carpeta del juego GTA 6 Xbox."), 'LarpCity') | Out-Null
        return
    }
    $answer = [System.Windows.Forms.MessageBox]::Show(
        (T '¿Usar esta carpeta para GTA 6 Xbox?`n`n{0}' $resolved),
        'LarpCity',
        [System.Windows.Forms.MessageBoxButtons]::YesNo,
        [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($answer -ne [System.Windows.Forms.DialogResult]::Yes) { return }

    try {
        New-Item -ItemType Directory -Force -Path $Backups | Out-Null
        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        $bak = Join-Path $Backups "game-dir-$stamp.txt"
        if (Test-Path -LiteralPath $GameDirTxt) { Copy-Item -LiteralPath $GameDirTxt -Destination $bak -Force }
        [System.IO.File]::WriteAllText($GameDirTxt, $resolved + [Environment]::NewLine, (New-Object System.Text.UTF8Encoding($false)))
        $script:GameDir = $resolved
        $script:GameExe = Join-Path $resolved 'game_scarlett_master.exe'
        Update-All
        [System.Windows.Forms.MessageBox]::Show((T 'Carpeta guardada:`n`n{0}' $resolved), 'LarpCity') | Out-Null
    } catch {
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo guardar game-dir.txt:`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

function Copy-FolderContents {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    foreach ($item in @(Get-ChildItem -LiteralPath $Source -Force -ErrorAction Stop)) {
        Copy-Item -LiteralPath $item.FullName -Destination (Join-Path $Destination $item.Name) -Recurse -Force -ErrorAction Stop
    }
}

function Find-SavesFolder {
    param([string]$PickedPath)
    if (-not $PickedPath -or -not (Test-Path -LiteralPath $PickedPath -PathType Container)) { return $null }
    try { $root = (Resolve-Path -LiteralPath $PickedPath).Path } catch { return $null }

    $candidates = New-Object System.Collections.ArrayList
    $bases = @($root, (Join-Path $root 'Larp')) |
        Where-Object { Test-Path -LiteralPath $_ -PathType Container } |
        Select-Object -Unique
    foreach ($base in $bases) {
        if ((Split-Path -Leaf $base) -ieq 'saves') {
            [void]$candidates.Add($base)
        }
        $direct = Join-Path $base 'saves'
        if (Test-Path -LiteralPath $direct -PathType Container) {
            [void]$candidates.Add($direct)
        }
        $dataDirs = @()
        if ((Split-Path -Leaf $base) -ieq 'data') {
            $dataDirs += $base
        }
        $data = Join-Path $base 'data'
        if (Test-Path -LiteralPath $data -PathType Container) {
            $dataDirs += $data
        }
        foreach ($dataDir in $dataDirs | Select-Object -Unique) {
            foreach ($profile in @(Get-ChildItem -LiteralPath $dataDir -Directory -Force -ErrorAction SilentlyContinue)) {
                $saveDir = Join-Path $profile.FullName 'saves'
                if (Test-Path -LiteralPath $saveDir -PathType Container) {
                    [void]$candidates.Add($saveDir)
                }
            }
        }
    }

    $valid = @()
    foreach ($candidate in @($candidates | Select-Object -Unique)) {
        try {
            $files = @(Get-ChildItem -LiteralPath $candidate -Recurse -File -Force -ErrorAction Stop)
            if ($files.Count -gt 0) {
                $profile = Split-Path -Leaf (Split-Path -Parent $candidate)
                $valid += [pscustomobject]@{
                    Path  = $candidate
                    Count = $files.Count
                    Exact = [bool]($ProfileName -and $profile -ieq $ProfileName)
                }
            }
        } catch {}
    }
    if ($valid.Count -eq 0) { return $null }
    return ($valid | Sort-Object @{ Expression = { if ($_.Exact) { 1 } else { 0 } }; Descending = $true },
        @{ Expression = { $_.Count }; Descending = $true } | Select-Object -First 1).Path
}

function Invoke-ImportSaves {
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Cierra el juego antes de traer partidas: así no se copia ningún archivo a medio escribir.'), 'LarpCity') | Out-Null
        return
    }
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = (T 'Elegí la instalación anterior o directamente su carpeta de saves.')
    $dlg.ShowNewFolderButton = $false
    if ($Root -and (Test-Path -LiteralPath $Root -PathType Container)) { $dlg.SelectedPath = $Root }
    if ($dlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }

    $source = Find-SavesFolder -PickedPath $dlg.SelectedPath
    if (-not $source) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se encontraron partidas en la carpeta elegida.`n`nElegí una instalación de LarpCity/VODKA que tenga data\<ID>\saves, o seleccioná directamente la carpeta saves.'), 'LarpCity') | Out-Null
        return
    }
    if ($source.TrimEnd('\') -ieq $SavesDir.TrimEnd('\')) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'El origen y el destino son la misma carpeta. No se copió nada.'), 'LarpCity') | Out-Null
        return
    }

    $sourceFiles = @(Get-ChildItem -LiteralPath $source -Recurse -File -Force -ErrorAction SilentlyContinue)
    $destinationFiles = @(Get-ChildItem -LiteralPath $SavesDir -Recurse -File -Force -ErrorAction SilentlyContinue)
    $question = T '¿Traer partidas al launcher nuevo?`n`nOrigen:`n{0}`n`nDestino:`n{1}`n`nArchivos de origen: {2}`nArchivos actuales que se respaldarán: {3}`n`nSe copia el origen encima del destino, sin borrar la instalación anterior. Antes se crea un backup de los saves actuales.`n`n¿Continuar?' $source $SavesDir $sourceFiles.Count $destinationFiles.Count
    $answer = [System.Windows.Forms.MessageBox]::Show($form, $question, 'LarpCity', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($answer -ne [System.Windows.Forms.DialogResult]::Yes) { return }

    $backup = $null
    try {
        New-Item -ItemType Directory -Force -Path $Backups | Out-Null
        if ($destinationFiles.Count -gt 0) {
            $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
            $backup = Join-Path $Backups "saves-before-import-$stamp"
            Copy-FolderContents -Source $SavesDir -Destination $backup
        }
        Copy-FolderContents -Source $source -Destination $SavesDir
        Update-All
        $backupNote = if ($backup) { (T "`nBackup de los saves anteriores: {0}" $backup) } else { (T "`nNo había saves anteriores para respaldar.") }
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Partidas importadas: {0} archivos.`n`nOrigen: {1}`nDestino: {2}{3}' $sourceFiles.Count $source $SavesDir $backupNote), 'LarpCity') | Out-Null
    } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo importar las partidas:`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

function Invoke-Backup {
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show((T 'Cierra el juego antes de hacer el backup: asi la partida y los ajustes se copian completos.'), 'LarpCity') | Out-Null
        return
    }
    try {
        $stamp  = Get-Date -Format 'yyyyMMdd-HHmmss'
        $dest   = Join-Path $Backups "launcher-$stamp"
        $setDir = Join-Path $dest 'settings'
        New-Item -ItemType Directory -Force -Path $setDir | Out-Null
        foreach ($f in @($Settings, $Options, $WsSettings, $LaunchPs1, $Leeme)) {
            if (Test-Path -LiteralPath $f) { Copy-Item -LiteralPath $f -Destination $setDir -Force }
        }
        if (Test-Path -LiteralPath $SavesDir) {
            $saveCopy = Join-Path $dest 'saves'
            New-Item -ItemType Directory -Force -Path $saveCopy | Out-Null
            Copy-Item -Path (Join-Path $SavesDir '*') -Destination $saveCopy -Recurse -Force
        }
        [System.Windows.Forms.MessageBox]::Show((T 'Backup creado:`n`n{0}' $dest), 'LarpCity') | Out-Null
        Update-All
    } catch {
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo crear el backup:`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

function New-DiagnosticZip {
    param([switch]$Silent)
    $stage = $null
    try {
        New-Item -ItemType Directory -Force -Path $Diagnostics | Out-Null
        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        $stage = Join-Path ([System.IO.Path]::GetTempPath()) "larpcity-diag-$stamp"
        New-Item -ItemType Directory -Force -Path $stage | Out-Null

        $files = @(
            @{ Path = $PlayLog;    Name = 'play.log' },
            @{ Path = $Crashes;    Name = 'crashes.log' },
            @{ Path = $Settings;   Name = 'settings.ini' },
            @{ Path = $Options;    Name = 'options.ini' },
            @{ Path = $WsSettings; Name = 'worldsmith-settings.txt' },
            @{ Path = $GameDirTxt; Name = 'game-dir.txt' },
            @{ Path = $LaunchPs1;  Name = 'launch.ps1' },
            @{ Path = (Join-Path $LarpDir 'user.ps1'); Name = 'user.ps1' },
            @{ Path = (Join-Path $LarpDir 'user.env'); Name = 'user.env' },
            @{ Path = $Leeme;      Name = 'LEEME.txt' }
        )
        foreach ($f in $files) {
            if (Test-Path -LiteralPath $f.Path) {
                try { Copy-Item -LiteralPath $f.Path -Destination (Join-Path $stage $f.Name) -Force } catch {}
            }
        }

        $snap = Get-SystemSnapshot
        $data = Get-PlayLogData
        $crashes = @(Get-CrashHistory)
        $res    = Get-IniValue -Path $Settings -Key 'resolution'
        $up     = Get-IniValue -Path $Settings -Key 'upscaler'
        $mode   = Get-IniValue -Path $Settings -Key 'upscaler_mode'
        $fg     = Get-IniValue -Path $Settings -Key 'frame_generation'
        $fgen   = Get-IniValue -Path $Settings -Key 'frame_generator'
        $fpsCap = Get-IniValue -Path $Options -Key 'frame_rate'
        $budget = Get-IniValue -Path $Options -Key 'stream_budget'
        $perf   = Get-IniValue -Path $WsSettings -Key 'perf'
        $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
        $game = Get-GameProcess

        $lines = New-Object System.Collections.ArrayList
        [void]$lines.Add(('LarpCity {0} - Diagnostico (AMD/NVIDIA)' -f $GameVersion))
        [void]$lines.Add(('Fecha local: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')))
        [void]$lines.Add("Launcher: v$($script:LauncherVersion) AMD/NVIDIA")
        [void]$lines.Add(('Juego: {0}' -f $(if ($game) { 'abierto' } else { 'cerrado' })))
        [void]$lines.Add('')
        [void]$lines.Add('SISTEMA')
        if ($snap -and $snap.Gpu) {
            [void]$lines.Add(('GPU: {0}' -f $snap.Gpu.FullName))
            [void]$lines.Add(('Driver: {0}' -f $snap.Gpu.Driver))
            [void]$lines.Add(('VRAM: {0:N1} GB' -f ($snap.Gpu.VramBytes / 1GB)))
        } else {
            [void]$lines.Add('GPU: no detectada')
        }
        [void]$lines.Add(('CPU: {0}' -f $(if ($snap) { $snap.Cpu } else { '-' })))
        if ($snap) {
            [void]$lines.Add(('RAM: {0:N1} GB total, {1:N1} GB libres' -f ($snap.RamTotal / 1GB), ($snap.RamFree / 1GB)))
        }
        if ($os) {
            [void]$lines.Add(('SO: {0} {1} build {2}' -f $os.Caption, $os.Version, $os.BuildNumber))
        }
        [void]$lines.Add(('Perfil: {0}' -f $(if ($ProfileName) { $ProfileName } else { 'no detectado' })))
        $buildInfo = Get-GameBuildInfo
        $nvDiag = Get-NvDiagnosis -Snap $snap -Upscaler $up -Mode $mode
        [void]$lines.Add('')
        [void]$lines.Add('BUILD Y NVIDIA')
        [void]$lines.Add(('Build del juego: {0}{1}' -f $buildInfo.Label, $(if ($buildInfo.Source) { " ($($buildInfo.Source))" } else { '' })))
        if ($nvDiag.IsNvGpu) {
            if ($nvDiag.Heap) { [void]$lines.Add(('Shader heap NVIDIA: {0}' -f $nvDiag.Heap.Text)) }
            else { [void]$lines.Add('Shader heap NVIDIA: no comprobado (build AMD)') }
            [void]$lines.Add(('Aviso NVIDIA: {0}' -f $nvDiag.Summary))
        } else {
            [void]$lines.Add('GPU no NVIDIA: sin aviso NVIDIA.')
        }
        [void]$lines.Add('')
        [void]$lines.Add('AJUSTES')
        [void]$lines.Add(('Resolucion: {0}' -f $(if ($res) { $res } else { '-' })))
        [void]$lines.Add(('Escalado: {0} {1}' -f $up, $mode))
        [void]$lines.Add(('Frame Generation: {0} ({1})' -f $(if ($fg) { $fg } else { '-' }), $(if ($fgen) { $fgen } else { '-' })))
        [void]$lines.Add(('DLLs: DLSS {0}, DLSS-G {1}, FSR {2}, FSR-FG {3}, DittoSR {4}' -f
            $(if (Test-Path -LiteralPath $DlssDll) { 'si' } else { 'no' }),
            $(if (Test-Path -LiteralPath $DlssgDll) { 'si' } else { 'no' }),
            $(if (Test-Path -LiteralPath $FsrDll) { 'si' } else { 'no' }),
            $(if (Test-Path -LiteralPath $FsrFgDll) { 'si' } else { 'no' }),
            $(if (Test-Path -LiteralPath $DittoSrDll) { 'si' } else { 'no' })))
        [void]$lines.Add(('Limite: {0} fps' -f $fpsCap))
        [void]$lines.Add(('stream_budget: {0}' -f $(if ($budget) { $budget } else { '-' })))
        [void]$lines.Add(('WorldSmith: perf={0}, {1} armas, {2} vehiculos' -f $perf, (Get-ListCount -Path $Weapons), (Get-ListCount -Path $Vehicles)))
        [void]$lines.Add('')
        [void]$lines.Add('SESION')
        if ($data -and $data.OK -and $data.Count -gt 0) {
            [void]$lines.Add(('Inicio: {0}' -f $data.Start.ToString('yyyy-MM-dd HH:mm:ss')))
            [void]$lines.Add(('Fin: {0}' -f $data.End.ToString('yyyy-MM-dd HH:mm:ss')))
            [void]$lines.Add(('Duracion: {0}' -f (Format-Duration -Span ($data.End - $data.Start))))
            [void]$lines.Add(('Muestras: {0}' -f $data.Count))
            [void]$lines.Add(('FPS: mediana {0:N1}, minimo {1:N1}, maximo {2:N1}' -f $data.FpsMedian, $data.FpsMin, $data.FpsMax))
            [void]$lines.Add(('Draws: mediana {0:N0}, maximo {1:N0}' -f $data.DrawsMedian, $data.DrawsMax))
            [void]$lines.Add(('VRAM: maximo {0:N0} MB, presupuesto {1:N0} MB' -f $data.VramMax, $data.VramBudget))
        } else {
            [void]$lines.Add('Sin muestras de rendimiento en play.log.')
        }
        [void]$lines.Add('')
        [void]$lines.Add(('CRASHES: {0}' -f $crashes.Count))
        foreach ($c in ($crashes | Select-Object -First 5)) {
            [void]$lines.Add(('  {0}  {1}' -f $c.Time.ToString('yyyy-MM-dd HH:mm:ss'), $c.Code))
        }
        [void]$lines.Add('')
        [void]$lines.Add('Archivos incluidos: play.log, crashes.log, settings.ini, options.ini,')
        [void]$lines.Add('worldsmith-settings.txt, game-dir.txt, launch.ps1, LEEME.txt.')

        [System.IO.File]::WriteAllLines((Join-Path $stage 'sistema.txt'), [string[]]$lines, (New-Object System.Text.UTF8Encoding($false)))

        $zip = Join-Path $Diagnostics "LarpCity-diag-$stamp.zip"
        Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $zip -Force
        Remove-Item -LiteralPath $stage -Recurse -Force
        $stage = $null
        if ($Silent) { return $zip }
        [System.Windows.Forms.MessageBox]::Show((T 'Diagnóstico creado:`n`n{0}' $zip), 'LarpCity') | Out-Null
        Start-Process -FilePath 'explorer.exe' -ArgumentList "/select,`"$zip`""
    } catch {
        if ($Silent) { throw }
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo crear el diagnóstico:`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    } finally {
        if ($stage -and (Test-Path -LiteralPath $stage)) { Remove-Item -LiteralPath $stage -Recurse -Force -ErrorAction SilentlyContinue }
    }
}

if ($Diagnostico) {
    try {
        $zip = New-DiagnosticZip -Silent
        [Console]::Out.WriteLine("DIAGNOSTICO: $zip")
        exit 0
    } catch {
        [Console]::Error.WriteLine("ERROR: $($_.Exception.Message)")
        exit 1
    }
}

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class LarpWin {
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);
    [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr hWnd, uint msg, IntPtr wParam, IntPtr lParam);
}
public static class DwmDark {
    [DllImport("dwmapi.dll")] public static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int value, int size);
}
'@

# ---------------------------------------------------------------- controls

# Controles visuales locales: animan solo durante la interaccion.
Add-Type -ReferencedAssemblies System.Windows.Forms,System.Drawing -TypeDefinition @'
using System;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Windows.Forms;
public static class VodkaVisual {
    public static GraphicsPath Round(RectangleF r, float radius) {
        float d = Math.Min(radius * 2, Math.Min(r.Width, r.Height));
        var p = new GraphicsPath();
        p.AddArc(r.Left, r.Top, d, d, 180, 90);
        p.AddArc(r.Right-d, r.Top, d, d, 270, 90);
        p.AddArc(r.Right-d, r.Bottom-d, d, d, 0, 90);
        p.AddArc(r.Left, r.Bottom-d, d, d, 90, 90);
        p.CloseFigure(); return p;
    }
    public static Color Mix(Color a, Color b, double t) {
        return Color.FromArgb((int)(a.R+(b.R-a.R)*t), (int)(a.G+(b.G-a.G)*t), (int)(a.B+(b.B-a.B)*t));
    }
}
public class VodkaSurface : Panel {
    public bool Hero { get; set; }
    public VodkaSurface() {
        DoubleBuffered = true;
        SetStyle(ControlStyles.ResizeRedraw, true);
    }
    protected override void OnPaintBackground(PaintEventArgs e) {
        if(Width < 4 || Height < 4) return;
        var g = e.Graphics;
        g.Clear(Parent == null ? Color.FromArgb(11,11,11) : Parent.BackColor);
        g.SmoothingMode = SmoothingMode.AntiAlias;
        using(var shape = VodkaVisual.Round(new RectangleF(0.5f,0.5f,Width-1,Height-1),12)) {
            using(var fill = new LinearGradientBrush(ClientRectangle,
                Hero ? Color.FromArgb(11,39,31) : BackColor,
                Hero ? Color.FromArgb(31,18,45) : Color.FromArgb(18,22,22), 25f))
                g.FillPath(fill,shape);
            if(Hero) {
                var state = g.Save(); g.SetClip(shape);
                using(var sun = new SolidBrush(Color.FromArgb(28,124,241,183)))
                    g.FillEllipse(sun,Width-178,18,140,140);
                using(var skyline = new SolidBrush(Color.FromArgb(110,4,12,18))) {
                    for(int i=0;i<18;i++) {
                        int h=18+(i*37%53);
                        g.FillRectangle(skyline,i*34,Height-h,26,h);
                    }
                }
                using(var beam = new Pen(Color.FromArgb(32,100,245,195),1f)) {
                    for(int i=0;i<6;i++) g.DrawLine(beam,Width-270+i*62,0,Width-410+i*62,Height);
                    g.DrawLine(beam,16,Height-28,Width-16,Height-28);
                }
                g.Restore(state);
            }
            using(var edge = new Pen(Hero ? Color.FromArgb(56,103,86) : Color.FromArgb(40,51,47),1f))
                g.DrawPath(edge,shape);
        }
        using(var accent = new Pen(Color.FromArgb(100,65,222,137),2f))
            g.DrawLine(accent,18,1,Math.Min(90,Width-18),1);
    }
}
public class VodkaMotionButton : Button {
    readonly Timer motion = new Timer();
    readonly Stopwatch clock = new Stopwatch();
    double level, from, target;
    bool pressed;
    public double HoverLevel { get { return level; } }
    public bool MotionActive { get { return motion.Enabled; } }
    public VodkaMotionButton() {
        SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint |
                 ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
        motion.Interval=15;
        motion.Tick += delegate {
            double t=Math.Min(1,clock.Elapsed.TotalMilliseconds/160.0);
            level=from+(target-from)*(1-Math.Pow(1-t,3));
            Invalidate();
            if(t>=1) { motion.Stop(); clock.Stop(); }
        };
    }
    void Animate(double value) {
        from=level; target=value;
        if(!Visible || !Enabled || SystemInformation.TerminalServerSession) {
            motion.Stop(); clock.Stop(); level=value; Invalidate(); return;
        }
        clock.Restart(); motion.Start();
    }
    protected override void OnMouseEnter(EventArgs e) { base.OnMouseEnter(e); Animate(1); }
    protected override void OnMouseLeave(EventArgs e) { base.OnMouseLeave(e); pressed=false; Animate(0); }
    protected override void OnMouseDown(MouseEventArgs e) {
        base.OnMouseDown(e); if(e.Button==MouseButtons.Left) { pressed=true; Invalidate(); }
    }
    protected override void OnMouseUp(MouseEventArgs e) { base.OnMouseUp(e); pressed=false; Invalidate(); }
    protected override void OnMouseCaptureChanged(EventArgs e) { base.OnMouseCaptureChanged(e); pressed=false; Invalidate(); }
    protected override void OnKeyDown(KeyEventArgs e) { base.OnKeyDown(e); if(e.KeyCode==Keys.Space) { pressed=true; Invalidate(); } }
    protected override void OnKeyUp(KeyEventArgs e) { base.OnKeyUp(e); pressed=false; Invalidate(); }
    protected override void OnLostFocus(EventArgs e) { base.OnLostFocus(e); pressed=false; Invalidate(); }
    protected override void OnVisibleChanged(EventArgs e) {
        base.OnVisibleChanged(e);
        if(!Visible) { motion.Stop(); clock.Stop(); level=0; pressed=false; }
    }
    protected override void OnEnabledChanged(EventArgs e) {
        base.OnEnabledChanged(e);
        if(!Enabled) { motion.Stop(); clock.Stop(); level=0; pressed=false; }
        Invalidate();
    }
    protected override void OnPaint(PaintEventArgs e) {
        if(Width<4 || Height<4) return;
        var g=e.Graphics; g.SmoothingMode=SmoothingMode.AntiAlias;
        // La superficie padre se pinta bajo las esquinas transparentes.
        if(Parent != null) {
            var state=g.Save();
            g.TranslateTransform(-Left,-Top);
            InvokePaintBackground(Parent,new PaintEventArgs(g,new Rectangle(Left,Top,Width,Height)));
            g.Restore(state);
        } else g.Clear(BackColor);
        Color color=VodkaVisual.Mix(BackColor,FlatAppearance.MouseOverBackColor,level);
        if(pressed) color=VodkaVisual.Mix(color,Color.Black,0.16);
        if(!Enabled) color=VodkaVisual.Mix(color,Color.FromArgb(27,30,29),0.72);
        using(var shape=VodkaVisual.Round(new RectangleF(0.5f,0.5f,Width-1,Height-1),8)) {
            using(var fill=new LinearGradientBrush(ClientRectangle,
                VodkaVisual.Mix(color,Color.White,Enabled ? 0.035+level*0.04 : 0),color,90f))
                g.FillPath(fill,shape);
            using(var edge=new Pen(Color.FromArgb(Enabled ? (int)(40+level*100) : 25,119,238,175),1f))
                g.DrawPath(edge,shape);
            if(Focused && ShowFocusCues) {
                using(var focus=VodkaVisual.Round(new RectangleF(3,3,Width-6,Height-6),6))
                using(var pen=new Pen(ForeColor,1f)) { pen.DashStyle=DashStyle.Dot; g.DrawPath(pen,focus); }
            }
        }
        var bounds=new Rectangle(Padding.Left+7,Padding.Top+(pressed?1:0),
            Math.Max(1,Width-Padding.Horizontal-14),Math.Max(1,Height-Padding.Vertical));
        var flags=TextFormatFlags.VerticalCenter | TextFormatFlags.SingleLine | TextFormatFlags.EndEllipsis;
        if(TextAlign==ContentAlignment.MiddleLeft) flags|=TextFormatFlags.Left;
        else if(TextAlign==ContentAlignment.MiddleRight) flags|=TextFormatFlags.Right;
        else flags|=TextFormatFlags.HorizontalCenter;
        if(!UseMnemonic) flags|=TextFormatFlags.NoPrefix;
        else if(!ShowKeyboardCues) flags|=TextFormatFlags.HidePrefix;
        TextRenderer.DrawText(g,Text,Font,bounds,Enabled?ForeColor:Color.FromArgb(130,140,135),flags);
        if(level>0.01 && Enabled) {
            using(var pen=new Pen(Color.FromArgb((int)(level*150),177,255,211),2f)) {
                float half=(float)((Width-28)*level/2);
                g.DrawLine(pen,Width/2f-half,Height-2,Width/2f+half,Height-2);
            }
        }
    }
    protected override void Dispose(bool disposing) {
        if(disposing) { motion.Stop(); motion.Dispose(); clock.Stop(); }
        base.Dispose(disposing);
    }
}
'@

function New-Panel {
    param([int]$X, [int]$Y, [int]$W, [int]$H, [string]$Back = '#161A23', [switch]$Surface, [switch]$Hero)
    if ($Surface -or $Hero) {
        $p = New-Object VodkaSurface
        $p.Hero = [bool]$Hero
    } else { $p = New-Object System.Windows.Forms.Panel }
    $p.Location = New-Object System.Drawing.Point($X, $Y)
    $p.Size = New-Object System.Drawing.Size($W, $H)
    $p.BackColor = [System.Drawing.ColorTranslator]::FromHtml($Back)
    return $p
}

function New-Label {
    param(
        [string]$Text, [int]$X, [int]$Y, [int]$W, [int]$H,
        [single]$Size = 9,
        [string]$Color = '#E8ECF4',
        [bool]$Bold = $false,
        [string]$Align = 'MiddleLeft'
    )
    $l = New-Object System.Windows.Forms.Label
    $l.Text = (T $Text)
    $l.Location = New-Object System.Drawing.Point($X, $Y)
    $l.Size = New-Object System.Drawing.Size($W, $H)
    $style = if ($Bold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }
    $l.Font = New-Object System.Drawing.Font('Segoe UI', $Size, $style)
    $l.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($Color)
    $l.BackColor = [System.Drawing.Color]::Transparent
    $l.UseCompatibleTextRendering = $false
    switch ($Align) {
        'MiddleRight'  { $l.TextAlign = [System.Drawing.ContentAlignment]::MiddleRight }
        'MiddleCenter' { $l.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter }
        'TopLeft'      { $l.TextAlign = [System.Drawing.ContentAlignment]::TopLeft }
        default        { $l.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft }
    }
    return $l
}

function New-Button {
    param(
        [string]$Text, [int]$X, [int]$Y, [int]$W, [int]$H,
        [string]$Back = '#232838', [string]$Fore = '#E8ECF4',
        [single]$Size = 9, [bool]$Bold = $false, [string]$Hover = '#2E3548'
    )
    if ($script:PolishMainControls) { $b = New-Object VodkaMotionButton }
    else { $b = New-Object System.Windows.Forms.Button }
    $b.Text = (T $Text)
    $b.Location = New-Object System.Drawing.Point($X, $Y)
    $b.Size = New-Object System.Drawing.Size($W, $H)
    $b.BackColor = [System.Drawing.ColorTranslator]::FromHtml($Back)
    $b.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($Fore)
    $style = if ($Bold) { [System.Drawing.FontStyle]::Bold } else { [System.Drawing.FontStyle]::Regular }
    $b.Font = New-Object System.Drawing.Font('Segoe UI', $Size, $style)
    $b.UseCompatibleTextRendering = $false
    $b.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $b.FlatAppearance.BorderSize = 0
    $b.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml($Hover)
    $b.FlatAppearance.MouseDownBackColor = [System.Drawing.ColorTranslator]::FromHtml($Back)
    $b.UseVisualStyleBackColor = $false
    $b.Cursor = [System.Windows.Forms.Cursors]::Hand
    return $b
}

function New-Combo {
    param([int]$X, [int]$Y, [int]$W, [int]$H = 28)
    $c = New-Object System.Windows.Forms.ComboBox
    $c.Location = New-Object System.Drawing.Point($X, $Y)
    $c.Size = New-Object System.Drawing.Size($W, $H)
    $c.DropDownStyle = [System.Windows.Forms.ComboBoxStyle]::DropDownList
    $c.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $c.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#1B202C')
    $c.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
    $c.Font = New-Object System.Drawing.Font('Segoe UI', 9.5)
    $c.DropDownHeight = 240
    $c.DrawMode = [System.Windows.Forms.DrawMode]::OwnerDrawFixed
    $c.ItemHeight = 22
    $c.Add_DrawItem({
        param($sender, $e)
        if ($e.Index -lt 0) { return }
        $isSel = (($e.State -band [System.Windows.Forms.DrawItemState]::Selected) -ne 0)
        $back = if ($isSel) { '#22C55E' } else { '#1B202C' }
        $fore = if ($isSel) { '#FFFFFF' } else { '#E8ECF4' }
        $brush = New-Object System.Drawing.SolidBrush ([System.Drawing.ColorTranslator]::FromHtml($back))
        $e.Graphics.FillRectangle($brush, $e.Bounds)
        $brush.Dispose()
        $rect = New-Object System.Drawing.Rectangle ($e.Bounds.X + 4), $e.Bounds.Y, ($e.Bounds.Width - 8), $e.Bounds.Height
        $flags = [System.Windows.Forms.TextFormatFlags]::VerticalCenter -bor [System.Windows.Forms.TextFormatFlags]::Left -bor [System.Windows.Forms.TextFormatFlags]::SingleLine
        [System.Windows.Forms.TextRenderer]::DrawText($e.Graphics, [string]$sender.Items[$e.Index], $sender.Font, $rect, [System.Drawing.ColorTranslator]::FromHtml($fore), $flags)
    })
    return $c
}

function New-Card {
    param([string]$Title, [int]$X, [int]$Y, [int]$W, [int]$H)
    $p = New-Panel -X $X -Y $Y -W $W -H $H
    $t = New-Label -Text $Title -X 16 -Y 10 -W ($W - 32) -H 22 -Size 8 -Color '#8A93A8' -Bold $true
    $p.Controls.Add($t)
    return $p
}

function Add-Row {
    param($Card, [string]$Key, [string]$Value, [int]$Y, [string]$ValueColor = '#E8ECF4')
    $k = New-Label -Text $Key   -X 16  -Y $Y -W 140 -H 22 -Size 8.5 -Color '#8A93A8'
    $v = New-Label -Text $Value -X 156 -Y $Y -W 156 -H 22 -Size 9   -Color $ValueColor -Align 'MiddleRight'
    $v.AutoEllipsis = $true
    $Card.Controls.Add($k)
    $Card.Controls.Add($v)
    return $v
}

function Set-Check {
    param([int]$Index, [string]$State, [string]$Text)
    $colors = @{ ok = '#3DDC97'; warn = '#FFC857'; err = '#FF6B6B' }
    $marks  = @{ ok = [char]0x2713; warn = '!'; err = [char]0x2717 }
    $lbl = $script:checkLabels[$Index]
    $lbl.Text = "$($marks[$State])   $(T $Text)"
    $lbl.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($colors[$State])
}

# ---------------------------------------------------------------- intro
# Intro estilo GTA/Vice City: atardecer, skyline, palmeras y logo con contorno.
# Por defecto el sonido se sintetiza en memoria. Una canción local opcional se
# lee desde intro-audio.txt o LARPCITY_INTRO_AUDIO, pero nunca se publica.

function Draw-TrackedText {
    param($G, [string]$Text, $Font, $Brush, [single]$CenterX, [single]$Y, [single]$Tracking = 2)
    $fmt = [System.Drawing.StringFormat]::GenericTypographic
    $widths = New-Object System.Collections.ArrayList
    $total = 0.0
    foreach ($ch in $Text.ToCharArray()) {
        $w = $G.MeasureString([string]$ch, $Font, 1000, $fmt).Width
        [void]$widths.Add($w)
        $total += $w + $Tracking
    }
    if ($widths.Count -gt 0) { $total -= $Tracking }
    $x = [single]($CenterX - $total / 2)
    for ($i = 0; $i -lt $Text.Length; $i++) {
        $G.DrawString([string]$Text[$i], $Font, $Brush, $x, $Y)
        $x += [single]($widths[$i] + $Tracking)
    }
    return $total
}

function Get-IntroMarkerValue {
    param([string]$FileName)
    $dirs = @($ScriptDir)
    if ($Root -and ($Root -ne $ScriptDir)) { $dirs += $Root }
    $values = New-Object System.Collections.ArrayList
    foreach ($dir in $dirs) {
        $marker = Join-Path $dir $FileName
        if (Test-Path -LiteralPath $marker -PathType Leaf) {
            try {
                foreach ($line in [System.IO.File]::ReadAllLines($marker)) {
                    $t = $line.Trim()
                    if ($t -and -not $t.StartsWith('#')) {
                        [void]$values.Add([pscustomobject]@{ Value = $t.Trim('"'); BaseDir = $dir })
                        break
                    }
                }
            } catch {}
        }
    }
    return $values
}

function Resolve-IntroLocalFile {
    param([System.Collections.ArrayList]$Entries)
    foreach ($entry in $Entries) {
        if (-not $entry.Value) { continue }
        $path = $entry.Value
        try {
            if (-not [System.IO.Path]::IsPathRooted($path)) { $path = Join-Path $entry.BaseDir $path }
            if (Test-Path -LiteralPath $path -PathType Leaf) { return (Resolve-Path -LiteralPath $path).Path }
        } catch {}
    }
    return ''
}

function Get-IntroAudioPath {
    # Canción local opcional para la intro animada (sin video):
    # intro-audio.txt junto al launcher o en la carpeta del juego, o
    # LARPCITY_INTRO_AUDIO. Nunca se publica ni se sube al repositorio.
    $entries = New-Object System.Collections.ArrayList
    $envAudio = [Environment]::GetEnvironmentVariable('LARPCITY_INTRO_AUDIO')
    if ($envAudio) { [void]$entries.Add([pscustomobject]@{ Value = $envAudio.Trim().Trim('"'); BaseDir = $ScriptDir }) }
    foreach ($entry in (Get-IntroMarkerValue -FileName 'intro-audio.txt')) { [void]$entries.Add($entry) }
    return (Resolve-IntroLocalFile -Entries $entries)
}

function Get-IntroVideoPath {
    # Video de la intro: LARPCITY_INTRO_VIDEO o intro-video.txt (junto al
    # launcher o en la carpeta del juego); si no hay, intro-video.mp4 local y,
    # por último, el MP4 público descargado una vez con verificación SHA-256.
    $entries = New-Object System.Collections.ArrayList
    $envVideo = [Environment]::GetEnvironmentVariable('LARPCITY_INTRO_VIDEO')
    if ($envVideo) { [void]$entries.Add([pscustomobject]@{ Value = $envVideo.Trim().Trim('"'); BaseDir = $ScriptDir }) }
    foreach ($entry in (Get-IntroMarkerValue -FileName 'intro-video.txt')) { [void]$entries.Add($entry) }
    $localVideo = Resolve-IntroLocalFile -Entries $entries
    if ($localVideo) { return $localVideo }

    $defaultVideo = Join-Path $ScriptDir 'intro-video.mp4'
    if (Test-Path -LiteralPath $defaultVideo -PathType Leaf) { return (Resolve-Path -LiteralPath $defaultVideo).Path }
    if ($Root -and ($Root -ne $ScriptDir)) {
        $rootVideo = Join-Path $Root 'intro-video.mp4'
        if (Test-Path -LiteralPath $rootVideo -PathType Leaf) { return (Resolve-Path -LiteralPath $rootVideo).Path }
    }

    $tempVideo = Join-Path ([System.IO.Path]::GetTempPath()) ('larpcity-intro-' + [Guid]::NewGuid().ToString('N') + '.mp4')
    try {
        try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}
        Invoke-WebRequest -UseBasicParsing -Uri $script:PublishedIntroVideoUrl -OutFile $tempVideo -TimeoutSec 30
        $downloadedHash = (Get-FileHash -LiteralPath $tempVideo -Algorithm SHA256).Hash.ToUpperInvariant()
        if ($downloadedHash -ne $script:PublishedIntroVideoSha256) { throw 'SHA-256 del video de intro no coincide.' }
        Move-Item -LiteralPath $tempVideo -Destination $defaultVideo -Force
        return (Resolve-Path -LiteralPath $defaultVideo).Path
    } catch {
        Remove-Item -LiteralPath $tempVideo -Force -ErrorAction SilentlyContinue
    }
    return ''
}

function Show-LauncherVideoIntro {
    param([string]$Path, [bool]$ConSonido = $true)
    if (-not $Path) { return $false }

    $form = $null
    $elementHost = $null
    $media = $null
    $videoRoot = $null
    $videoProgress = $null
    $videoPercent = $null
    $videoTip = $null
    $total = 20000
    if ($env:LARPCITY_INTRO_MS) {
        try {
            $ms = [int]$env:LARPCITY_INTRO_MS
            if ($ms -ge 500 -and $ms -le 20000) { $total = $ms }
        } catch {}
    }
    try {
        Add-Type -AssemblyName PresentationCore -ErrorAction Stop
        Add-Type -AssemblyName PresentationFramework -ErrorAction Stop
        Add-Type -AssemblyName WindowsBase -ErrorAction Stop
        Add-Type -AssemblyName WindowsFormsIntegration -ErrorAction Stop

        $form = New-Object System.Windows.Forms.Form
        $form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
        $form.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
        $form.ClientSize = New-Object System.Drawing.Size(900, 500)
        $form.BackColor = [System.Drawing.Color]::Black
        $form.ShowInTaskbar = $false
        $form.TopMost = $true
        $form.KeyPreview = $true
        $form.Cursor = [System.Windows.Forms.Cursors]::Hand

        $media = New-Object System.Windows.Controls.MediaElement
        $media.LoadedBehavior = [System.Windows.Controls.MediaState]::Manual
        $media.UnloadedBehavior = [System.Windows.Controls.MediaState]::Stop
        $media.Stretch = [System.Windows.Media.Stretch]::UniformToFill
        $media.IsMuted = -not $ConSonido
        $media.Volume = 0.45
        $media.Source = New-Object System.Uri($Path)
        $media.Add_MediaEnded({ $script:wsIntroVideoEnded = $true })
        $media.Add_MouseDown({ $script:wsIntroSkip = $true })
        $media.Add_KeyDown({ $script:wsIntroSkip = $true })

        $videoRoot = New-Object System.Windows.Controls.Grid
        $videoRoot.Background = [System.Windows.Media.Brushes]::Black
        [void]$videoRoot.Children.Add($media)

        $videoOverlay = New-Object System.Windows.Controls.Grid
        $videoOverlay.IsHitTestVisible = $false
        $videoBar = New-Object System.Windows.Controls.Border
        $videoBar.Height = 88
        $videoBar.VerticalAlignment = [System.Windows.VerticalAlignment]::Bottom
        $videoBar.HorizontalAlignment = [System.Windows.HorizontalAlignment]::Stretch
        $videoBar.Background = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(220, 7, 4, 9))

        $videoStack = New-Object System.Windows.Controls.StackPanel
        $videoStack.Margin = New-Object System.Windows.Thickness(26, 10, 26, 9)
        $videoHead = New-Object System.Windows.Controls.StackPanel
        $videoHead.Orientation = [System.Windows.Controls.Orientation]::Horizontal

        $videoLoading = New-Object System.Windows.Controls.TextBlock
        $videoLoading.Text = ((T 'CARGANDO') + ' INTRO')
        $videoLoading.Foreground = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(245, 255, 248, 252))
        $videoLoading.FontFamily = New-Object System.Windows.Media.FontFamily('Segoe UI')
        $videoLoading.FontSize = 12
        $videoLoading.FontWeight = [System.Windows.FontWeights]::Bold

        $videoPercent = New-Object System.Windows.Controls.TextBlock
        $videoPercent.Text = '0%'
        $videoPercent.Foreground = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(255, 255, 46, 136))
        $videoPercent.FontFamily = New-Object System.Windows.Media.FontFamily('Segoe UI')
        $videoPercent.FontSize = 11
        $videoPercent.FontWeight = [System.Windows.FontWeights]::Bold
        $videoPercent.Margin = New-Object System.Windows.Thickness(12, 0, 0, 0)
        [void]$videoHead.Children.Add($videoLoading)
        [void]$videoHead.Children.Add($videoPercent)

        $videoProgress = New-Object System.Windows.Controls.ProgressBar
        $videoProgress.Minimum = 0
        $videoProgress.Maximum = 100
        $videoProgress.Value = 0
        $videoProgress.Height = 4
        $videoProgress.Margin = New-Object System.Windows.Thickness(0, 7, 0, 6)
        $videoProgress.Background = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(150, 58, 16, 40))
        $videoProgress.Foreground = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(255, 255, 46, 136))

        $videoTip = New-Object System.Windows.Controls.TextBlock
        $videoTip.Foreground = New-Object System.Windows.Media.SolidColorBrush([System.Windows.Media.Color]::FromArgb(220, 245, 232, 240))
        $videoTip.FontFamily = New-Object System.Windows.Media.FontFamily('Segoe UI')
        $videoTip.FontSize = 10
        $videoTip.TextTrimming = [System.Windows.TextTrimming]::CharacterEllipsis
        $videoTip.Text = ((T 'CONSEJO: ') + (T 'F8 abre el menu de WorldSmith dentro del juego.'))

        [void]$videoStack.Children.Add($videoHead)
        [void]$videoStack.Children.Add($videoProgress)
        [void]$videoStack.Children.Add($videoTip)
        $videoBar.Child = $videoStack
        [void]$videoOverlay.Children.Add($videoBar)
        [void]$videoRoot.Children.Add($videoOverlay)

        $elementHost = New-Object System.Windows.Forms.Integration.ElementHost
        $elementHost.Dock = [System.Windows.Forms.DockStyle]::Fill
        $elementHost.BackColor = [System.Drawing.Color]::Black
        $elementHost.Child = $videoRoot
        $elementHost.Add_Click({ $script:wsIntroSkip = $true })
        $form.Controls.Add($elementHost)
        $form.Add_Click({ $script:wsIntroSkip = $true })
        $form.Add_KeyDown({ $script:wsIntroSkip = $true })
        $form.Add_FormClosed({ $script:wsIntroSkip = $true })

        $script:wsIntroSkip = $false
        $script:wsIntroVideoEnded = $false
        $form.Show()
        try {
            [void][LarpWin]::ShowWindow($form.Handle, 5)
            [void][LarpWin]::SetForegroundWindow($form.Handle)
        } catch {}
        $form.Activate()
        [System.Windows.Forms.Application]::DoEvents()
        $media.Play()

        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $videoTips = @(
            (T 'F8 abre el menu de WorldSmith dentro del juego.'),
            (T 'F6 ejecuta la opcion marcada en el menu.'),
            (T 'El vestuario nuevo esta en Clothes y en Tactical.')
        )
        while (-not $form.IsDisposed) {
            if ($script:wsIntroSkip -or $script:wsIntroVideoEnded) { break }
            $elapsed = $sw.Elapsed.TotalMilliseconds
            if ($elapsed -ge $total) { break }
            $progress = [Math]::Min(100.0, [Math]::Max(0.0, ($elapsed / $total) * 100.0))
            $videoProgress.Value = $progress
            $videoPercent.Text = ('{0}%' -f [int][Math]::Round($progress))
            $tipIndex = [int]([Math]::Floor($elapsed / 5000)) % $videoTips.Count
            $videoTip.Text = ((T 'CONSEJO: ') + $videoTips[$tipIndex])
            $form.Refresh()
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 15
        }
        return $true
    } catch {
        try {
            [System.IO.File]::WriteAllText(
                (Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-intro-video.txt'),
                (($_ | Out-String) + "`n" + $_.ScriptStackTrace))
        } catch {}
        return $false
    } finally {
        try { if ($media) { $media.Stop() } } catch {}
        try { if ($media) { $media.Close() } } catch {}
        try { if ($form -and -not $form.IsDisposed) { $form.Close() } } catch {}
        try { if ($elementHost) { $elementHost.Dispose() } } catch {}
        try { if ($form) { $form.Dispose() } } catch {}
        $videoRoot = $null
        $videoProgress = $null
        $videoPercent = $null
        $videoTip = $null
        $script:wsIntroVideoEnded = $false
    }
}

function Show-LauncherIntro {
    param([bool]$ConSonido = $true)
    if ($env:LARPCITY_INTRO_SONIDO -eq '0') { $ConSonido = $false }
    $introVideoPath = Get-IntroVideoPath
    if ($introVideoPath) {
        if (Show-LauncherVideoIntro -Path $introVideoPath -ConSonido:$ConSonido) { return }
    }

    $W = 900
    $H = 500
    $pink = [System.Drawing.Color]::FromArgb(255, 255, 46, 136)
    $ink  = [System.Drawing.Color]::FromArgb(255, 7, 4, 9)

    $fonts = @{
        kicker = New-Object System.Drawing.Font('Segoe UI', [single]9, [System.Drawing.FontStyle]::Bold)
        sub    = New-Object System.Drawing.Font('Segoe UI', [single]11, [System.Drawing.FontStyle]::Bold)
        small  = New-Object System.Drawing.Font('Segoe UI', [single]8)
        tiny   = New-Object System.Drawing.Font('Segoe UI', [single]7.5)
        load   = New-Object System.Drawing.Font('Segoe UI', [single]9.5, [System.Drawing.FontStyle]::Bold)
        tip    = New-Object System.Drawing.Font('Segoe UI', [single]8.5)
        tipB   = New-Object System.Drawing.Font('Segoe UI', [single]8.5, [System.Drawing.FontStyle]::Bold)
    }

    # --- fondo cacheado: atardecer, sol, ciudad, palmeras ---
    $bg = New-Object System.Drawing.Bitmap($W, $H)
    $gb = [System.Drawing.Graphics]::FromImage($bg)
    $gb.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias

    $skyRect = New-Object System.Drawing.Rectangle(0, 0, $W, $H)
    $sky = New-Object System.Drawing.Drawing2D.LinearGradientBrush($skyRect, ([System.Drawing.Color]::FromArgb(255, 18, 8, 31)), ([System.Drawing.Color]::FromArgb(255, 255, 180, 100)), 90)
    $blend = New-Object System.Drawing.Drawing2D.ColorBlend(5)
    $blend.Colors = [System.Drawing.Color[]]@(
        [System.Drawing.Color]::FromArgb(255, 18, 8, 31),
        [System.Drawing.Color]::FromArgb(255, 74, 16, 70),
        [System.Drawing.Color]::FromArgb(255, 190, 30, 100),
        [System.Drawing.Color]::FromArgb(255, 255, 80, 90),
        [System.Drawing.Color]::FromArgb(255, 255, 180, 100))
    $blend.Positions = [single[]]@(0.0, 0.45, 0.68, 0.84, 1.0)
    $sky.InterpolationColors = $blend
    $gb.FillRectangle($sky, $skyRect)
    $sky.Dispose()

    # nubes suaves
    $cloudBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(16, 255, 220, 235))
    foreach ($cl in @(@(80, 92, 210, 11), @(620, 70, 240, 9), @(250, 150, 190, 8), @(700, 165, 170, 7), @(410, 120, 250, 6))) {
        $gb.FillEllipse($cloudBrush, $cl[0], $cl[1], $cl[2], $cl[3])
    }
    $cloudBrush.Dispose()

    # sol con bandas
    $sunRect = New-Object System.Drawing.RectangleF(345, 185, 210, 210)
    $sunBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush($sunRect, ([System.Drawing.Color]::FromArgb(255, 255, 239, 180)), ([System.Drawing.Color]::FromArgb(255, 255, 46, 136)), 90)
    $sunPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    $sunPath.AddEllipse($sunRect)
    $bandPath = New-Object System.Drawing.Drawing2D.GraphicsPath
    for ($i = 0; $i -lt 7; $i++) {
        $by = 302 + $i * 14
        $bh = 3 + $i * 1.4
        $bandPath.AddRectangle((New-Object System.Drawing.RectangleF(0, $by, $W, $bh)))
    }
    $sunRegion = New-Object System.Drawing.Region($sunPath)
    $sunRegion.Exclude($bandPath)
    $gb.SetClip($sunRegion, [System.Drawing.Drawing2D.CombineMode]::Replace)
    $gb.FillRectangle($sunBrush, $sunRect)
    $gb.ResetClip()
    $sunRegion.Dispose()
    $bandPath.Dispose()
    $sunPath.Dispose()
    $sunBrush.Dispose()

    # ciudad: capa trasera y capa delantera con ventanas
    $rnd = New-Object System.Random(73)
    $backBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 42, 16, 52))
    $aPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 42, 16, 52), 2)
    $bx = -20
    while ($bx -lt ($W + 20)) {
        $bw = $rnd.Next(34, 78)
        $bh = $rnd.Next(72, 152)
        $gb.FillRectangle($backBrush, $bx, ($H - $bh), $bw, $bh)
        if ($rnd.Next(0, 4) -eq 0) {
            $gb.DrawLine($aPen, [single]($bx + $bw / 2), [single]($H - $bh), [single]($bx + $bw / 2), [single]($H - $bh - 20))
        }
        $bx += $bw + $rnd.Next(4, 14)
    }
    $aPen.Dispose()
    $backBrush.Dispose()

    $frontBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 11, 7, 20))
    $warmBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(235, 255, 196, 107))
    $cyanBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(215, 124, 224, 255))
    $fx = -30
    while ($fx -lt ($W + 30)) {
        $fw = $rnd.Next(46, 96)
        $fh = $rnd.Next(58, 124)
        $top = $H - $fh
        $gb.FillRectangle($frontBrush, $fx, $top, $fw, $fh)
        for ($wy = $top + 12; $wy -lt ($H - 12); $wy += 12) {
            for ($wx = $fx + 8; $wx -lt ($fx + $fw - 8); $wx += 10) {
                if ($rnd.Next(0, 100) -lt 32) {
                    $wb = if ($rnd.Next(0, 5) -eq 0) { $cyanBrush } else { $warmBrush }
                    $gb.FillRectangle($wb, $wx, $wy, 3, 4)
                }
            }
        }
        $fx += $fw + $rnd.Next(6, 18)
    }
    $frontBrush.Dispose()
    $warmBrush.Dispose()
    $cyanBrush.Dispose()

    # palmeras
    $palm = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 7, 4, 9), [single]11)
    $palm.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $palm.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
    $frond = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 7, 4, 9), [single]6)
    $frond.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
    $frond.EndCap = [System.Drawing.Drawing2D.LineCap]::Round

    $trunk = New-Object System.Drawing.Drawing2D.GraphicsPath
    $trunk.AddBezier(72, 500, 82, 420, 72, 330, 58, 252)
    $gb.DrawPath($palm, $trunk)
    $trunk.Dispose()
    foreach ($deg in @(-168, -142, -116, -92, -66, -40, -14, 12)) {
        $rad = $deg * [Math]::PI / 180
        $ex = 58 + [Math]::Cos($rad) * 104
        $ey = 252 + [Math]::Sin($rad) * 52 + 34
        $cx = 58 + [Math]::Cos($rad) * 48
        $cy = 252 + [Math]::Sin($rad) * 20 - 14
        $gb.DrawBezier($frond, 58, 252, $cx, $cy, (58 + ($ex - 58) * 0.72), ($ey + 12), $ex, $ey)
    }
    $dotBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 7, 4, 9))
    $gb.FillEllipse($dotBrush, 54, 246, 7, 7)
    $dotBrush.Dispose()

    $trunk = New-Object System.Drawing.Drawing2D.GraphicsPath
    $trunk.AddBezier(842, 500, 832, 420, 846, 340, 858, 276)
    $gb.DrawPath($palm, $trunk)
    $trunk.Dispose()
    foreach ($deg in @(168, 142, 116, 92, 66, 40, 14, -12)) {
        $rad = $deg * [Math]::PI / 180
        $ex = 858 + [Math]::Cos($rad) * 100
        $ey = 276 + [Math]::Sin($rad) * 50 + 34
        $cx = 858 + [Math]::Cos($rad) * 46
        $cy = 276 + [Math]::Sin($rad) * 19 - 14
        $gb.DrawBezier($frond, 858, 276, $cx, $cy, (858 + ($ex - 858) * 0.72), ($ey + 12), $ex, $ey)
    }
    $dotBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 7, 4, 9))
    $gb.FillEllipse($dotBrush, 854, 270, 7, 7)
    $dotBrush.Dispose()
    $palm.Dispose()
    $frond.Dispose()

    # Noche neon: horizonte oscuro y carretera de perspectiva.
    $night = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(115, 3, 8, 24))
    $gb.FillRectangle($night, 0, 34, $W, 374)
    $night.Dispose()
    $road = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(235, 4, 10, 19))
    $gb.FillRectangle($road, 0, 360, $W, 48)
    $road.Dispose()
    $grid = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(65, 46, 230, 213), [single]1)
    foreach ($gx in @(-600, -300, 0, 300, 600, 900, 1200, 1500)) {
        $gb.DrawLine($grid, [single]450, [single]350, [single]$gx, [single]408)
    }
    foreach ($gy in @(365, 375, 389, 407)) { $gb.DrawLine($grid, 0, $gy, $W, $gy) }
    $grid.Dispose()
    # scanlines suaves
    $scan = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(7, 0, 0, 0), 1)
    for ($y = 0; $y -lt $H; $y += 3) { $gb.DrawLine($scan, 0, $y, $W, $y) }
    $scan.Dispose()
    $gb.Dispose()

    # --- logo GTA: Impact inclinado, contorno negro y relleno claro ---
    $logoFamily = New-Object System.Drawing.FontFamily('Impact')
    $fmtLogo = New-Object System.Drawing.StringFormat
    $fmtLogo.Alignment = [System.Drawing.StringAlignment]::Center
    $fmtLogo.LineAlignment = [System.Drawing.StringAlignment]::Center
    $logo = New-Object System.Drawing.Drawing2D.GraphicsPath
    $logo.AddString('GTA 6', $logoFamily, 0, [single]112, (New-Object System.Drawing.PointF(0, 0)), $fmtLogo)
    $logo.AddString('X VODKA', $logoFamily, 0, [single]54, (New-Object System.Drawing.PointF(0, 93)), $fmtLogo)
    $logoFamily.Dispose()
    $shear = New-Object System.Drawing.Drawing2D.Matrix
    $shear.Shear([single]-0.10, 0)
    $logo.Transform($shear)
    $shear.Dispose()
    $lb = $logo.GetBounds()
    $lm = New-Object System.Drawing.Drawing2D.Matrix
    $lm.Translate([single]($W / 2 - ($lb.X + $lb.Width / 2)), [single](210 - ($lb.Y + $lb.Height / 2)))
    $logo.Transform($lm)
    $lm.Dispose()
    $logoBounds = $logo.GetBounds()

    $sfCenter = New-Object System.Drawing.StringFormat
    $sfCenter.Alignment = [System.Drawing.StringAlignment]::Center
    $sfCenter.LineAlignment = [System.Drawing.StringAlignment]::Center
    $sfRight = New-Object System.Drawing.StringFormat
    $sfRight.Alignment = [System.Drawing.StringAlignment]::Far
    $sfRight.LineAlignment = [System.Drawing.StringAlignment]::Center

    $tips = @(
        (T 'F8 abre el menu de WorldSmith dentro del juego.'),
        (T 'F6 ejecuta la opcion marcada en el menu.'),
        (T 'El vestuario nuevo esta en Clothes y en Tactical.')
    )

    $script:wsIntroFonts = $fonts
    $script:wsIntroBg = $bg
    $script:wsIntroLogo = $logo
    $script:wsIntroLogoBounds = $logoBounds
    $script:wsIntroCenter = $sfCenter
    $script:wsIntroRight = $sfRight
    $script:wsIntroTips = $tips
    $script:wsIntroW = $W
    $script:wsIntroH = $H
    $script:wsIntroSkip = $false
    # Duracion de la intro. La barra de carga se reparte en este tiempo.
    $script:wsIntroTotal = 4500
    $introAudioPath = if ($ConSonido) { Get-IntroAudioPath } else { '' }
    if ($introAudioPath) { $script:wsIntroTotal = 20000 }
    if ($env:LARPCITY_INTRO_MS) {
        try {
            $ms = [int]$env:LARPCITY_INTRO_MS
            if ($ms -ge 500 -and $ms -le 20000) { $script:wsIntroTotal = $ms }
        } catch {}
    }

    # --- sonido de arranque sintetizado (2,9 s, mono 44,1 kHz) ---
    $script:wsIntroSound = $null
    $script:wsIntroSoundStream = $null
    $script:wsIntroAudio = $null
    if ($ConSonido) {
        try {
            if ($introAudioPath) {
                Add-Type -AssemblyName PresentationCore -ErrorAction Stop
                $audio = New-Object System.Windows.Media.MediaPlayer
                $audio.Volume = 0.45
                $audio.Open((New-Object System.Uri($introAudioPath)))
                $audio.Play()
                $script:wsIntroAudio = $audio
            } elseif (-not ('LarpIntroTone' -as [type])) {
                Add-Type -TypeDefinition @'
using System;
using System.IO;
using System.Text;

public static class LarpIntroTone
{
    public static byte[] Wav()
    {
        const int rate = 44100;
        const double dur = 2.9;
        int n = (int)(rate * dur);
        double[] b = new double[n];
        Random rnd = new Random(2026);
        double lp = 0.0;

        for (int i = 0; i < n; i++)
        {
            double t = (double)i / rate;

            if (t < 0.66)
            {
                double p = Math.Min(1.0, t / 0.64);
                double cutoff = 160.0 + 6200.0 * p * p;
                double a = Math.Exp(-2.0 * Math.PI * cutoff / rate);
                double white = rnd.NextDouble() * 2.0 - 1.0;
                lp = (1.0 - a) * white + a * lp;
                b[i] += lp * 0.20 * p * p;
                b[i] += Math.Sin(2.0 * Math.PI * (40.0 + 25.0 * p) * t) * 0.16 * p;
            }

            double dt = t - 0.66;
            if (dt >= 0.0)
            {
                double kEnv = Math.Exp(-dt * 13.0);
                double kFreq = 36.0 + 110.0 * Math.Exp(-dt * 10.0);
                b[i] += Math.Sin(2.0 * Math.PI * kFreq * dt) * 0.52 * kEnv;

                double padEnv = (1.0 - Math.Exp(-dt * 60.0)) * Math.Exp(-dt * 1.05);
                double[] f = { 110.0, 130.81, 164.81, 220.0, 261.63 };
                double[] a = { 0.16, 0.10, 0.09, 0.06, 0.04 };
                for (int j = 0; j < f.Length; j++)
                {
                    double ph = 2.0 * Math.PI * f[j] * dt;
                    b[i] += (Math.Sin(ph) + 0.18 * Math.Sin(2.0 * ph)) * a[j] * padEnv;
                }

                if (dt < 0.10)
                    b[i] += (rnd.NextDouble() * 2.0 - 1.0) * 0.09 * (1.0 - dt / 0.10);

                double st = dt - 0.45;
                if (st > 0.0)
                {
                    double se = (1.0 - Math.Exp(-st * 35.0)) * Math.Exp(-st * 2.0);
                    b[i] += (Math.Sin(2.0 * Math.PI * 1318.51 * st) + 0.4 * Math.Sin(2.0 * Math.PI * 1760.0 * st)) * 0.030 * se;
                }
            }
        }

        double peak = 0.0;
        for (int i = 0; i < n; i++)
        {
            double t = (double)i / rate;
            double env = 1.0;
            if (t < 0.03) env = t / 0.03;
            if (t > dur - 0.5) env = Math.Max(0.0, 1.0 - (t - (dur - 0.5)) / 0.5);
            b[i] *= env;
            double v = Math.Abs(b[i]);
            if (v > peak) peak = v;
        }
        double gain = peak > 0.0 ? 0.58 / peak : 1.0;

        MemoryStream ms = new MemoryStream();
        BinaryWriter w = new BinaryWriter(ms);
        w.Write(Encoding.ASCII.GetBytes("RIFF"));
        w.Write(36 + n * 2);
        w.Write(Encoding.ASCII.GetBytes("WAVE"));
        w.Write(Encoding.ASCII.GetBytes("fmt "));
        w.Write(16);
        w.Write((short)1);
        w.Write((short)1);
        w.Write(rate);
        w.Write(rate * 2);
        w.Write((short)2);
        w.Write((short)16);
        w.Write(Encoding.ASCII.GetBytes("data"));
        w.Write(n * 2);
        for (int i = 0; i < n; i++)
        {
            double s = Math.Tanh(b[i] * gain);
            w.Write((short)(s * 32000.0));
        }
        w.Flush();
        byte[] data = ms.ToArray();
        w.Dispose();
        ms.Dispose();
        return data;
    }
}
'@
            }
            if (-not $introAudioPath) {
                $bytes = [LarpIntroTone]::Wav()
                $stream = New-Object System.IO.MemoryStream
                $stream.Write($bytes, 0, $bytes.Length)
                $stream.Position = 0
                $player = New-Object System.Media.SoundPlayer($stream)
                $player.Play()
                $script:wsIntroSound = $player
                $script:wsIntroSoundStream = $stream
            }
        } catch {
            try { if ($script:wsIntroAudio) { $script:wsIntroAudio.Close() } } catch {}
            $script:wsIntroSound = $null
            $script:wsIntroSoundStream = $null
            $script:wsIntroAudio = $null
        }
    }

    $intro = New-Object System.Windows.Forms.Form
    $intro.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
    $intro.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
    $intro.ClientSize = New-Object System.Drawing.Size($W, $H)
    $intro.BackColor = [System.Drawing.Color]::FromArgb(255, 7, 4, 9)
    $intro.ShowInTaskbar = $false
    $intro.TopMost = $true
    $intro.KeyPreview = $true
    $intro.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $intro.Cursor = [System.Windows.Forms.Cursors]::Hand
    try {
        # Doble buffer: evita que se vea el borrado del fondo entre frames.
        $dbFlags = [System.Reflection.BindingFlags]::Instance -bor [System.Reflection.BindingFlags]::NonPublic
        $dbProp = $intro.GetType().GetProperty('DoubleBuffered', $dbFlags)
        if ($dbProp) { $dbProp.SetValue($intro, $true, $null) }
    } catch {}


    $intro.Add_Click({ $script:wsIntroSkip = $true })
    $intro.Add_KeyDown({ $script:wsIntroSkip = $true })

    $intro.Add_Paint({
        param($sender, $e)
        try {
            $g = $e.Graphics
            $g.DrawImageUnscaled($script:wsIntroBg, 0, 0)
            $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
            $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
            $fonts = $script:wsIntroFonts
            $W = $script:wsIntroW
            $H = $script:wsIntroH
            $t = $script:wsIntroSw.Elapsed.TotalMilliseconds
            $total = $script:wsIntroTotal
            # Estelas de luz con movimiento continuo y sin destellos.
            $light = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(55, 60, 240, 220), [single]2)
            for ($li = 0; $li -lt 9; $li++) {
                $lx = [single]((($li * 137 + $t * 0.075) % 1100) - 100)
                $ly = [single](65 + ($li * 47 % 285))
                $g.DrawLine($light, $lx, $ly, [single]($lx + 45), [single]($ly - 12))
            }
            $light.Dispose()

            $white  = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(245, 255, 248, 252))
            $cream  = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(235, 255, 226, 236))
            $dim    = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(210, 210, 178, 195))
            $dimmer = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(150, 138, 112, 128))
            $pinkBr = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 255, 46, 136))

            # barras de cine
            $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 7, 4, 9))), 0, 0, $W, 34)
            $g.FillRectangle((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 7, 4, 9))), 0, ($H - 92), $W, 92)
            $g.DrawLine((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 58, 16, 40), 1)), 0, 34, $W, 34)
            $g.DrawLine((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255, 58, 16, 40), 1)), 0, ($H - 92), $W, ($H - 92))

            # cabecera
            $g.FillEllipse($pinkBr, 30, 13, 5, 5)
            $g.DrawString('VODKA/LARP', $fonts.small, $white, [single]40, [single]11)
            $g.DrawString('GTA 6 X VODKA', $fonts.small, $dim, (New-Object System.Drawing.RectangleF(500, 8, 370, 18)), $script:wsIntroRight)

            # logo
            $reveal = [Math]::Min(1.0, [Math]::Max(0.0, ($t - 280) / 440))
            $ease = 1 - [Math]::Pow(1 - $reveal, 3)
            $alpha = [int](255 * $ease)
            $rise = [single]((1 - $ease) * 46)
            if ($alpha -gt 0) {
                $g.TranslateTransform(0, $rise)
                $halo = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb([int]($alpha * 0.22), 42, 245, 215), [single]22)
                $halo.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
                $g.DrawPath($halo, $script:wsIntroLogo)
                $halo.Dispose()
                $outline = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb($alpha, 5, 3, 7), [single]15)
                $outline.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
                $g.DrawPath($outline, $script:wsIntroLogo)
                $outline.Dispose()

                $logoBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                    $script:wsIntroLogoBounds,
                    ([System.Drawing.Color]::FromArgb($alpha, 255, 255, 255)),
                        ([System.Drawing.Color]::FromArgb($alpha, 104, 255, 215)),
                    90)
                $g.FillPath($logoBrush, $script:wsIntroLogo)
                $logoBrush.Dispose()

                $shineT = ($t - 1000) / 650
                if ($shineT -gt 0 -and $shineT -lt 1) {
                    $g.SetClip($script:wsIntroLogo)
                    $sx = [single](-260 + $shineT * ($W + 520))
                    $shineRect = New-Object System.Drawing.RectangleF($sx, 120, 190, 240)
                    $shine = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
                        $shineRect,
                        ([System.Drawing.Color]::FromArgb(0, 255, 255, 255)),
                        ([System.Drawing.Color]::FromArgb(0, 255, 255, 255)),
                        0)
                    $cb = New-Object System.Drawing.Drawing2D.ColorBlend(3)
                    $cb.Colors = [System.Drawing.Color[]]@(
                        [System.Drawing.Color]::FromArgb(0, 255, 255, 255),
                        [System.Drawing.Color]::FromArgb(95, 255, 255, 255),
                        [System.Drawing.Color]::FromArgb(0, 255, 255, 255))
                    $cb.Positions = [single[]]@(0.0, 0.5, 1.0)
                    $shine.InterpolationColors = $cb
                    $g.FillRectangle($shine, $shineRect)
                    $shine.Dispose()
                    $g.ResetClip()
                }
                $g.ResetTransform()
            }

            # presentacion
            $kickA = [int]([Math]::Min(255, [Math]::Max(0, ($t - 500) / 300 * 255)))
            if ($kickA -gt 0) {
                $kb = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($kickA, 255, 226, 236))
                Draw-TrackedText -G $g -Text 'VODKA/LARP' -Font $fonts.kicker -Brush $kb -CenterX ($W / 2) -Y 93 -Tracking 6 | Out-Null
                $kb.Dispose()
            }

            $subA = [int]([Math]::Min(255, [Math]::Max(0, ($t - 640) / 300 * 255)))
            if ($subA -gt 0) {
                $subShadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb([int]($subA * 0.9), 0, 0, 0))
                foreach ($so in @(@(2, 1), @(1, 2), @(2, 2))) {
                    Draw-TrackedText -G $g -Text 'GTA 6 X VODKA' -Font $fonts.sub -Brush $subShadow -CenterX ($W / 2 + $so[0]) -Y (304 + $so[1]) -Tracking 4.5 | Out-Null
                }
                $subBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($subA, 255, 245, 250))
                $subW = Draw-TrackedText -G $g -Text 'GTA 6 X VODKA' -Font $fonts.sub -Brush $subBrush -CenterX ($W / 2) -Y 304 -Tracking 4.5
                $linePen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb([int]($subA * 0.75), 255, 120, 175), 1)
                $g.DrawLine($linePen, [single](($W / 2) - ($subW / 2) - 46), 315, [single](($W / 2) - ($subW / 2) - 12), 315)
                $g.DrawLine($linePen, [single](($W / 2) + ($subW / 2) + 12), 315, [single](($W / 2) + ($subW / 2) + 46), 315)
                $linePen.Dispose()
                $subBrush.Dispose()
                $subShadow.Dispose()
                $byA = [int]([Math]::Min(235, [Math]::Max(0, ($t - 760) / 300 * 235)))
                if ($byA -gt 0) {
                    $byBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($byA, 255, 182, 208))
                    $byShadow = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb([int]($byA * 0.9), 0, 0, 0))
                    foreach ($bo in @(@(2, 1), @(1, 2), @(2, 2))) {
                        Draw-TrackedText -G $g -Text (T 'BY EMILIO C.') -Font $fonts.tipB -Brush $byShadow -CenterX ($W / 2 + $bo[0]) -Y (330 + $bo[1]) -Tracking 3 | Out-Null
                    }
                    Draw-TrackedText -G $g -Text (T 'BY EMILIO C.') -Font $fonts.tipB -Brush $byBrush -CenterX ($W / 2) -Y 330 -Tracking 3 | Out-Null
                    $byShadow.Dispose()
                    $byBrush.Dispose()
                }
            }

            # barra inferior
            $barA = [int]([Math]::Min(255, [Math]::Max(0, ($t - 420) / 300 * 255)))
            if ($barA -gt 0) {
                # cargando
                $loadBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($barA, 245, 232, 240))
                $cw = Draw-TrackedText -G $g -Text (T 'CARGANDO') -Font $fonts.load -Brush $loadBrush -CenterX 112 -Y 420 -Tracking 2.0
                $dots = @('', '.', '..', '...')[[int](($t / 320) % 4)]
                if ($dots) {
                    $g.DrawString($dots, $fonts.load, $loadBrush, [single](112 + $cw / 2 + 4), [single]420)
                }
                $loadBrush.Dispose()

                $trackPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb([int]($barA * 0.65), 66, 26, 50), 1)
                $g.DrawLine($trackPen, 40, 450, 270, 450)
                $trackPen.Dispose()
                $pStart = 320.0
                $pEnd = [Math]::Max(1200.0, $total - 420.0)
                $prog = [Math]::Min(1.0, [Math]::Max(0.0, ($t - $pStart) / ($pEnd - $pStart)))
                $prog = 1 - [Math]::Pow(1 - $prog, 2)
                $fillPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb($barA, 255, 46, 136), 2)
                $g.DrawLine($fillPen, 40, 450, [single](40 + 230 * $prog), 450)
                $fillPen.Dispose()
                $smallBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb([int]($barA * 0.7), 160, 126, 146))
                $g.DrawString((T 'WORLDSMITH · F8 / F6'), $fonts.tiny, $smallBrush, [single]40, [single]460)
                $g.DrawString(("{0}%" -f [int][Math]::Round($prog * 100)), $fonts.tiny, $smallBrush, (New-Object System.Drawing.RectangleF(240, 458, 40, 16)), $script:wsIntroRight)
                $smallBrush.Dispose()

                # consejo rotatorio
                $tipStart = 820.0
                $tipIdx = [Math]::Min($script:wsIntroTips.Count - 1, [int][Math]::Floor([Math]::Max(0.0, ($t - $tipStart)) / 760))
                $tipLocal = $t - ($tipStart + $tipIdx * 760)
                $tipA = [Math]::Min(1.0, [Math]::Max(0.0, $tipLocal / 180))
                if ($tipIdx -lt ($script:wsIntroTips.Count - 1)) {
                    $tipA = $tipA * [Math]::Min(1.0, [Math]::Max(0.0, (760 - $tipLocal) / 160))
                }
                if ($tipA -gt 0) {
                    $ta = [int]($tipA * $barA)
                    $prefix = (T 'CONSEJO: ')
                    $tipText = $script:wsIntroTips[$tipIdx]
                    $pf = $g.MeasureString($prefix, $fonts.tipB, 1000, [System.Drawing.StringFormat]::GenericTypographic).Width
                    $tf = $g.MeasureString($tipText, $fonts.tip, 1000, [System.Drawing.StringFormat]::GenericTypographic).Width
                    $tx = [single](520 - (($pf + $tf) / 2))
                    $pBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($ta, 255, 46, 136))
                    $tBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($ta, 245, 232, 240))
                    $g.DrawString($prefix, $fonts.tipB, $pBrush, $tx, [single]420)
                    $g.DrawString($tipText, $fonts.tip, $tBrush, [single]($tx + $pf), [single]420)
                    $pBrush.Dispose()
                    $tBrush.Dispose()
                }

                # version y salto
                $g.DrawString("v$($script:LauncherVersion)", $fonts.small, $dim, (New-Object System.Drawing.RectangleF(790, 412, 80, 16)), $script:wsIntroRight)
                $skipA = [int]([Math]::Min(170, [Math]::Max(0, ($t - 1100) / 400 * 170)))
                if ($skipA -gt 0) {
                    $sk = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb($skipA, 190, 150, 170))
                    $g.DrawString((T 'CLIC / SHIFT PARA SALTAR'), $fonts.tiny, $sk, (New-Object System.Drawing.RectangleF(640, 458, 220, 16)), $script:wsIntroRight)
                    $sk.Dispose()
                }
            }

            # Fundido global dibujado dentro del frame. Evita animar la
            # opacidad de la ventana, que en algunas GPUs produce destellos.
            $fadeSpan = 260.0
            $fade = 1.0
            if ($t -lt $fadeSpan) {
                $fade = $t / $fadeSpan
            } elseif ($t -gt ($total - $fadeSpan)) {
                $fade = [Math]::Max(0.0, ($total - $t) / $fadeSpan)
            }
            if ($fade -lt 0.999) {
                $veil = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb([int]((1.0 - $fade) * 255), 7, 4, 9))
                $g.FillRectangle($veil, 0, 0, $W, $H)
                $veil.Dispose()
            }

            $white.Dispose()
            $cream.Dispose()
            $dim.Dispose()
            $dimmer.Dispose()
            $pinkBr.Dispose()
        } catch {
            try { [System.IO.File]::WriteAllText((Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-intro-paint.txt'), (($_ | Out-String) + "`n" + $_.ScriptStackTrace)) } catch {}
        }
    })

    try {
        $script:wsIntroSw = [System.Diagnostics.Stopwatch]::StartNew()
        $intro.Show()
        try {
            [void][LarpWin]::ShowWindow($intro.Handle, 5)
            [void][LarpWin]::SetForegroundWindow($intro.Handle)
        } catch {}
        $intro.Activate()
        while (-not $intro.IsDisposed) {
            $t = $script:wsIntroSw.Elapsed.TotalMilliseconds
            if ($script:wsIntroSkip) { break }
            if ($t -ge $script:wsIntroTotal) { break }
            $intro.Refresh()
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 15
        }
        if ($script:wsIntroSkip) {
            try { $script:wsIntroSound.Stop() } catch {}
            try { $script:wsIntroAudio.Stop(); $script:wsIntroAudio.Close() } catch {}
        }
    } finally {
        try { if (-not $intro.IsDisposed) { $intro.Close() } } catch {}
        try { $intro.Dispose() } catch {}
        try { if ($script:wsIntroSound) { $script:wsIntroSound.Stop() } } catch {}
        try { if ($script:wsIntroSound) { $script:wsIntroSound.Dispose() } } catch {}
        try { if ($script:wsIntroSoundStream) { $script:wsIntroSoundStream.Dispose() } } catch {}
        try { if ($script:wsIntroAudio) { $script:wsIntroAudio.Stop(); $script:wsIntroAudio.Close() } } catch {}
        try { $script:wsIntroLogo.Dispose() } catch {}
        try { $script:wsIntroCenter.Dispose() } catch {}
        try { $script:wsIntroRight.Dispose() } catch {}
        try { $script:wsIntroBg.Dispose() } catch {}
        try {
            foreach ($f in $script:wsIntroFonts.Values) { $f.Dispose() }
        } catch {}
        $script:wsIntroLogo = $null
        $script:wsIntroBg = $null
        $script:wsIntroFonts = $null
        $script:wsIntroSw = $null
        $script:wsIntroSound = $null
        $script:wsIntroSoundStream = $null
        $script:wsIntroAudio = $null
    }
}


# ---------------------------------------------------------------- window

function New-ShellNav {
    param([string]$Text, [int]$Y, [string]$Key)
    $b = New-Button -Text $Text -X 16 -Y $Y -W 208 -H 40 -Back '#0F0F0F' -Fore '#B4B4B4' -Size 10.5 -Hover '#1B1B1B'
    $b.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
    $b.Padding = New-Object System.Windows.Forms.Padding(16, 0, 0, 0)
    $b.Tag = $Key
    return $b
}

function New-ShellCard {
    param([string]$Title, [int]$X, [int]$Y, [int]$W, [int]$H, [switch]$Hero)
    $p = New-Panel -X $X -Y $Y -W $W -H $H -Back '#151515' -Surface -Hero:$Hero
    $titleSize = if ($Hero) { 14 } else { 9 }
    $titleColor = if ($Hero) { '#E2FFEF' } else { '#9BAFA5' }
    $p.Controls.Add((New-Label -Text $Title -X 16 -Y 10 -W ($W - 32) -H 26 -Size $titleSize -Color $titleColor -Bold $true))
    return $p
}

function Add-ShellRow {
    param(
        $Card, [string]$Key, [string]$Value, [int]$Y,
        [int]$KeyW = 150, [int]$ValueW = 134, [string]$ValueColor = '#F0F0F0'
    )
    $k = New-Label -Text $Key -X 16 -Y $Y -W $KeyW -H 24 -Size 10.5 -Color '#A8A8A8'
    $v = New-Label -Text $Value -X (16 + $KeyW) -Y $Y -W $ValueW -H 24 -Size 10.5 -Color $ValueColor -Align 'MiddleRight'
    $v.AutoEllipsis = $true
    $Card.Controls.Add($k)
    $Card.Controls.Add($v)
    return $v
}

function New-ShellPage {
    param([string]$Key)
    $p = New-Panel -X 0 -Y 0 -W 940 -H 594 -Back '#0B0B0B'
    $p.Visible = $false
    $script:pageHost.Controls.Add($p)
    $script:shellPages[$Key] = $p
    return $p
}

function Set-ShellPage {
    param([string]$Key)
    if (-not $script:shellPages.ContainsKey($Key)) { return }
    $previous = $script:shellCurrentPage
    if ($script:pageMotionTimer) { $script:pageMotionTimer.Stop() }
    if ($script:pageMotionPanel -and -not $script:pageMotionPanel.IsDisposed) {
        $script:pageMotionPanel.Left = 0
    }
    $animate = ($previous -and $previous -ne $Key -and $script:pageHost.Visible -and
        -not [System.Windows.Forms.SystemInformation]::TerminalServerSession)
    $indicatorStart = $script:navIndicator.Top
    $page = $script:shellPages[$Key]
    $page.Left = 0
    if ($animate) { $page.Left = 22 }
    $script:shellCurrentPage = $Key
    foreach ($k in @($script:shellPages.Keys)) {
        $script:shellPages[$k].Visible = ($k -eq $Key)
    }
    foreach ($k in @($script:shellNavs.Keys)) {
        $b = $script:shellNavs[$k]
        if ($k -eq $Key) {
            $b.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#143526')
            $b.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#A7F3C2')
            $b.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#1B4833')
        } else {
            $b.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0F0F0F')
            $b.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#B4B4B4')
            $b.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#1B1B1B')
        }
    }
    if ($script:shellNavs.ContainsKey($Key)) {
        $nav = $script:shellNavs[$Key]
        $script:navIndicator.Top = $nav.Top + 3
    }
    $meta = $script:pageMeta[$Key]
    if ($meta) {
        $script:lblPageTitle.Text = (T $meta.Title)
        $script:lblPageSub.Text = (T $meta.Sub)
    }
    if ($script:lblPill) { $script:lblPill.Visible = ($Key -ne 'vodka') }
    if (Get-Command Update-VodkaUi -ErrorAction SilentlyContinue) {
        try { Update-VodkaUi } catch {}
    }
    if (Get-Command Update-NvNotice -ErrorAction SilentlyContinue) {
        try { Update-NvNotice -Diag $script:nvNoticeDiag } catch {}
    }
    if ($animate) {
        $script:pageMotionPanel = $page
        $script:pageMotionIndicatorFrom = $indicatorStart
        $script:pageMotionIndicatorTo = $script:navIndicator.Top
        $script:navIndicator.Top = $indicatorStart
        if (-not $script:pageMotionTimer) {
            $script:pageMotionTimer = New-Object System.Windows.Forms.Timer
            $script:pageMotionTimer.Interval = 15
            $script:pageMotionTimer.Add_Tick({
                if (-not $script:pageMotionPanel -or $script:pageMotionPanel.IsDisposed) {
                    $script:pageMotionTimer.Stop()
                    return
                }
                $progress = [Math]::Min(1.0, $script:pageMotionClock.Elapsed.TotalMilliseconds / 190.0)
                $ease = 1.0 - [Math]::Pow(1.0 - $progress, 3)
                $script:pageMotionPanel.Left = [int][Math]::Round(22 * (1.0 - $ease))
                $script:navIndicator.Top = [int][Math]::Round(
                    $script:pageMotionIndicatorFrom +
                    ($script:pageMotionIndicatorTo - $script:pageMotionIndicatorFrom) * $ease)
                if ($progress -ge 1) {
                    $script:pageMotionTimer.Stop()
                    $script:pageMotionClock.Stop()
                    $script:pageMotionPanel.Left = 0
                    $script:navIndicator.Top = $script:pageMotionIndicatorTo
                }
            })
        }
        $script:pageMotionClock = [System.Diagnostics.Stopwatch]::StartNew()
        $script:pageMotionTimer.Start()
    }
}

# ---------------------------------------------------------------- vodka mode (funciones)
# ---------------------------------------------------------------- vodka mode
# Modo VODKA: detecta la instalacion, lanza GTA 6 con vodka.exe replicando el
# Play de VODKA (mismos argumentos, entorno y carpeta de trabajo) y actualiza
# o instala VODKA desde el ZIP oficial de GitHub con SHA-256 y backup.
$VodkaRootTxt = Join-Path $ScriptDir 'vodka-root.txt'
$script:VodkaRoot = $null
$script:VodkaLatest = $null
$script:VodkaBusy = $false
$script:VodkaJob = $null
$script:VodkaProc = $null
$script:VodkaLaunching = $false
$script:VodkaAutoRecoveryTimer = $null
$script:VodkaLastExit = $null
$script:VodkaStatusText = ''
$script:VodkaStatusColor = '#A8A8A8'
$script:VodkaLaunchLog = ''
$script:VodkaManagedKeys = @(
    'LARP_LOG','LARP_GAME_DIR','LARP_CACHE_DIR','LARP_SHADER_REPLACE','LARP_DATA_DIR',
    'LARP_DLSS_PATH','LARP_FSR_PATH','LARP_XESS_PATH','LARP_STREAMLINE_DIR','LARP_MNK_BINDINGS',
    'LARP_OVERLAY_THEME','LARP_XESS_FG','LARP_MFG_UNLOCKER','LARP_DLSS_PRESET','LARP_DLSS_INT8',
    'LARP_DLSS_INT8_DIR','LARP_DLSS_INT8_FG','LARP_OWNED','LARP_RT','LARP_SUBRENDER_WORKERS',
    'LARP_LAZY_PIPELINES','LARP_PERF_OVERLAY','LARP_HIDE_PIPELINE_BANNER','LARP_GAME_LANGUAGE',
    'LARP_ULTRAWIDE','LARP_MODS_DIR','LARP_NO_TEARING','LARP_VSYNC','LARP_ASYNC_COMPUTE',
    'LARP_WEATHER_FIX','LARP_RAIN_FIX','LARP_DS_TRIGGERS','LARP_DS_HAPTICS','LARP_DS_TRIGGER_STRENGTH',
    'LARP_DS_LIGHTBAR','LARP_MIP_BIAS','LARP_KEPT_MIPS_MB','LARP_DSTORAGE_CACHE_GB',
    'LARP_RESOLUTION','LARP_DISPLAY_MODE','LARP_HDR','LARP_HDR_PAPER_WHITE','LARP_FRAME_RATE',
    'LARP_UPSCALER','LARP_UPSCALER_SCALE','LARP_SHARPENING','LARP_SHARPENER','LARP_RR',
    'LARP_FRAME_GENERATION','LARP_FRAME_GENERATOR','LARP_REFLEX','LARP_FRAME_WARP_MAX_DEG',
    'LARP_TEXTURE_DETAIL','LARP_DEPTH_OF_FIELD','LARP_FIRST_PERSON','LARP_VIGNETTE',
    'LARP_AIM_VIGNETTE','LARP_DARK_EDGES','LARP_HEAT_HAZE','LARP_DRAW_SCALE','LARP_CROWD_DENSITY',
    'LARP_TRAFFIC_DENSITY','LARP_PANEL_SCALE'
)

function Read-SharedText {
    param([string]$Path)
    if (-not $Path -or -not (Test-Path -LiteralPath $Path -PathType Leaf)) { return '' }
    $fs = $null
    $sr = $null
    try {
        $fs = New-Object System.IO.FileStream($Path, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, ([System.IO.FileShare]::ReadWrite -bor [System.IO.FileShare]::Delete))
        $sr = New-Object System.IO.StreamReader($fs, [System.Text.Encoding]::UTF8, $true)
        return $sr.ReadToEnd()
    } catch {
        return ''
    } finally {
        if ($sr) { try { $sr.Dispose() } catch {} }
        elseif ($fs) { try { $fs.Dispose() } catch {} }
    }
}

function Test-VodkaRoot {
    param([string]$Path)
    if (-not $Path) { return $false }
    try {
        return ((Test-Path -LiteralPath (Join-Path $Path 'vodka.exe') -PathType Leaf) -and
                (Test-Path -LiteralPath (Join-Path $Path 'shader-replace') -PathType Container))
    } catch { return $false }
}

function Resolve-VodkaRoot {
    param([string]$ScriptDir)
    $candidates = New-Object System.Collections.ArrayList
    if ($ScriptDir) {
        $marker = Join-Path $ScriptDir 'vodka-root.txt'
        if (Test-Path -LiteralPath $marker -PathType Leaf) {
            try {
                foreach ($line in [System.IO.File]::ReadAllLines($marker)) {
                    $saved = $line.Trim().Trim('"')
                    if ($saved -and -not $saved.StartsWith('#')) { [void]$candidates.Add($saved); break }
                }
            } catch {}
        }
        [void]$candidates.Add($ScriptDir)
        try { [void]$candidates.Add((Join-Path $ScriptDir '..')) } catch {}
        try { [void]$candidates.Add((Join-Path $ScriptDir '..\..')) } catch {}
    }
    $bases = @()
    if ($ScriptDir) {
        $bases += $ScriptDir
        try { $parent = Split-Path -Parent $ScriptDir; if ($parent) { $bases += $parent } } catch {}
    }
    $bases += 'C:\Games'
    $seenBases = @{}
    foreach ($base in $bases) {
        if (-not $base -or $seenBases.ContainsKey($base.ToLowerInvariant())) { continue }
        $seenBases[$base.ToLowerInvariant()] = $true
        if (-not (Test-Path -LiteralPath $base -PathType Container)) { continue }
        try {
            foreach ($d in @(Get-ChildItem -LiteralPath $base -Directory -Filter 'VODKA*' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending)) {
                [void]$candidates.Add($d.FullName)
            }
        } catch {}
    }
    [void]$candidates.Add('C:\Games\VODKA-v0.7.5')
    if ($env:LOCALAPPDATA) { [void]$candidates.Add((Join-Path $env:LOCALAPPDATA 'VODKA')) }
    if ($env:ProgramFiles) { [void]$candidates.Add((Join-Path $env:ProgramFiles 'VODKA')) }
    $seen = @{}
    foreach ($c in $candidates) {
        if (-not $c) { continue }
        $raw = ([string]$c).Trim().Trim('"').TrimEnd('\')
        if (-not $raw) { continue }
        $key = $raw.ToLowerInvariant()
        if ($seen.ContainsKey($key)) { continue }
        $seen[$key] = $true
        if (Test-VodkaRoot -Path $raw) {
            try { return ([System.IO.Path]::GetFullPath($raw)).TrimEnd('\') } catch { return $raw }
        }
    }
    return ''
}

function Save-VodkaRoot {
    param([string]$Path)
    $clean = ''
    if ($Path) { try { $clean = ([System.IO.Path]::GetFullPath($Path)).TrimEnd('\') } catch { $clean = $Path } }
    try {
        New-Item -ItemType Directory -Force -Path $Backups | Out-Null
        if (Test-Path -LiteralPath $VodkaRootTxt -PathType Leaf) {
            Copy-Item -LiteralPath $VodkaRootTxt -Destination (Join-Path $Backups ("vodka-root-" + (Get-Date -Format 'yyyyMMdd-HHmmss') + ".txt")) -Force
        }
        [System.IO.File]::WriteAllText($VodkaRootTxt, $clean + [Environment]::NewLine, (New-Object System.Text.UTF8Encoding($false)))
    } catch {}
    $script:VodkaRoot = $clean
}

function Get-VodkaConfig {
    param([string]$Root)
    if (-not $Root) { return $null }
    $path = Join-Path $Root 'launcher-config.json'
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return $null }
    try {
        $txt = Read-SharedText -Path $path
        if (-not $txt) { return $null }
        if ($txt.Length -gt 0 -and $txt[0] -eq [char]0xFEFF) { $txt = $txt.Substring(1) }
        return ($txt | ConvertFrom-Json)
    } catch { return $null }
}

function Get-VodkaProp {
    param($Obj, [string]$Name, $Default = $null)
    if ($null -eq $Obj) { return $Default }
    try {
        $p = $Obj.PSObject.Properties[$Name]
        if ($null -eq $p -or $null -eq $p.Value) { return $Default }
        return $p.Value
    } catch { return $Default }
}

function ConvertTo-VodkaVersion {
    param([string]$Text)
    if (-not $Text) { return $null }
    $m = [regex]::Match([string]$Text, '(\d+(?:\.\d+){1,3})')
    if (-not $m.Success) { return $null }
    $parts = @($m.Groups[1].Value.Split('.'))
    while ($parts.Count -lt 4) { $parts += '0' }
    try { return [version]($parts[0..3] -join '.') } catch { return $null }
}

function Get-VodkaVersion {
    param([string]$Root)
    if (-not $Root) { return '' }
    foreach ($exe in @('vodka-launcher.exe', 'vodka.exe')) {
        $p = Join-Path $Root $exe
        if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { continue }
        try {
            $vi = [System.Diagnostics.FileVersionInfo]::GetVersionInfo($p)
            $v = ''
            if ($vi.FileVersion) { $v = $vi.FileVersion.Trim() }
            if ((-not $v -or $v -eq '0.0.0.0') -and $vi.ProductVersion) { $v = $vi.ProductVersion.Trim() }
            if ($v -and $v -ne '0.0.0.0') {
                $m = [regex]::Match($v, '\d+(?:\.\d+){1,3}')
                if ($m.Success) { return $m.Value }
            }
        } catch {}
    }
    try {
        $log = Join-Path $Root 'logs\launcher.log'
        $txt = Read-SharedText -Path $log
        if ($txt) {
            $all = [regex]::Matches($txt, 'vodka build version="([^"]+)"')
            if ($all.Count -gt 0) { return $all[$all.Count - 1].Groups[1].Value }
        }
    } catch {}
    return ''
}

function Resolve-VodkaPath {
    param([string]$Root, [string]$Value, [string]$FallbackRel = '')
    $v = [string]$Value
    if ($v) {
        try {
            if ([System.IO.Path]::IsPathRooted($v)) { return [System.IO.Path]::GetFullPath($v) }
            if ($Root) { return [System.IO.Path]::GetFullPath((Join-Path $Root $v)) }
        } catch { return $v }
    }
    if ($FallbackRel -and $Root) {
        try { return [System.IO.Path]::GetFullPath((Join-Path $Root $FallbackRel)) } catch { return (Join-Path $Root $FallbackRel) }
    }
    return ''
}

function Resolve-VodkaDataDir {
    param([string]$Root, [string]$Value, [string]$Kind)
    if ($Value) { return (Resolve-VodkaPath -Root $Root -Value $Value) }
    $beside = $Root
    if ($Kind) { $beside = Join-Path $Root $Kind }
    if (Test-Path -LiteralPath $beside -PathType Container) { return $beside }
    if ($env:LOCALAPPDATA) { return (Join-Path $env:LOCALAPPDATA ("larp\" + $Kind)) }
    return $beside
}

function Get-VodkaProfileInfo {
    param([string]$DataDir, $Cfg)
    $profileName = [string](Get-VodkaProp -Obj $Cfg -Name 'activeProfile' -Default '')
    if (-not $profileName) { $profileName = (T 'Perfil por defecto') }
    $file = ''
    if ($DataDir) { $file = Join-Path $DataDir '7952987A\settings.ini' }
    $hasFile = ($file -and (Test-Path -LiteralPath $file -PathType Leaf))
    $vals = @{}
    if ($hasFile) {
        $txt = Read-SharedText -Path $file
        foreach ($line in ($txt -split "`r?`n")) {
            $t = ($line -replace '[;#].*$', '').Trim()
            if (-not $t) { continue }
            $i = $t.IndexOf('=')
            if ($i -lt 1) { continue }
            $k = $t.Substring(0, $i).Trim().ToLowerInvariant()
            $v = $t.Substring($i + 1).Trim()
            if ($k -and $v -and $v -ne 'default') { $vals[$k] = $v }
        }
    }
    $upTxt = ''
    if ($vals.ContainsKey('upscaler')) {
        $up = $vals['upscaler'].ToLowerInvariant()
        $upName = switch ($up) {
            'fsr'     { 'FSR' }
            'dlss'    { 'DLSS' }
            'dittosr' { 'DittoSR' }
            'xess'    { 'XeSS' }
            'off'     { 'Off' }
            default   { $vals['upscaler'] }
        }
        $modeTxt = ''
        if ($vals.ContainsKey('upscaler_mode')) {
            $modeVal = [string]$vals['upscaler_mode']
            if ($modeVal) { $modeTxt = $modeVal.Substring(0, 1).ToUpperInvariant() + $modeVal.Substring(1).ToLowerInvariant() }
        }
        if ($up -ne 'off' -and $modeTxt) { $upTxt = "$upName $modeTxt" } else { $upTxt = $upName }
    }
    $fpsTxt = ''
    if ($vals.ContainsKey('frame_rate')) { $fpsTxt = "$($vals['frame_rate']) fps" }
    $fgTxt = 'FG Off'
    if ($vals.ContainsKey('frame_generation')) {
        $fgRaw = $vals['frame_generation'].ToLowerInvariant()
        if ($fgRaw -and $fgRaw -ne 'off') { $fgTxt = "FG $fgRaw" }
    }
    $parts = @()
    foreach ($x in @($upTxt, $fpsTxt, $fgTxt)) { if ($x) { $parts += $x } }
    $summary = $parts -join ' - '
    if (-not $hasFile) { $summary = (T 'Sin settings.ini (valores por defecto)') }
    return [pscustomobject]@{ ProfileName = $profileName; Summary = $summary; SettingsFile = $file; HasSettings = $hasFile }
}

function Get-VodkaState {
    if ($null -eq $script:VodkaRoot) {
        $found = Resolve-VodkaRoot -ScriptDir $ScriptDir
        if ($found) { $script:VodkaRoot = $found } else { $script:VodkaRoot = '' }
    }
    $root = [string]$script:VodkaRoot
    $valid = ($root -and (Test-VodkaRoot -Path $root))
    $cfg = $null
    $version = ''
    $dataDir = ''
    $cacheDir = ''
    $shaderDir = ''
    $gameRaw = ''
    $gameDir = ''
    $gameFromLarpCity = $false
    $profile = [pscustomobject]@{ ProfileName = ''; Summary = ''; SettingsFile = ''; HasSettings = $false }
    if ($valid) {
        $cfg = Get-VodkaConfig -Root $root
        $version = Get-VodkaVersion -Root $root
        $paths = Get-VodkaProp -Obj $cfg -Name 'paths'
        $dataDir = Resolve-VodkaDataDir -Root $root -Value ([string](Get-VodkaProp -Obj $paths -Name 'dataDir' -Default '')) -Kind 'data'
        $cacheDir = Resolve-VodkaDataDir -Root $root -Value ([string](Get-VodkaProp -Obj $paths -Name 'cacheDir' -Default '')) -Kind 'cache'
        $shaderDir = Resolve-VodkaPath -Root $root -Value ([string](Get-VodkaProp -Obj $paths -Name 'shaderReplace' -Default '')) -FallbackRel 'shader-replace'
        $gameRaw = [string](Get-VodkaProp -Obj $paths -Name 'gameDir' -Default '')
        $profile = Get-VodkaProfileInfo -DataDir $dataDir -Cfg $cfg
    }
    $gameOk = ($gameRaw -and (Test-Path -LiteralPath (Join-Path $gameRaw 'game_scarlett_master.exe') -PathType Leaf))
    if ($gameOk) {
        $gameDir = $gameRaw
    } elseif ($script:GameDir -and (Test-Path -LiteralPath (Join-Path $script:GameDir 'game_scarlett_master.exe') -PathType Leaf)) {
        $gameDir = $script:GameDir
        $gameFromLarpCity = $true
        $gameOk = $true
    }
    $procs = @()
    try { $procs = @(Get-Process -Name 'vodka', 'vodka-launcher', 'game_scarlett_master' -ErrorAction SilentlyContinue) } catch {}
    $gameProc = $null
    $launcherProc = $null
    foreach ($p in $procs) {
        $pn = ''
        try { $pn = ([string]$p.ProcessName).ToLowerInvariant() } catch {}
        if (($pn -eq 'vodka' -or $pn -eq 'game_scarlett_master') -and -not $gameProc) { $gameProc = $p }
        if ($pn -eq 'vodka-launcher' -and -not $launcherProc) { $launcherProc = $p }
    }
    return [pscustomobject]@{
        Root = $root
        Valid = [bool]$valid
        Config = $cfg
        Version = $version
        DataDir = $dataDir
        CacheDir = $cacheDir
        ShaderDir = $shaderDir
        ProfileName = $profile.ProfileName
        ProfileSummary = $profile.Summary
        SettingsFile = $profile.SettingsFile
        GameDirRaw = $gameRaw
        GameDir = $gameDir
        GameFromLarpCity = $gameFromLarpCity
        GameOk = [bool]$gameOk
        Running = ($null -ne $gameProc)
        GameProc = $gameProc
        LauncherRunning = ($null -ne $launcherProc)
        LauncherProc = $launcherProc
        ConfigPath = $(if ($root) { Join-Path $root 'launcher-config.json' } else { '' })
        LocalAppData = $(if ($env:LOCALAPPDATA) { Join-Path $env:LOCALAPPDATA 'larp' } else { '' })
    }
}

$script:VodkaLaunchNote = ''
$script:VodkaLaunchNoteColor = '#A8A8A8'

function Get-VodkaBool {
    param($Obj, [string]$Name, [bool]$Default)
    $v = Get-VodkaProp -Obj $Obj -Name $Name -Default $null
    if ($null -eq $v) { return $Default }
    if ($v -is [bool]) { return $v }
    $s = ([string]$v).Trim().ToLowerInvariant()
    if ($s -eq 'true' -or $s -eq '1' -or $s -eq 'on') { return $true }
    if ($s -eq 'false' -or $s -eq '0' -or $s -eq 'off') { return $false }
    return $Default
}

function Get-VodkaStr {
    param($Obj, [string]$Name, [string]$Default = '')
    $v = Get-VodkaProp -Obj $Obj -Name $Name -Default $null
    if ($null -eq $v) { return $Default }
    return [string]$v
}

function Format-VodkaNum {
    param($Value)
    if ($null -eq $Value) { return '' }
    try {
        $d = [double]$Value
        if ([math]::Floor($d) -eq $d -and [math]::Abs($d) -lt 1e15) { return ([long]$d).ToString([System.Globalization.CultureInfo]::InvariantCulture) }
        return $d.ToString('0.######', [System.Globalization.CultureInfo]::InvariantCulture)
    } catch { return [string]$Value }
}

function Resolve-VodkaRuntimeDir {
    param([string]$Root, [string]$GameDir, [string]$SubDir, [string]$Marker)
    $dirs = @((Join-Path $Root $SubDir))
    if ($GameDir) { $dirs += (Join-Path (Join-Path $GameDir 'bin') $SubDir) }
    foreach ($d in $dirs) {
        try { if (Test-Path -LiteralPath (Join-Path $d $Marker) -PathType Leaf) { return $d } } catch {}
    }
    return ''
}

function Get-VodkaNvidiaArch {
    try {
        $snap = Get-SystemSnapshot
        if (-not $snap -or -not $snap.Gpu -or $snap.Gpu.Vendor -ne 'NVIDIA') { return '' }
        $n = [string]$snap.Gpu.Name
        if ($n -match '(?i)RTX\s*50') { return 'blackwell' }
        if ($n -match '(?i)RTX\s*40|RTX\s*Ada|\bL40\b|RTX\s*[0-9]{4}\s*Ada') { return 'ada' }
        if ($n -match '(?i)RTX\s*30|RTX\s*A\d|\bA10\b|Ampere') { return 'ampere' }
        if ($n -match '(?i)RTX\s*20|GTX\s*16|TITAN\s*RTX|Turing') { return 'turing' }
    } catch {}
    return ''
}

function Get-VodkaLaunchPlan {
    param($State)
    $root = [string]$State.Root
    $cfg = $State.Config
    $paths = Get-VodkaProp -Obj $cfg -Name 'paths'
    $launch = Get-VodkaProp -Obj $cfg -Name 'launch'
    $theme = Get-VodkaProp -Obj $cfg -Name 'theme'
    $gameDir = [string]$State.GameDir
    $gameExe = Join-Path $gameDir 'game_scarlett_master.exe'
    $dataDir = [string]$State.DataDir
    $cacheDir = [string]$State.CacheDir
    $shaderDir = [string]$State.ShaderDir
    if (-not $dataDir) { $dataDir = Join-Path $root 'data' }
    if (-not $cacheDir) { $cacheDir = Join-Path $root 'cache' }
    if (-not $shaderDir) { $shaderDir = Join-Path $root 'shader-replace' }
    $envMap = @{}

    $envMap['LARP_LOG'] = 'info'
    $envMap['NO_COLOR'] = '1'
    $envMap['LARP_GAME_DIR'] = $gameDir
    $envMap['LARP_CACHE_DIR'] = $cacheDir
    $envMap['LARP_SHADER_REPLACE'] = $shaderDir
    if ($dataDir) { $envMap['LARP_DATA_DIR'] = $dataDir }

    # LARP_MNK_BINDINGS: misma resolucion que process_environment.rs (Play, write=true):
    # 1) paths.bindings existe -> debe ser un .ini valido y se usa.
    # 2) si no, gameDir\bindings.ini (salvo que sea carpeta, o falte y exista dataDir\bindings.ini).
    # 3) si el archivo elegido falta, se crea copiando root\bindings.ini (conserva tus
    #    controles); si no se puede copiar ahi, se usa dataDir\bindings.ini. La ruta
    #    resuelta se exporta siempre, aunque falte (el juego la crea con defaults).
    $bindingsCfg = Get-VodkaStr -Obj $paths -Name 'bindings' -Default ''
    $bindingsPath = ''
    if ($bindingsCfg) {
        $b = Resolve-VodkaPath -Root $root -Value $bindingsCfg
        $exists = $false
        try { $exists = Test-Path -LiteralPath $b } catch { $exists = $true }
        if ($exists) {
            $isIni = $false
            try { $isIni = ([System.IO.Path]::GetExtension($b) -ieq '.ini') } catch {}
            if (-not $isIni -or -not (Test-Path -LiteralPath $b -PathType Leaf)) {
                throw "La ruta de bindings configurada en launcher-config.json no es un archivo .ini valido: $b"
            }
            $bindingsPath = $b
        }
    }
    if (-not $bindingsPath) {
        $inGame = ''
        $inData = ''
        if ($gameDir) { $inGame = Join-Path $gameDir 'bindings.ini' }
        if ($dataDir) { $inData = Join-Path $dataDir 'bindings.ini' }
        if (-not $gameDir) {
            $bindingsPath = Join-Path $root 'bindings.ini'
        } else {
            $gameIsDir = $false
            $gameExists = $false
            try { if (Test-Path -LiteralPath $inGame -PathType Container) { $gameIsDir = $true } } catch {}
            try { $gameExists = Test-Path -LiteralPath $inGame } catch {}
            $dataFile = [bool]($inData -and (Test-Path -LiteralPath $inData -PathType Leaf))
            if ($gameIsDir) { $bindingsPath = $inData }
            elseif ((-not $gameExists) -and $dataFile) { $bindingsPath = $inData }
            else { $bindingsPath = $inGame }
        }
        $existsTarget = $false
        try { $existsTarget = ($bindingsPath -and (Test-Path -LiteralPath $bindingsPath -PathType Leaf)) } catch {}
        if (-not $existsTarget -and $bindingsPath) {
            $srcBindings = Join-Path $root 'bindings.ini'
            if (Test-Path -LiteralPath $srcBindings -PathType Leaf) {
                $copied = $false
                try {
                    $dstParent = Split-Path -Parent $bindingsPath
                    if ($dstParent -and -not (Test-Path -LiteralPath $dstParent -PathType Container)) { New-Item -ItemType Directory -Force -Path $dstParent | Out-Null }
                    [System.IO.File]::Copy($srcBindings, $bindingsPath, $false)
                    $copied = $true
                } catch {
                    try { if (Test-Path -LiteralPath $bindingsPath -PathType Leaf) { $copied = $true } } catch {}
                }
                if (-not $copied -and $gameDir -and $inData -and ($bindingsPath -ne $inData)) {
                    try {
                        $dstParent = Split-Path -Parent $inData
                        if ($dstParent -and -not (Test-Path -LiteralPath $dstParent -PathType Container)) { New-Item -ItemType Directory -Force -Path $dstParent | Out-Null }
                        [System.IO.File]::Copy($srcBindings, $inData, $false)
                        $bindingsPath = $inData
                        $copied = $true
                    } catch {
                        try { if (Test-Path -LiteralPath $inData -PathType Leaf) { $bindingsPath = $inData; $copied = $true } } catch {}
                    }
                }
            }
        }
    }
    if ($bindingsPath) { $envMap['LARP_MNK_BINDINGS'] = $bindingsPath }

    # LARP_OVERLAY_THEME: preset[;clave=valor...]
    $themePreset = Get-VodkaStr -Obj $theme -Name 'preset' -Default 'ember'
    if (-not $themePreset) { $themePreset = 'ember' }
    $themeParts = @($themePreset)
    $colors = Get-VodkaProp -Obj $theme -Name 'colors'
    if ($colors) {
        try {
            foreach ($prop in @($colors.PSObject.Properties | Sort-Object Name)) { $themeParts += ($prop.Name + '=' + [string]$prop.Value) }
        } catch {}
    }
    $envMap['LARP_OVERLAY_THEME'] = ($themeParts -join ';')

    # Rutas de runtimes: root\<sub> o gameDir\bin\<sub> si tienen el marcador.
    $dlssDir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'dlss' -Marker 'nvngx_dlss.dll'
    if (-not $dlssDir) { $dlssDir = Join-Path $root 'dlss' }
    $fsrDir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'fsr' -Marker 'amd_fidelityfx_loader_dx12.dll'
    if (-not $fsrDir) { $fsrDir = Join-Path $root 'fsr' }
    $xessDir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'xess' -Marker 'libxess.dll'
    if (-not $xessDir) { $xessDir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'xess' -Marker 'libxess_fg.dll' }
    if (-not $xessDir) { $xessDir = Join-Path $root 'xess' }
    $envMap['LARP_DLSS_PATH'] = $dlssDir
    $envMap['LARP_FSR_PATH'] = $fsrDir
    $envMap['LARP_XESS_PATH'] = $xessDir
    $streamlineDir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'streamline' -Marker 'sl.interposer.dll'
    if ($streamlineDir) { $envMap['LARP_STREAMLINE_DIR'] = $streamlineDir }

    # Generacion de fotogramas guardada en el settings.ini del perfil (F10 en vivo).
    $saved = @{}
    if ($State.SettingsFile -and (Test-Path -LiteralPath $State.SettingsFile -PathType Leaf)) {
        $txt = Read-SharedText -Path $State.SettingsFile
        foreach ($line in ($txt -split "`r?`n")) {
            $t = ($line -replace '[;#].*$', '').Trim()
            if (-not $t) { continue }
            $i = $t.IndexOf('=')
            if ($i -lt 1) { continue }
            $k = $t.Substring(0, $i).Trim().ToLowerInvariant()
            if ($k -in @('frame_generation','frame_generator','neural_rendering')) { $saved[$k] = $t.Substring($i + 1).Trim().ToLowerInvariant() }
        }
    }
    $generator = 'default'
    if ($saved.ContainsKey('frame_generator') -and $saved['frame_generator']) { $generator = $saved['frame_generator'] }
    $multiplier = 'off'
    if ($saved.ContainsKey('frame_generation') -and $saved['frame_generation']) { $multiplier = $saved['frame_generation'] }
    $neural = ($saved.ContainsKey('neural_rendering') -and $saved['neural_rendering'] -eq 'on')
    $xessRate = $null
    if ($generator -eq 'xess') {
        $rateText = ([string]$multiplier).Trim().TrimEnd('x')
        $n = 0
        if ([int]::TryParse($rateText, [ref]$n) -and $n -ge 2 -and $n -le 4) { $xessRate = $n }
    }
    if ($xessRate) { $envMap['LARP_XESS_FG'] = [string]$xessRate }
    $dlssInt8Text = Get-VodkaStr -Obj $launch -Name 'dlssInt8' -Default 'off'
    if (-not $dlssInt8Text) { $dlssInt8Text = 'off' }
    $useMfg = Get-VodkaBool -Obj $launch -Name 'useMfgUnlocker' -Default $false
    $mfgCustom = Get-VodkaStr -Obj $launch -Name 'mfgUnlocker' -Default ''
    $dlssInt8On = ($dlssInt8Text -ne 'off')
    $startsDlss = ($null -eq $xessRate) -and ($multiplier -in @('2x','3x','4x')) -and ($generator -eq 'default' -or $generator -eq 'dlss')
    $runtime = 'none'
    if ($streamlineDir -and ($null -eq $xessRate) -and ($dlssInt8On -or $useMfg)) {
        $arch = Get-VodkaNvidiaArch
        if (($arch -eq 'turing' -or $arch -eq 'ampere') -and $dlssInt8On) { $runtime = 'int8' }
        elseif (($arch -eq 'turing' -or $arch -eq 'ampere') -and $useMfg -and ($startsDlss -or (-not $neural))) { $runtime = 'unlocker' }
        elseif (($arch -eq 'ada') -and $useMfg -and $startsDlss -and ($multiplier -ne '2x')) { $runtime = 'unlocker' }
    }
    $mfgPath = ''
    if ($runtime -eq 'unlocker') {
        if ($mfgCustom) {
            $mfgResolved = Resolve-VodkaPath -Root $root -Value $mfgCustom
            $mfgIsDll = $false
            try { $mfgIsDll = ([System.IO.Path]::GetExtension($mfgResolved) -ieq '.dll') } catch {}
            if ($mfgResolved -and $mfgIsDll -and (Test-Path -LiteralPath $mfgResolved -PathType Leaf)) {
                $mfgPath = $mfgResolved
            } elseif ($startsDlss) {
                throw (T 'El MFG Unlocker configurado no es un archivo .dll valido: {0}' $mfgCustom)
            }
        } else {
            $mfgCandidates = @((Join-Path $root 'mfg\MFGUnlocker.dll'))
            if ($gameDir) { $mfgCandidates += (Join-Path $gameDir 'bin\mfg\MFGUnlocker.dll') }
            foreach ($cand in $mfgCandidates) {
                if ($cand -and (Test-Path -LiteralPath $cand -PathType Leaf)) { $mfgPath = $cand; break }
            }
        }
        if (-not $mfgPath) { $runtime = 'none' }
    }
    if ($runtime -eq 'unlocker' -and $mfgPath) {
        $envMap['LARP_MFG_UNLOCKER'] = $mfgPath
    } elseif ($runtime -eq 'int8') {
        $envMap['LARP_DLSS_INT8_FG'] = '1'
    }
    if ($dlssInt8On -and -not $mfgPath) {
        $int8Dir = Resolve-VodkaRuntimeDir -Root $root -GameDir $gameDir -SubDir 'dlss-int8' -Marker 'dlssg_sm86.dll'
        if (-not $int8Dir) { $int8Dir = Join-Path $root 'dlss-int8' }
        $envMap['LARP_DLSS_INT8'] = $dlssInt8Text
        $envMap['LARP_DLSS_INT8_DIR'] = $int8Dir
    }

    $resolution = Get-VodkaStr -Obj $launch -Name 'resolution' -Default 'default'
    if (-not $resolution) { $resolution = 'default' }
    if ($resolution -ne 'default') { $envMap['LARP_RESOLUTION'] = $resolution }

    $envMap['LARP_RT'] = 'hardware'
    $ultrawide = Get-VodkaBool -Obj $launch -Name 'ultrawide' -Default $false
    if ($ultrawide) { $envMap['LARP_ULTRAWIDE'] = '1' } else { $envMap['LARP_ULTRAWIDE'] = '0' }
    $disableNativeMods = Get-VodkaBool -Obj $launch -Name 'disableNativeMods' -Default $false
    $modsDirCfg = Get-VodkaStr -Obj $paths -Name 'modsDir' -Default ''
    if ($disableNativeMods) {
        $envMap['LARP_NO_MODS'] = '1'
    } elseif ($modsDirCfg) {
        $modsResolved = Resolve-VodkaPath -Root $root -Value $modsDirCfg
        if ($modsResolved -and (Test-Path -LiteralPath $modsResolved -PathType Container)) { $envMap['LARP_MODS_DIR'] = $modsResolved }
    }
    $mipBias = Get-VodkaProp -Obj $launch -Name 'mipBias' -Default $null
    if ($null -ne $mipBias -and "$mipBias" -ne '') { $envMap['LARP_MIP_BIAS'] = (Format-VodkaNum $mipBias) }
    if (Get-VodkaBool -Obj $launch -Name 'gpuCrashDiagnostics' -Default $false) { $envMap['LARP_D3D12_DRED'] = '1' }
    $dsInput = (Get-VodkaStr -Obj $launch -Name 'dsInput' -Default 'auto').ToLowerInvariant()
    if ($dsInput -eq 'native') {
        $envMap['LARP_DUALSENSE'] = 'native'
        $envMap['LARP_DS_SDL'] = '0'
    } elseif ($dsInput -eq 'sdl') {
        $envMap['LARP_DUALSENSE'] = 'auto'
        $envMap['LARP_DS_SDL'] = '1'
    }
    $dlssPreset = Get-VodkaStr -Obj $launch -Name 'dlssPreset' -Default 'default'
    if (-not $dlssPreset) { $dlssPreset = 'default' }
    if ($dlssPreset -ne 'default') { $envMap['LARP_DLSS_PRESET'] = $dlssPreset }
    $owned = @()
    if (Get-VodkaBool -Obj $launch -Name 'ultimateEdition' -Default $false) { $owned += '9PN4LLBR8RCH' }
    if (Get-VodkaBool -Obj $launch -Name 'viceCityPack' -Default $false) { $owned += '9PLVSSH8849X' }
    if ($owned.Count -gt 0) { $envMap['LARP_OWNED'] = ($owned -join ',') }
    $workers = 0
    try { $workers = [int](Get-VodkaProp -Obj $launch -Name 'subrenderWorkers' -Default 0) } catch { $workers = 0 }
    if ($workers -ne 0) { $envMap['LARP_SUBRENDER_WORKERS'] = [string]$workers }
    if (Get-VodkaBool -Obj $launch -Name 'lazyPipelines' -Default $false) { $envMap['LARP_LAZY_PIPELINES'] = '1' } else { $envMap['LARP_LAZY_PIPELINES'] = '0' }
    if (Get-VodkaBool -Obj $launch -Name 'perfOverlay' -Default $false) { $envMap['LARP_PERF_OVERLAY'] = '1' } else { $envMap['LARP_PERF_OVERLAY'] = '0' }
    if (Get-VodkaBool -Obj $launch -Name 'hidePipelineBanner' -Default $false) { $envMap['LARP_HIDE_PIPELINE_BANNER'] = '1' }
    $gameLang = Get-VodkaStr -Obj $launch -Name 'gameLanguage' -Default 'auto'
    if ($gameLang -and $gameLang -ne 'auto') { $envMap['LARP_GAME_LANGUAGE'] = $gameLang }
    if (-not (Get-VodkaBool -Obj $launch -Name 'allowTearing' -Default $true)) { $envMap['LARP_NO_TEARING'] = '1' }
    if (Get-VodkaBool -Obj $launch -Name 'vsync' -Default $false) { $envMap['LARP_VSYNC'] = '1' }
    if (-not (Get-VodkaBool -Obj $launch -Name 'asyncCompute' -Default $true)) { $envMap['LARP_ASYNC_COMPUTE'] = '0' }
    if (Get-VodkaBool -Obj $launch -Name 'weatherFix' -Default $false) { $envMap['LARP_WEATHER_FIX'] = '1' }
    if (Get-VodkaBool -Obj $launch -Name 'rainFix' -Default $false) { $envMap['LARP_RAIN_FIX'] = '1' }
    if (-not (Get-VodkaBool -Obj $launch -Name 'dsTriggers' -Default $true)) { $envMap['LARP_DS_TRIGGERS'] = '0' }
    if (-not (Get-VodkaBool -Obj $launch -Name 'dsHaptics' -Default $true)) { $envMap['LARP_DS_HAPTICS'] = '0' }
    $dsStrength = (Get-VodkaStr -Obj $launch -Name 'dsTriggerStrength' -Default 'strong').ToLowerInvariant()
    if ($dsStrength -in @('strong','medium','weak','off')) { $envMap['LARP_DS_TRIGGER_STRENGTH'] = $dsStrength }
    $dsLight = Get-VodkaStr -Obj $launch -Name 'dsLightbar' -Default 'dynamic'
    if ($dsLight -and $dsLight -ne 'dynamic') { $envMap['LARP_DS_LIGHTBAR'] = $dsLight }
    $keptMips = Get-VodkaProp -Obj $launch -Name 'keptMipsMb' -Default $null
    if ($null -ne $keptMips -and "$keptMips" -ne '') { $envMap['LARP_KEPT_MIPS_MB'] = (Format-VodkaNum $keptMips) }
    $dstore = Get-VodkaProp -Obj $launch -Name 'dstorageCacheGb' -Default $null
    if ($null -ne $dstore -and "$dstore" -ne '') { $envMap['LARP_DSTORAGE_CACHE_GB'] = (Format-VodkaNum $dstore) }

    $console = Get-VodkaStr -Obj $launch -Name 'console' -Default 'series-s'
    if (-not $console) { $console = 'series-s' }
    $skipIntro = Get-VodkaBool -Obj $launch -Name 'skipIntro' -Default $true
    $streamBudget = Get-VodkaProp -Obj $launch -Name 'streamBudget' -Default $null
    $cardBudget = Get-VodkaProp -Obj $launch -Name 'cardBudget' -Default $null
    $argList = @('run', $gameExe, '--execute', '--console', $console)
    if ($null -ne $streamBudget -and "$streamBudget" -ne '') { $argList += @('--stream-budget', (Format-VodkaNum $streamBudget)) }
    if ($null -ne $cardBudget -and "$cardBudget" -ne '') { $argList += @('--card-budget', (Format-VodkaNum $cardBudget)) }
    $argList += '--'
    if ($skipIntro) { $argList += '-skipToIIS' }
    return [pscustomobject]@{
        FileName = (Join-Path $root 'vodka.exe')
        Arguments = $argList
        Env = $envMap
        WorkingDirectory = $root
        GameExe = $gameExe
    }
}

function ConvertTo-VodkaCmdArg {
    param([string]$Value)
    $v = [string]$Value
    if ($v -eq '') { return '""' }
    if ($v -notmatch '[\s"&|<>^()%!]') { return $v }
    return '"' + ($v -replace '"', '\"') + '"'
}

function Set-VodkaStatus {
    param([string]$Text, [string]$Color = '#A8A8A8')
    $script:VodkaStatusText = $Text
    $script:VodkaStatusColor = $Color
    if ($script:lblVodkaUpdState) {
        try {
            $script:lblVodkaUpdState.Text = $Text
            $script:lblVodkaUpdState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($Color)
        } catch {}
    }
}

function Get-VodkaGameProcess {
    foreach ($n in @('vodka','game_scarlett_master')) {
        try {
            $p = Get-Process -Name $n -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($p) { return $p }
        } catch {}
    }
    return $null
}

function Get-ActivePlayProcess {
    $g = Get-GameProcess
    if ($g) { return [pscustomobject]@{ Proc = $g; Kind = 'LarpCity'; Label = 'LarpCity' } }
    $v = Get-VodkaGameProcess
    if ($v) {
        $name = ''
        try { $name = ([string]$v.ProcessName).ToLowerInvariant() } catch {}
        $label = if ($name -eq 'game_scarlett_master') { 'GTA 6' } else { 'GTA 6 (VODKA)' }
        return [pscustomobject]@{ Proc = $v; Kind = 'VODKA'; Label = $label }
    }
    return $null
}

# Recovery v1: reports and one-shot isolation, never a claim that a crash is fixed.
function Read-VodkaRecoveryState {
    param([string]$Root)
    $path = Join-Path $Root 'logs\launcher-recovery-state.json'
    if (Test-Path -LiteralPath $path) {
        $v = Get-Content -LiteralPath $path -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop
        if ($v.Schema -ne 1 -or $v.Pending -notin @('', 'mods-off', 'gpu-diagnostics')) { throw 'Invalid recovery state.' }
        return $v
    }
    return [pscustomobject]@{ Schema = 1; Pending = ''; Attempted = @(); LastReport = '' }
}

function Save-VodkaRecoveryState {
    param([string]$Root, $State)
    $dir = Join-Path $Root 'logs'
    [void][IO.Directory]::CreateDirectory($dir)
    $path = Join-Path $dir 'launcher-recovery-state.json'
    $tmp = $path + '.' + [guid]::NewGuid().ToString('N') + '.tmp'
    try {
        [IO.File]::WriteAllText($tmp, ($State | ConvertTo-Json -Depth 5), (New-Object Text.UTF8Encoding($false)))
        if ([IO.File]::Exists($path)) { [IO.File]::Replace($tmp, $path, $path + '.bak') }
        else { [IO.File]::Move($tmp, $path) }
    } finally {
        if ([IO.File]::Exists($tmp)) { [IO.File]::Delete($tmp) }
    }
}

function Read-VodkaCrashDelta {
    param([string]$Path, [long]$Offset = 0)
    if (-not [IO.File]::Exists($Path)) { return '' }
    $stream = [IO.File]::Open($Path, 'Open', 'Read', 'ReadWrite')
    try {
        # Bounded reads; a rotated/truncated log starts again at zero.
        if ($Offset -gt $stream.Length) { $Offset = 0 }
        $start = [Math]::Max($Offset, $stream.Length - 262144)
        [void]$stream.Seek($start, 'Begin')
        $reader = New-Object IO.StreamReader($stream, [Text.Encoding]::UTF8)
        try { return $reader.ReadToEnd() } finally { $reader.Dispose() }
    } finally { $stream.Dispose() }
}

function Get-VodkaCrashFinding {
    param([string]$Text)
    # Inspect one crash block, so VISE in an old stack cannot taint a new crash.
    $blocks = @([regex]::Split($Text, '(?m)(?=^unix time \d+, process \d+)') | Where-Object { $_.Trim() })
    $last = if ($blocks.Count) { $blocks[-1] } else { '' }
    $kind = 'unknown'
    $signature = 'unknown'
    $action = ''
    if ($last -match '(?i)host GPU failure|0x887a000[56]|DXGI_ERROR_DEVICE_(HUNG|REMOVED)') {
        $kind = 'gpu'; $signature = 'gpu-device-lost'; $action = 'gpu-diagnostics'
    } elseif ($last -match '(?i)unhandled exception 0xc0000005 at ([^\r\n]+)') {
        $signature = $Matches[1].Trim().ToLowerInvariant()
        $kind = 'access-violation'
        # Only the exact observed signature gets automatic mod isolation.
        if ($last -match '(?i)larp-image-b99f876b74d4a77f\.dll\+0x3de8e27 \(read 0x11d:' -and
            $last -match '(?im)^\s*#1\s+vise_core\.dll\+0x5917e\s*$') {
            $kind = 'vise-stack'; $action = 'mods-off'
        }
    }
    [pscustomobject]@{ Kind = $kind; Signature = $signature; Action = $action; Evidence = $last }
}

function Test-VodkaViseIsolation {
    param([string]$Root)
    $path = Join-Path $Root 'xinput1_4.dll'
    if (-not [IO.File]::Exists($path)) { return $false }
    if ((Get-Item -LiteralPath $path).Length -gt 16MB) { return $false }
    $bytes = [IO.File]::ReadAllBytes($path)
    return ([Text.Encoding]::Unicode.GetString($bytes).Contains('VISE_XINPUT_NO_BOOTSTRAP') -or
        [Text.Encoding]::ASCII.GetString($bytes).Contains('VISE_XINPUT_NO_BOOTSTRAP'))
}

function Set-VodkaRecoveryEnvironment {
    param($StartInfo, [string]$Mode, [string]$Root)
    if ($Mode -eq 'mods-off') {
        if (-not (Test-VodkaViseIsolation -Root $Root)) { throw 'VISE isolation is not supported by this proxy.' }
        $StartInfo.EnvironmentVariables['LARP_NO_MODS'] = '1'
        $StartInfo.EnvironmentVariables.Remove('LARP_MODS_DIR')
        $StartInfo.EnvironmentVariables['VISE_XINPUT_NO_BOOTSTRAP'] = '1'
        $StartInfo.EnvironmentVariables['VISE_DISABLE_BOOTSTRAP'] = '1'
    } elseif ($Mode -eq 'gpu-diagnostics') {
        $StartInfo.EnvironmentVariables['LARP_D3D12_DRED'] = '1'
    }
}

function Schedule-VodkaAutoRecovery {
    param([string]$Mode)
    if ($script:VodkaAutoRecoveryTimer) { return }
    $t = New-Object System.Windows.Forms.Timer
    $t.Interval = 1500
    $t.Add_Tick({
        try {
            if ($script:VodkaAutoRecoveryTimer) {
                $script:VodkaAutoRecoveryTimer.Stop()
                $script:VodkaAutoRecoveryTimer.Dispose()
                $script:VodkaAutoRecoveryTimer = $null
            }
            if ((Get-VodkaGameProcess) -or $script:VodkaLaunching) { return }
            Start-VodkaGame
        } catch {
            $script:VodkaAutoRecoveryTimer = $null
            $script:VodkaLaunchNote = (T 'No se pudo iniciar la recuperacion automatica: {0}' $_.Exception.Message)
            $script:VodkaLaunchNoteColor = '#FF6B6B'
            try { Update-VodkaUi } catch {}
        }
    })
    $script:VodkaAutoRecoveryTimer = $t
    $t.Start()
}

function Write-VodkaRecoveryReport {
    param([string]$Root, [string]$Text, $ExitCode, [string]$Trial = '', [switch]$Historical, [string]$LaunchLog = '')
    $finding = Get-VodkaCrashFinding -Text $Text
    if ($Trial -and -not $Text -and $null -ne $ExitCode -and $ExitCode -eq 0) { $finding.Kind = 'trial-no-crash' }
    $state = Read-VodkaRecoveryState -Root $Root
    $queued = ''
    if (-not $Historical -and -not $Trial -and $finding.Action -and
        $finding.Signature -notin @($state.Attempted) -and -not $state.Pending) {
        if ($finding.Action -ne 'mods-off' -or (Test-VodkaViseIsolation -Root $Root)) {
            $queued = $finding.Action
            $state.Pending = $queued
            $state.Attempted = @($state.Attempted) + $finding.Signature
        }
    }
    $dir = Join-Path $Root 'logs\recovery'
    [void][IO.Directory]::CreateDirectory($dir)
    $report = Join-Path $dir ((Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '-' + [guid]::NewGuid().ToString('N').Substring(0,8) + '.txt')
    $detail = switch ($finding.Kind) {
        'vise-stack' { T 'Acceso invalido con VISE en la pila. No demuestra que VISE sea la causa.' }
        'gpu' { T 'La GPU dejo de responder. El registro no determina la causa; DRED recoge mas detalles.' }
        'access-violation' { T 'Acceso a memoria invalida. No hay una reparacion automatica comprobada.' }
        'trial-no-crash' { T 'La prueba termino sin un crash registrado. Esto no confirma una reparacion.' }
        default { T 'Cierre sin causa identificada. No hay una reparacion automatica comprobada.' }
    }
    $lines = @(
        (T 'Diagnostico de VODKA'), "UTC: $([DateTime]::UtcNow.ToString('o'))",
        "Historical: $([bool]$Historical)", "ExitCode: $ExitCode", "Kind: $($finding.Kind)",
        "Trial: $Trial", "Next launch: $($state.Pending)", "Launch log: $LaunchLog", '',
        $detail, (T 'Estado: diagnostico / prueba de aislamiento; reparacion NO confirmada.'),
        (T 'mods-off: un inicio sin VISE y mods nativos. gpu-diagnostics: un inicio con detalles DRED.'),
        (T 'La recuperacion automatica solo reintenta una vez para cada firma conocida y se detiene si vuelve a fallar.'),
        '', '--- Crash evidence ---', $finding.Evidence
    )
    if ($LaunchLog -and (Test-Path -LiteralPath $LaunchLog -PathType Leaf)) {
        $lines += @('', '--- Launch log tail (bounded) ---', (Read-VodkaCrashDelta -Path $LaunchLog))
    }
    [IO.File]::WriteAllText($report, ($lines -join "`r`n"), (New-Object Text.UTF8Encoding($true)))
    $state.LastReport = $report
    Save-VodkaRecoveryState -Root $Root -State $state
    [pscustomobject]@{ Report = $report; Kind = $finding.Kind; Queued = $queued }
}

function Complete-VodkaRecoverySession {
    param($Session, $ExitCode)
    if (-not $Session) { return }
    $text = Read-VodkaCrashDelta -Path $Session.CrashPath -Offset $Session.Offset
    # Only crashes from this run, even if a log was rotated or replaced.
    $blocks = [regex]::Matches($text, '(?ms)^unix time (\d+), process \d+.*?(?=^unix time \d+, process \d+|\z)')
    $fresh = @($blocks | Where-Object {
        [long]$_.Groups[1].Value -ge $Session.StartEpoch -and
        [long]$_.Groups[1].Value -le [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    } | ForEach-Object { $_.Value }) -join "`n"
    if ($fresh -or ($null -ne $ExitCode -and $ExitCode -ne 0) -or $Session.Trial) {
        return Write-VodkaRecoveryReport -Root $Session.Root -Text $fresh -ExitCode $ExitCode -Trial $Session.Trial -LaunchLog $Session.LaunchLog
    }
}

function Show-VodkaRecovery {
    try {
        $s = Get-VodkaState
        if (-not $s.Valid) { throw (T 'No hay una instalacion de VODKA valida.') }
        $state = Read-VodkaRecoveryState -Root $s.Root
        if (-not $state.LastReport -or -not (Test-Path -LiteralPath $state.LastReport -PathType Leaf)) {
            $crash = Join-Path $s.DataDir '7952987A\crashes.log'
            [void](Write-VodkaRecoveryReport -Root $s.Root -Text (Read-VodkaCrashDelta -Path $crash) -ExitCode $null -Historical)
            $state = Read-VodkaRecoveryState -Root $s.Root
        }
        Start-Process -FilePath 'notepad.exe' -ArgumentList ('"' + $state.LastReport + '"')
    } catch {
        [void][System.Windows.Forms.MessageBox]::Show($form, $_.Exception.Message, (T 'Diagnostico de VODKA'))
    }
}

function Start-VodkaGame {
    $s = Get-VodkaState
    if ($s.Running) {
        if ($s.GameProc) { try { Show-GameWindow -Game $s.GameProc } catch {} }
        Update-VodkaUi
        return
    }
    if ($script:VodkaLaunching -or $script:VodkaAutoRecoveryTimer) { return }
    if ($script:VodkaBusy) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Hay una operacion de VODKA en curso (actualizacion o instalacion). Espera a que termine antes de jugar.'), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    if (-not $s.Valid) {
        $extra = ''
        if ($s.Root) { $extra = "`n`nCarpeta actual: $($s.Root)`nFalta vodka.exe o la carpeta shader-replace." }
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No hay una instalacion de VODKA valida.{0}`n`nUsa ''Cambiar carpeta VODKA'' para elegirla o ''Instalar / actualizar VODKA'' para descargar la ultima version oficial de GitHub.' $extra), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    if (-not $s.GameOk) {
        [System.Windows.Forms.MessageBox]::Show($form, (T "No se encontro game_scarlett_master.exe.`n`nElige la carpeta de GTA 6 desde BROWSE en Jugar o configurala en VODKA Launcher."), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    if (-not $s.Config) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Falta launcher-config.json en {0}.`n`nUsa ''Instalar / actualizar VODKA'' para repararlo o abre VODKA Launcher una vez.' $s.Root), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    $plan = $null
    try { $plan = Get-VodkaLaunchPlan -State $s } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo preparar el lanzamiento de VODKA:`n{0}' $_.Exception.Message), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    foreach ($d in @($s.DataDir, $s.CacheDir)) {
        if ($d) { try { New-Item -ItemType Directory -Force -Path $d -ErrorAction SilentlyContinue | Out-Null } catch {} }
    }
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $logDir = Join-Path $s.Root 'logs'
    try { New-Item -ItemType Directory -Force -Path $logDir | Out-Null } catch {}
    $logFile = Join-Path $logDir ("larplauncher-vodka-direct-$stamp.log")
    $script:VodkaLaunchLog = $logFile
    $recoveryState = $null
    $recoveryMode = ''
    try {
        $recoveryState = Read-VodkaRecoveryState -Root $s.Root
        $recoveryMode = [string]$recoveryState.Pending
    } catch {
        [void][System.Windows.Forms.MessageBox]::Show($form, $_.Exception.Message, (T 'Diagnostico de VODKA'))
        return
    }
    $crashPath = Join-Path $s.DataDir '7952987A\crashes.log'
    $crashOffset = if ([IO.File]::Exists($crashPath)) { (Get-Item -LiteralPath $crashPath).Length } else { 0 }
    $recoverySession = [pscustomobject]@{
        Root = $s.Root; CrashPath = $crashPath; Offset = $crashOffset
        StartEpoch = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); Trial = $recoveryMode; LaunchLog = $logFile
    }
    $tokens = @()
    $tokens += (ConvertTo-VodkaCmdArg $plan.FileName)
    foreach ($a in @($plan.Arguments)) { $tokens += (ConvertTo-VodkaCmdArg ([string]$a)) }
    $tokens += '>>'
    $tokens += (ConvertTo-VodkaCmdArg $logFile)
    $tokens += '2>&1'
    $inner = $tokens -join ' '
    $cmdExe = Join-Path $env:SystemRoot 'System32\cmd.exe'
    if (-not (Test-Path -LiteralPath $cmdExe -PathType Leaf)) { $cmdExe = 'cmd.exe' }
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $cmdExe
    $psi.Arguments = '/d /s /c "' + $inner + '"'
    $psi.WorkingDirectory = $s.Root
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.WindowStyle = [System.Diagnostics.ProcessWindowStyle]::Hidden
    $saved = @{}
    $touched = @()
    foreach ($k in @($script:VodkaManagedKeys)) {
        $u = $k.ToUpperInvariant()
        if (-not $saved.ContainsKey($u)) {
            $saved[$u] = @{ Name = $k; Value = [Environment]::GetEnvironmentVariable($k, 'Process') }
            $touched += $k
        }
    }
    foreach ($k in @($plan.Env.Keys)) {
        $u = $k.ToUpperInvariant()
        if (-not $saved.ContainsKey($u)) {
            $saved[$u] = @{ Name = $k; Value = [Environment]::GetEnvironmentVariable($k, 'Process') }
            $touched += $k
        }
    }
    $proc = $null
    try {
        foreach ($k in $touched) { [Environment]::SetEnvironmentVariable($k, $null, 'Process') }
        foreach ($k in @($plan.Env.Keys)) { [Environment]::SetEnvironmentVariable($k, [string]$plan.Env[$k], 'Process') }
        # Explicit child environment, never persisted into the user's config.
        Set-VodkaRecoveryEnvironment -StartInfo $psi -Mode $recoveryMode -Root $s.Root
        if ($recoveryMode) {
            # Consume durably before launching, including when this window closes mid-game.
            $recoveryState.Pending = ''
            Save-VodkaRecoveryState -Root $s.Root -State $recoveryState
        }
        $proc = [System.Diagnostics.Process]::Start($psi)
    } catch {
        $msg = $_.Exception.Message
        if ($recoveryMode -and -not $proc) {
            $recoveryState.Pending = $recoveryMode
            try { Save-VodkaRecoveryState -Root $s.Root -State $recoveryState } catch {}
        }
        try { [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo iniciar VODKA:`n{0}' $msg), (T 'LarpCity - VODKA')) | Out-Null } catch {}
    } finally {
        foreach ($entry in $saved.Values) {
            try {
                if ($null -eq $entry.Value) { [Environment]::SetEnvironmentVariable($entry.Name, $null, 'Process') }
                else { [Environment]::SetEnvironmentVariable($entry.Name, [string]$entry.Value, 'Process') }
            } catch {}
        }
    }
    if ($proc) {
        $script:VodkaRecoverySession = $recoverySession
        $script:VodkaProc = $proc
        $script:VodkaLaunching = $true
        $script:VodkaLastExit = $null
        $script:VodkaLaunchNote = (T 'Iniciando GTA 6 con VODKA...')
        if ($recoveryMode) { $script:VodkaLaunchNote = (T 'Inicio de diagnostico: {0}. Es una prueba, no una reparacion confirmada.' $recoveryMode) }
        $script:VodkaLaunchNoteColor = '#38BDF8'
        Update-VodkaUi
    }
}

function Update-VodkaProcess {
    if ($script:VodkaProc) {
        $exited = $false
        $code = $null
        try { if ($script:VodkaProc.HasExited) { $exited = $true; $code = $script:VodkaProc.ExitCode } } catch { $exited = $true }
        if ($exited) {
            if (Get-VodkaGameProcess) { return }
            # Clear before showing a modal dialog: the WinForms timer can re-enter.
            $endedProc = $script:VodkaProc
            $script:VodkaProc = $null
            $script:VodkaLaunching = $false
            if ($endedProc) { try { $endedProc.Dispose() } catch {} }
            $wasTrial = $false
            $autoRecoveryQueued = $false
            try {
                try { $wasTrial = [bool]$script:VodkaRecoverySession.Trial } catch {}
                $result = Complete-VodkaRecoverySession -Session $script:VodkaRecoverySession -ExitCode $code
                if ($result) {
                    if ($result.Queued) {
                        $autoRecoveryQueued = $true
                        $script:VodkaLaunchNote = (T 'Crash detectado. Reintentando una vez en modo seguro: {0}' $result.Queued) +
                            "`r`n" + (T 'Informe guardado: {0}' $result.Report)
                        $script:VodkaLaunchNoteColor = '#FACC15'
                        Schedule-VodkaAutoRecovery -Mode $result.Queued
                        Update-VodkaUi
                    } else {
                        $message = (T 'Informe guardado: {0}' $result.Report)
                        if ($wasTrial -and $result.Kind -ne 'trial-no-crash') {
                            $message += "`r`n`r`n" + (T 'El intento seguro tambien fallo. No se repetira automaticamente.')
                        }
                        [void][System.Windows.Forms.MessageBox]::Show($form, $message, (T 'Diagnostico de VODKA'))
                    }
                }
            } catch {
                [void][System.Windows.Forms.MessageBox]::Show($form, $_.Exception.Message, (T 'Diagnostico de VODKA'))
            }
            $script:VodkaRecoverySession = $null
            $script:VodkaProc = $null
            $script:VodkaLaunching = $false
            if ($null -ne $code) {
                $script:VodkaLastExit = $code
                if ($code -ne 0 -and -not $autoRecoveryQueued) {
                    $g = Get-VodkaGameProcess
                    if (-not $g) {
                        $script:VodkaLaunchNote = (T 'VODKA termino con codigo {0}. Revisa el log: {1}' $code $script:VodkaLaunchLog)
                        $script:VodkaLaunchNoteColor = '#FF6B6B'
                    }
                }
            }
        }
    }
}

function Open-VodkaConfigFile {
    $s = Get-VodkaState
    if (-not $s.Valid -or -not $s.ConfigPath -or -not (Test-Path -LiteralPath $s.ConfigPath -PathType Leaf)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se encontro launcher-config.json en la carpeta VODKA.'), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    try { Start-Process -FilePath 'notepad.exe' -ArgumentList ('"' + $s.ConfigPath + '"') } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo abrir launcher-config.json:`n{0}' $_.Exception.Message), (T 'LarpCity - VODKA')) | Out-Null
    }
}

function Start-VodkaLauncher {
    $s = Get-VodkaState
    if (-not $s.Valid) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No hay una instalacion de VODKA valida.'), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    $exe = Join-Path $s.Root 'vodka-launcher.exe'
    if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se encontro vodka-launcher.exe en {0}.' $s.Root), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    try { Start-Process -FilePath $exe -WorkingDirectory $s.Root | Out-Null } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo abrir VODKA Launcher:`n{0}' $_.Exception.Message), (T 'LarpCity - VODKA')) | Out-Null
    }
}

function Update-VodkaUi {
    if (-not $script:lblVodkaEstado) { return }
    $s = Get-VodkaState
    $script:VodkaState = $s

    if ($s.Valid) {
        if ($s.Version) {
            $script:lblVodkaEstado.Text = ([char]0x2713 + (T ' Instalado v{0}' $s.Version))
        } else {
            $script:lblVodkaEstado.Text = ([char]0x2713 + (T ' Instalado (version desconocida)'))
        }
        $script:lblVodkaEstado.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#4ADE80')
    } elseif ($s.Root) {
        $script:lblVodkaEstado.Text = (T '! Falta vodka.exe o shader-replace')
        $script:lblVodkaEstado.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
    } else {
        $script:lblVodkaEstado.Text = (T 'No instalado')
        $script:lblVodkaEstado.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
    }

    $script:lblVodkaRoot.Text = if ($s.Root) { $s.Root } else { (T 'Sin carpeta VODKA') }
    if ($s.GameOk) {
        $gt = $s.GameDir
        if ($s.GameFromLarpCity) {
            if ($s.GameDirRaw) { $gt = (T '{0} (respaldo LarpCity)' $gt) } else { $gt = (T '{0} (carpeta de LarpCity)' $gt) }
        }
        $script:lblVodkaGame.Text = $gt
        $script:lblVodkaGame.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
    } elseif ($s.GameDirRaw) {
        $script:lblVodkaGame.Text = (T '{0} (sin game_scarlett_master.exe)' $s.GameDirRaw)
        $script:lblVodkaGame.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
    } else {
        $script:lblVodkaGame.Text = (T 'Sin carpeta del juego')
        $script:lblVodkaGame.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
    }

    if ($s.Valid) {
        $pt = $s.ProfileName
        if ($s.ProfileSummary) { $pt = "$pt - $($s.ProfileSummary)" }
        $script:lblVodkaProfile.Text = $pt
        $script:lblVodkaProfile.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
    } else {
        $script:lblVodkaProfile.Text = (T '-')
        $script:lblVodkaProfile.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#9A9A9A')
    }

    $procTxt = (T 'Cerrados')
    $procColor = '#9A9A9A'
    if ($s.Running) {
        $pn = 'vodka.exe'
        $pidTxt = ''
        try {
            if ($s.GameProc) {
                $pn = [string]$s.GameProc.ProcessName
                if ($pn.ToLowerInvariant() -eq 'vodka') { $pn = 'vodka.exe' }
                $pidTxt = (T ' (PID {0})' ([string]$s.GameProc.Id))
            }
        } catch {}
        $procTxt = (T 'EN PARTIDA - {0}{1}' $pn $pidTxt)
        if ($s.LauncherRunning) { $procTxt += (T ' + launcher') }
        $procColor = '#FACC15'
    } elseif ($s.LauncherRunning) {
        $lidTxt = ''
        try { if ($s.LauncherProc) { $lidTxt = (T ' (PID {0})' ([string]$s.LauncherProc.Id)) } } catch {}
        $procTxt = (T 'VODKA Launcher abierto{0}' $lidTxt)
        $procColor = '#38BDF8'
    }
    $script:lblVodkaProcs.Text = $procTxt
    $script:lblVodkaProcs.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($procColor)

    $btnPlay = $script:btnVodkaPlay
    $lblPlay = $script:lblVodkaPlayState
    $lblReady = $script:lblVodkaReady
    $failedNote = ($script:VodkaLaunchNoteColor -eq '#FF6B6B' -and $script:VodkaLaunchNote)
    if ($s.Running) {
        $btnPlay.Text = (T 'TRAER AL FRENTE')
        $btnPlay.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#1D4ED8')
        $btnPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFFFFF')
        $btnPlay.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#2563EB')
        $btnPlay.Enabled = (-not $script:VodkaBusy)
        $elapsedTxt = ''
        try { if ($s.GameProc) { $elapsedTxt = Format-PlayClock -Span ((Get-Date) - $s.GameProc.StartTime) } } catch {}
        if (-not $elapsedTxt) { $elapsedTxt = '00:00' }
        $lblPlay.Text = (T 'En partida con VODKA.`nTiempo: {0}`n`nSi no ves la ventana, pulsa Traer al frente.' $elapsedTxt)
        $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
        if ($script:lblVodkaTime) {
            $script:lblVodkaTime.Text = $elapsedTxt
            $script:lblVodkaTime.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
        }
        $lblReady.Text = (T 'GTA 6 en partida con VODKA. El launcher no modifica la partida, los ajustes ni la configuracion mientras juegas.')
        $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
    } elseif ($script:VodkaLaunching) {
        $btnPlay.Text = (T 'INICIANDO...')
        $btnPlay.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
        $btnPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#7A7A7A')
        $btnPlay.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
        $btnPlay.Enabled = $false
        $lblPlay.Text = (T 'Arrancando vodka.exe...')
        $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#38BDF8')
        $lblReady.Text = (T 'Iniciando GTA 6 con VODKA. El primer arranque tras actualizar puede preparar shaders; espera a que abra la ventana.')
        $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#38BDF8')
    } else {
        $btnPlay.Text = ([char]0x25B6 + '  ' + (T 'JUGAR GTA 6 (VODKA)'))
        $btnPlay.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
        $btnPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#07120B')
        $btnPlay.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#3BE477')
        $btnPlay.Enabled = (-not $script:VodkaBusy)
        if ($failedNote) {
            $lblPlay.Text = (T "No se pudo iniciar GTA 6 con VODKA.`n`nRevisa el log o vuelve a intentar.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF6B6B')
            $lblReady.Text = $script:VodkaLaunchNote
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF6B6B')
        } elseif (-not $s.Valid) {
            $lblPlay.Text = (T "VODKA no esta instalado.`n`nUsa Instalar VODKA a la derecha.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $lblReady.Text = (T 'Sin VODKA no se puede lanzar GTA 6 desde este modo. Instalar VODKA descarga el ZIP oficial de GitHub, verifica su SHA-256 y hace backup antes de copiar.')
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        } elseif (-not $s.GameOk) {
            $lblPlay.Text = (T "Falta la carpeta de GTA 6.`n`nConfigurala en Jugar (LarpCity).")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $lblReady.Text = (T 'VODKA esta instalado, pero no se encontro game_scarlett_master.exe en la carpeta configurada.')
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        } elseif (-not $s.Config) {
            $lblPlay.Text = (T "Falta launcher-config.json.`n`nUsa Actualizar / reparar VODKA.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $lblReady.Text = (T 'VODKA esta instalado pero sin configuracion. La reparacion crea lo minimo sin tocar data, cache ni runtimes.')
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        } else {
            $lblPlay.Text = (T "Listo para lanzar.`n`nUsa la configuracion actual de VODKA.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#A8A8A8')
            $lblReady.Text = (T 'Listo. Al jugar se ejecuta vodka.exe run con la configuracion actual de VODKA (launcher-config.json y el perfil activo), sin cambiar opciones.')
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#A8A8A8')
        }
        if ($script:VodkaBusy) {
            $lblPlay.Text = (T "Operacion en curso.`n`nJugar se habilita al terminar.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#38BDF8')
        }
        if ($script:VodkaAutoRecoveryTimer -and $script:VodkaLaunchNote) {
            $lblPlay.Text = (T "Recuperando el inicio...`n`nSe hara un unico reintento seguro.")
            $lblPlay.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
            $lblReady.Text = $script:VodkaLaunchNote
            $lblReady.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
        }
        if ($script:lblVodkaTime) {
            $script:lblVodkaTime.Text = (T '-')
            $script:lblVodkaTime.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#F0F0F0')
        }
    }

    if ($script:lblVodkaInstalled) {
        if ($s.Valid) {
            if ($s.Version) { $script:lblVodkaInstalled.Text = "v$($s.Version)" } else { $script:lblVodkaInstalled.Text = (T 'Instalada') }
            $script:lblVodkaInstalled.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
        } else {
            $script:lblVodkaInstalled.Text = (T '-')
            $script:lblVodkaInstalled.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#9A9A9A')
        }
    }
    if ($script:lblVodkaLatest) {
        if ($script:VodkaLatest) {
            $ltxt = [string]$script:VodkaLatest.Version
            try { if ($script:VodkaLatest.VersionText) { $ltxt = [string]$script:VodkaLatest.VersionText } } catch {}
            $script:lblVodkaLatest.Text = "v$ltxt"
            $script:lblVodkaLatest.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
        } else {
            $script:lblVodkaLatest.Text = (T 'Sin comprobar')
            $script:lblVodkaLatest.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#9A9A9A')
        }
    }
    $busyOps = [bool]($script:VodkaBusy -or $script:VodkaJob)
    if ($script:btnVodkaUpdate) {
        $script:btnVodkaUpdate.Enabled = (-not $busyOps)
        if ($script:VodkaBusy) {
            $script:btnVodkaUpdate.Text = (T 'Trabajando...')
        } elseif ($s.Valid) {
            $script:btnVodkaUpdate.Text = (T 'Actualizar / reparar VODKA')
        } else {
            $script:btnVodkaUpdate.Text = (T 'Instalar VODKA (ultima version)')
        }
    }
    if ($script:btnVodkaCheck) {
        $script:btnVodkaCheck.Enabled = (-not $busyOps)
        if ($script:VodkaJob -and $script:VodkaJob.Kind -eq 'check') { $script:btnVodkaCheck.Text = (T 'Buscando...') }
        else { $script:btnVodkaCheck.Text = (T 'Buscar actualizacion') }
    }
    if ($script:btnVodkaFolder) { $script:btnVodkaFolder.Enabled = (-not $busyOps) }
    if ($script:btnVodkaMods) { $script:btnVodkaMods.Enabled = (-not $busyOps) }
    if ($script:btnVodkaOpenRoot) { $script:btnVodkaOpenRoot.Enabled = [bool]($s.Root -and (Test-Path -LiteralPath $s.Root -PathType Container)) }
    if ($script:btnVodkaOpenLauncher) {
        $lexe = ''
        if ($s.Valid) { $lexe = Join-Path $s.Root 'vodka-launcher.exe' }
        $script:btnVodkaOpenLauncher.Enabled = [bool]($lexe -and (Test-Path -LiteralPath $lexe -PathType Leaf))
    }
    if ($script:btnVodkaOpenConfig) {
        $script:btnVodkaOpenConfig.Enabled = [bool]($s.Valid -and $s.ConfigPath -and (Test-Path -LiteralPath $s.ConfigPath -PathType Leaf))
    }
}

function Update-PlayClock {
    $session = Get-ActivePlayProcess
    if (-not $session) {
        if ($script:lblSideTime) { $script:lblSideTime.Visible = $false }
        if ($script:lblSideDetail) { $script:lblSideDetail.Location = New-Object System.Drawing.Point(14, 56) }
        if ($script:lblPlayTime) {
            $script:lblPlayTime.Text = (T '-')
            $script:lblPlayTime.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#F0F0F0')
        }
        if ($script:lblVodkaTime -and -not ($script:VodkaState -and $script:VodkaState.Running)) {
            $script:lblVodkaTime.Text = (T '-')
            $script:lblVodkaTime.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#F0F0F0')
        }
        return
    }
    $elapsed = [TimeSpan]::Zero
    try { $elapsed = (Get-Date) - $session.Proc.StartTime } catch {}
    $clock = Format-PlayClock -Span $elapsed
    $yellow = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
    if ($script:lblSideTime) {
        $script:lblSideTime.Text = $clock
        $script:lblSideTime.Visible = $true
    }
    if ($script:lblSideDetail) {
        $script:lblSideDetail.Location = New-Object System.Drawing.Point(14, 80)
        $script:lblSideDetail.Text = if ($session.Kind -eq 'VODKA') { (T 'GTA 6 con VODKA') } else { (T 'launcher v{0} · sesión activa' $script:LauncherVersion) }
    }
    if ($script:lblSideState) {
        $script:lblSideState.Text = if ($session.Kind -eq 'VODKA') { (T 'GTA 6 abierto') } else { (T 'Juego abierto') }
        $script:lblSideState.ForeColor = $yellow
    }
    if ($script:lblPlayTime) {
        $script:lblPlayTime.Text = $clock
        $script:lblPlayTime.ForeColor = $yellow
    }
    if ($session.Kind -eq 'VODKA') {
        if ($script:lblStatusDetail) { $script:lblStatusDetail.Text = (T 'GTA 6 (VODKA): {0}' $clock) }
        if ($script:lblVodkaTime) {
            $script:lblVodkaTime.Text = $clock
            $script:lblVodkaTime.ForeColor = $yellow
        }
        if ($script:lblVodkaPlayState -and $script:VodkaState -and $script:VodkaState.Running) {
            $script:lblVodkaPlayState.Text = (T 'En partida con VODKA.`nTiempo: {0}`n`nSi no ves la ventana, pulsa Traer al frente.' $clock)
        }
    } else {
        if ($script:lblStatusDetail) { $script:lblStatusDetail.Text = (T 'Tiempo: {0}' $clock) }
    }
}

function Select-VodkaFolder {
    if ($script:VodkaBusy -or $script:VodkaJob) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Espera a que termine la operacion de VODKA.'), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    $s = Get-VodkaState
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = (T 'Elige la carpeta de VODKA (debe contener vodka.exe y shader-replace).')
    $dlg.ShowNewFolderButton = $false
    if ($s.Root -and (Test-Path -LiteralPath $s.Root -PathType Container)) { $dlg.SelectedPath = $s.Root }
    if ($dlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }
    $picked = $dlg.SelectedPath
    if (-not (Test-VodkaRoot -Path $picked)) {
        $hits = @()
        try { $hits = @(Get-ChildItem -LiteralPath $picked -Directory -ErrorAction SilentlyContinue | Where-Object { Test-VodkaRoot -Path $_.FullName }) } catch {}
        if ($hits.Count -eq 1) { $picked = $hits[0].FullName }
    }
    if (-not (Test-VodkaRoot -Path $picked)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T "Esa carpeta no parece una instalacion de VODKA.`n`nDebe contener vodka.exe y la carpeta shader-replace.`n`nPara instalar VODKA desde cero usa 'Instalar VODKA (ultima version)'."), (T 'LarpCity - VODKA')) | Out-Null
        return
    }
    $full = $picked
    try { $full = ([System.IO.Path]::GetFullPath($picked)).TrimEnd('\') } catch {}
    $ans = [System.Windows.Forms.MessageBox]::Show($form, (T 'Usar esta carpeta de VODKA?`n`n{0}`n`nSolo guarda la ruta en vodka-root.txt junto al launcher; no mueve ni modifica VODKA.' $full), (T 'LarpCity - VODKA'), [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) { return }
    Save-VodkaRoot -Path $full
    Update-VodkaUi
}

function Copy-LarpModsToVodka {
    $title = (T 'LarpCity - VODKA')
    if ($script:VodkaBusy -or $script:VodkaJob) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Espera a que termine la operación de VODKA antes de copiar mods.'), $title) | Out-Null
        return
    }
    $s = Get-VodkaState
    if (-not $s.Valid -or -not $s.Root) {
        [System.Windows.Forms.MessageBox]::Show($form, (T "No hay una instalación de VODKA válida.`n`nElegí 'Cambiar carpeta VODKA' o instalá VODKA primero."), $title) | Out-Null
        return
    }
    $busy = @(Get-VodkaBusyProcesses)
    if ($busy.Count -gt 0) {
        $msg = (T "Cerrá GTA 6 y VODKA antes de copiar mods.`n`nProcesos abiertos:`n  ") + ($busy -join "`n  ") + (T "`n`nEsta operación no cierra procesos automáticamente.")
        [System.Windows.Forms.MessageBox]::Show($form, $msg, $title, [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        Set-VodkaStatus (T 'Copia de mods cancelada: hay procesos de VODKA o GTA 6 abiertos.') '#FFC857'
        Update-VodkaUi
        return
    }
    if (-not (Test-Path -LiteralPath $ModsDir -PathType Container)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se encontró la carpeta de mods de LarpCity:`n{0}`n`nNo hay nada para copiar.' $ModsDir), $title) | Out-Null
        return
    }
    $srcRoot = $ModsDir
    $dstRoot = Join-Path $s.Root 'mods'
    try { $srcRoot = ([System.IO.Path]::GetFullPath($ModsDir)).TrimEnd('\') } catch {}
    try { $dstRoot = ([System.IO.Path]::GetFullPath($dstRoot)).TrimEnd('\') } catch {}
    if ($srcRoot.Equals($dstRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'La carpeta de mods de LarpCity y la de VODKA son la misma. No se copió nada.'), $title) | Out-Null
        return
    }
    if (Test-Path -LiteralPath $dstRoot -PathType Leaf) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Existe un archivo llamado ''mods'' en la carpeta VODKA:`n{0}`n`nRenombralo o eliminalo para poder crear la carpeta de mods.' $dstRoot), $title) | Out-Null
        return
    }

    $srcFiles = @()
    try {
        $srcFiles = @(Get-ChildItem -LiteralPath $srcRoot -File -Recurse -Force -ErrorAction Stop | Where-Object {
            $_.Name -notmatch '\.(log|disabled)$' -and $_.Name -notmatch '\.bak($|[-.])'
        } | Sort-Object FullName)
    } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo leer la carpeta de mods de LarpCity:`n{0}' $_.Exception.Message), $title, [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        return
    }
    if ($srcFiles.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'No hay archivos de mods para copiar en:`n{0}`n`nSe omiten *.log, *.bak-* y *.disabled.' $srcRoot), $title) | Out-Null
        return
    }

    $dstExists = Test-Path -LiteralPath $dstRoot -PathType Container
    $existing = @()
    $items = @()
    foreach ($f in $srcFiles) {
        $rel = $f.FullName.Substring($srcRoot.Length).TrimStart('\')
        $dst = Join-Path $dstRoot $rel
        if (Test-Path -LiteralPath $dst -PathType Container) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'En VODKA hay una carpeta donde debería ir un archivo de mod:`n{0}`n`nNo se copió nada.' $dst), $title) | Out-Null
            return
        }
        $isExisting = Test-Path -LiteralPath $dst -PathType Leaf
        $item = [pscustomobject]@{ Src = $f.FullName; Dst = $dst; Rel = $rel; Existing = [bool]$isExisting }
        $items += $item
        if ($isExisting) { $existing += $item }
    }
    $newCount = $items.Count - $existing.Count
    $targetNote = if ($dstExists) { (T 'La carpeta mods ya existe: se copia ahí sin borrar otros archivos.') } else { (T 'VODKA no tiene carpeta mods: se crea automáticamente.') }
    $countText = if ($existing.Count -gt 0) { (T 'Archivos: {0} ({1} nuevos, {2} ya existen y se reemplazan).' $items.Count $newCount $existing.Count) } else { (T 'Archivos: {0} (todos nuevos).' $items.Count) }
    $msg = (T '¿Copiar mods de LarpCity a VODKA?`n`nOrigen:`n{0}`n`nDestino:`n{1}`n`n{2}`n`n{3}`nSe omiten *.log, *.bak-* y *.disabled.`n`nSi se reemplaza algo, antes se guarda en backups\vodka-mods-<fecha> dentro de VODKA.`n`nContinuar?' $srcRoot $dstRoot $targetNote $countText)
    $ans = [System.Windows.Forms.MessageBox]::Show($form, $msg, $title, [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) { return }

    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $backupDir = Join-Path $s.Root ("backups\vodka-mods-{0}" -f $stamp)
    $backupMade = $false
    if ($existing.Count -gt 0) {
        Set-VodkaStatus (T 'Respaldando los mods actuales de VODKA...') '#38BDF8'
        Update-VodkaUi
        try { [System.Windows.Forms.Application]::DoEvents() } catch {}
        try {
            foreach ($it in $existing) {
                $bk = Join-Path $backupDir $it.Rel
                $bkParent = Split-Path -Parent $bk
                if ($bkParent) { [System.IO.Directory]::CreateDirectory($bkParent) | Out-Null }
                [System.IO.File]::Copy($it.Dst, $bk, $true)
            }
            $note = @()
            $note += (T 'Backup de mods de VODKA antes de copiar mods de LarpCity')
            $note += ((T 'Fecha: ') + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
            $note += ((T 'Origen: ') + $srcRoot)
            $note += ((T 'Destino: ') + $dstRoot)
            $note += ((T 'Archivos respaldados: ') + (($existing | ForEach-Object { $_.Rel }) -join ', '))
            [System.IO.File]::WriteAllLines((Join-Path $backupDir 'LEEME-BACKUP.txt'), [string[]]$note, (New-Object System.Text.UTF8Encoding($false)))
            $backupMade = $true
        } catch {
            $bmsg = (T 'No se pudo crear el backup de los mods actuales de VODKA:`n{0}`n`nNo se copió nada.' $_.Exception.Message)
            Set-VodkaStatus (T 'Copia de mods cancelada: falló el backup.') '#FF6B6B'
            Update-VodkaUi
            [System.Windows.Forms.MessageBox]::Show($form, $bmsg, $title, [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
            return
        }
    }

    Set-VodkaStatus (T 'Copiando mods de LarpCity a VODKA...') '#38BDF8'
    Update-VodkaUi
    try { [System.Windows.Forms.Application]::DoEvents() } catch {}
    $copied = 0
    $created = (-not $dstExists)
    try {
        [System.IO.Directory]::CreateDirectory($dstRoot) | Out-Null
        foreach ($it in $items) {
            $parent = Split-Path -Parent $it.Dst
            if ($parent -and -not [System.IO.Directory]::Exists($parent)) { [System.IO.Directory]::CreateDirectory($parent) | Out-Null }
            [System.IO.File]::Copy($it.Src, $it.Dst, $true)
            $copied++
        }
    } catch {
        $err = $_.Exception.Message
        $cmsg = (T 'No se pudieron copiar todos los mods a VODKA:`n{0}`n`nArchivos copiados: {1} de {2}.' $err $copied $items.Count)
        if ($backupMade) { $cmsg += (T '`nBackup de lo reemplazado: {0}' $backupDir) }
        Set-VodkaStatus (T 'Error al copiar mods a VODKA.') '#FF6B6B'
        Update-VodkaUi
        [System.Windows.Forms.MessageBox]::Show($form, $cmsg, $title, [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        return
    }

    $lines = @()
    $lines += (T 'Mods copiados a VODKA.')
    $lines += ''
    $lines += (T 'Origen: {0}' $srcRoot)
    $lines += (T 'Destino: {0}' $dstRoot)
    $lines += (T 'Archivos copiados: {0} ({1} nuevos, {2} reemplazados).' $copied $newCount $existing.Count)
    if ($created) { $lines += (T 'Se creó la carpeta mods en VODKA.') }
    if ($backupMade) { $lines += (T 'Backup: {0}' $backupDir) }
    $lines += ''
    $lines += (T 'Al lanzar GTA 6 de nuevo, VODKA carga los mods de la carpeta mods. No se tocaron saves, ajustes ni datos del juego.')
    Set-VodkaStatus ((T "Mods copiados a VODKA ({0} archivos).") -f $copied) '#4ADE80'
    Update-VodkaUi
    [System.Windows.Forms.MessageBox]::Show($form, ($lines -join "`n"), $title, [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
}

# ---------------------------------------------------------------- vodka update/install
# Comprobacion del release oficial en GitHub, descarga con progreso, verificacion
# SHA-256, backup y copia de archivos preservando datos, configuracion y runtimes.

$script:VodkaReleaseApi = 'https://api.github.com/repos/emilianochiny/lumen-runtime-local/releases/latest'
$script:VodkaPackageEntries = @(
    'vodka.exe','vodka-launcher.exe','README.md','CHANGELOG.md','LICENSE',
    'shader-replace','licenses','linux','scripts'
)
$script:VodkaJobTimer = $null
$script:VodkaJobStepping = $false

function Get-VodkaBusyProcesses {
    param([string]$Root = '')
    $list = @()
    $rootPrefix = ''
    if ($Root) {
        try { $rootPrefix = ([System.IO.Path]::GetFullPath($Root)).TrimEnd('\') + '\' } catch { $rootPrefix = '' }
    }
    foreach ($n in @('vodka','vodka-launcher','game_scarlett_master')) {
        $procs = @()
        try { $procs = @(Get-Process -Name $n -ErrorAction SilentlyContinue) } catch { $procs = @() }
        foreach ($p in $procs) {
            if ($rootPrefix) {
                $pp = ''
                try { $pp = [string]$p.Path } catch { $pp = '' }
                if (-not $pp) { continue }
                $full = ''
                try { $full = [System.IO.Path]::GetFullPath($pp) } catch { continue }
                if (-not $full.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)) { continue }
            }
            $list += ("{0}.exe (PID {1})" -f [string]$p.ProcessName, [string]$p.Id)
        }
    }
    return $list
}

function Get-VodkaFileSha256 {
    param([string]$Path)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $fs = $null
    try {
        $fs = [System.IO.File]::OpenRead($Path)
        return (([System.BitConverter]::ToString($sha.ComputeHash($fs)) -replace '-', '').ToLowerInvariant())
    } finally {
        if ($fs) { try { $fs.Dispose() } catch {} }
        try { $sha.Dispose() } catch {}
    }
}

function Get-VodkaZipHashFromSums {
    param([string]$Text, [string]$FileName)
    if (-not $Text) { return '' }
    foreach ($line in ($Text -split "`r?`n")) {
        $t = ([string]$line).Trim()
        if (-not $t) { continue }
        $m = [regex]::Match($t, '^([0-9a-fA-F]{64})\s+\*?(.+)$')
        if (-not $m.Success) { continue }
        $name = $m.Groups[2].Value.Trim().TrimStart('*')
        if ($name -ieq $FileName -or $name.EndsWith('/' + $FileName) -or $name.EndsWith('\' + $FileName)) {
            return $m.Groups[1].Value.ToLowerInvariant()
        }
    }
    return ''
}

function New-VodkaHttpClient {
    param([int]$TimeoutSeconds = 30)
    $handler = New-Object System.Net.Http.HttpClientHandler
    try { $handler.AutomaticDecompression = [System.Net.DecompressionMethods]::GZip -bor [System.Net.DecompressionMethods]::Deflate } catch {}
    $client = New-Object System.Net.Http.HttpClient($handler)
    $client.Timeout = [TimeSpan]::FromSeconds($TimeoutSeconds)
    try { $client.DefaultRequestHeaders.UserAgent.ParseAdd(('LarpCityLauncher/' + [string]$script:LauncherVersion)) } catch {}
    try {
        $client.DefaultRequestHeaders.CacheControl = New-Object System.Net.Http.Headers.CacheControlHeaderValue
        $client.DefaultRequestHeaders.CacheControl.NoCache = $true
    } catch {}
    return $client
}

function Get-VodkaLatestFromResponseTask {
    param($Task)
    $resp = $null
    $body = ''
    try {
        $resp = $Task.GetAwaiter().GetResult()
        if (-not $resp.IsSuccessStatusCode) {
            $statusText = ("{0} {1}" -f [int]$resp.StatusCode, $resp.ReasonPhrase)
            $apiMsg = ''
            try {
                $bodyErr = $resp.Content.ReadAsStringAsync().GetAwaiter().GetResult()
                $jErr = $bodyErr | ConvertFrom-Json
                if ($jErr -and $jErr.message) { $apiMsg = [string]$jErr.message }
            } catch {}
            if ($apiMsg) { throw ((T 'GitHub respondio {0}: {1}' $statusText $apiMsg)) }
            throw ((T 'GitHub respondio {0}.' $statusText))
        }
        $body = $resp.Content.ReadAsStringAsync().GetAwaiter().GetResult()
    } finally {
        if ($resp) { try { $resp.Dispose() } catch {} }
    }
    $rel = $null
    try { $rel = $body | ConvertFrom-Json } catch { throw (T 'GitHub devolvio una respuesta que no es JSON valido.') }
    if (-not $rel) { throw (T 'GitHub devolvio una respuesta vacia.') }
    $tag = ''
    try { $tag = [string]$rel.tag_name } catch {}
    $ver = ConvertTo-VodkaVersion -Text $tag
    if (-not $ver) { throw (T 'El release de GitHub no tiene una version valida (tag ''{0}'').' $tag) }
    $zip = $null
    $sums = $null
    $assets = @()
    try { $assets = @($rel.assets) } catch {}
    foreach ($a in $assets) {
        $n = ''
        try { $n = [string]$a.name } catch {}
        if ($n -ieq 'vodka-win64.zip') { $zip = $a }
        elseif ($n -ieq 'SHA256SUMS.txt') { $sums = $a }
    }
    if (-not $zip) { throw (T 'El release {0} no incluye vodka-win64.zip.' $tag) }
    if (-not $sums) { throw (T 'El release {0} no incluye SHA256SUMS.txt.' $tag) }
    $zipUrl = ''
    $sumsUrl = ''
    try { $zipUrl = [string]$zip.browser_download_url } catch {}
    try { $sumsUrl = [string]$sums.browser_download_url } catch {}
    if (-not $zipUrl) { throw (T 'El release {0} no tiene URL de descarga para vodka-win64.zip.' $tag) }
    if (-not $sumsUrl) { throw (T 'El release {0} no tiene URL de descarga para SHA256SUMS.txt.' $tag) }
    $digest = ''
    try { if ($zip.digest) { $digest = [string]$zip.digest } } catch {}
    $size = 0L
    try { if ($zip.size) { $size = [long]$zip.size } } catch {}
    $verText = ($tag -replace '^[vV]', '').Trim()
    if (-not $verText) { $verText = $ver.ToString() }
    return [pscustomobject]@{
        Version = $ver
        VersionText = $verText
        Tag = $tag
        ZipUrl = $zipUrl
        ZipSize = $size
        ZipDigest = $digest
        SumsUrl = $sumsUrl
        CheckedAt = (Get-Date)
    }
}

function Copy-VodkaTree {
    param([string]$Source, [string]$Destination)
    $src = ([System.IO.Path]::GetFullPath($Source)).TrimEnd('\')
    [System.IO.Directory]::CreateDirectory($Destination) | Out-Null
    foreach ($d in @(Get-ChildItem -LiteralPath $src -Directory -Recurse -Force -ErrorAction SilentlyContinue)) {
        $rel = $d.FullName.Substring($src.Length).TrimStart('\')
        if ($rel) { [System.IO.Directory]::CreateDirectory((Join-Path $Destination $rel)) | Out-Null }
    }
    foreach ($f in @(Get-ChildItem -LiteralPath $src -File -Recurse -Force -ErrorAction SilentlyContinue)) {
        $rel = $f.FullName.Substring($src.Length).TrimStart('\')
        $dst = Join-Path $Destination $rel
        $parent = Split-Path -Parent $dst
        if ($parent -and -not [System.IO.Directory]::Exists($parent)) { [System.IO.Directory]::CreateDirectory($parent) | Out-Null }
        [System.IO.File]::Copy($f.FullName, $dst, $true)
    }
}

function Expand-VodkaZipSafe {
    param([string]$ZipPath, [string]$Destination)
    try { Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction SilentlyContinue } catch {}
    if (-not (Test-Path -LiteralPath $Destination -PathType Container)) {
        [System.IO.Directory]::CreateDirectory($Destination) | Out-Null
    }
    $destRoot = ([System.IO.Path]::GetFullPath($Destination)).TrimEnd('\') + '\'
    $zip = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        foreach ($entry in $zip.Entries) {
            $rel = ([string]$entry.FullName) -replace '/', '\'
            if (-not $rel) { continue }
            if ([System.IO.Path]::IsPathRooted($rel) -or $rel -match '(^|\\)\.\.(\\|$)') {
                throw ((T 'El ZIP contiene una ruta no permitida: {0}' ([string]$entry.FullName)))
            }
            $destPath = [System.IO.Path]::GetFullPath((Join-Path $Destination $rel))
            if (-not $destPath.StartsWith($destRoot, [System.StringComparison]::OrdinalIgnoreCase)) {
                throw ((T 'El ZIP contiene una ruta fuera del destino: {0}' ([string]$entry.FullName)))
            }
            if ($rel.EndsWith('\')) {
                [System.IO.Directory]::CreateDirectory($destPath) | Out-Null
            } else {
                $parent = Split-Path -Parent $destPath
                if ($parent) { [System.IO.Directory]::CreateDirectory($parent) | Out-Null }
                [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $destPath, $true)
            }
        }
    } finally {
        $zip.Dispose()
    }
}

function Get-VodkaMissingRuntimes {
    param([string]$Root)
    $missing = @()
    if (-not (Test-Path -LiteralPath (Join-Path $Root 'D3D12\D3D12Core.dll') -PathType Leaf)) { $missing += 'D3D12' }
    if (-not (Test-Path -LiteralPath (Join-Path $Root 'fsr\amd_fidelityfx_loader_dx12.dll') -PathType Leaf)) { $missing += 'FSR' }
    if (-not (Test-Path -LiteralPath (Join-Path $Root 'SDL3.dll') -PathType Leaf)) { $missing += 'SDL3' }
    return $missing
}

function New-VodkaPortableConfigJson {
    param([string]$Root, [string]$GameDir)
    $paths = [ordered]@{
        gameDir = $GameDir
        larpExe = (Join-Path $Root 'vodka.exe')
        dataDir = (Join-Path $Root 'data')
        cacheDir = (Join-Path $Root 'cache')
        bindings = ''
        shaderReplace = (Join-Path $Root 'shader-replace')
        modsDir = ''
    }
    $launch = [ordered]@{
        console = 'series-s'
        resolution = '1920x1080'
        skipIntro = $true
        streamBudget = $null
        cardBudget = $null
        keptMipsMb = $null
        ultimateEdition = $false
        viceCityPack = $false
        dlssPreset = 'default'
        dlssInt8 = 'off'
        rt = 'hardware'
        mipBias = $null
        subrenderWorkers = 0
        lazyPipelines = $false
        prepareMode = 'full'
        perfOverlay = $false
        hidePipelineBanner = $false
        autoMinimize = $true
        autoRuntimes = $true
        gameLanguage = 'auto'
        ultrawide = $false
        disableNativeMods = $false
        allowTearing = $true
        vsync = $false
        asyncCompute = $true
        weatherFix = $false
        rainFix = $false
        gpuCrashDiagnostics = $false
        dsInput = 'auto'
        dsTriggers = $true
        dsTriggerStrength = 'strong'
        dsLightbar = 'dynamic'
        dsHaptics = $true
        dstorageCacheGb = $null
        useMfgUnlocker = $false
        mfgUnlocker = ''
    }
    $cfg = [ordered]@{
        paths = $paths
        launch = $launch
        activeProfile = 'Default'
        profiles = @{}
        theme = [ordered]@{ preset = 'ember'; colors = @{} }
        language = 'auto'
        rememberWindowState = $true
    }
    return ($cfg | ConvertTo-Json -Depth 8)
}

function Stop-VodkaJob {
    $job = $script:VodkaJob
    $script:VodkaJob = $null
    if ($script:VodkaJobTimer) {
        try { $script:VodkaJobTimer.Stop(); $script:VodkaJobTimer.Dispose() } catch {}
        $script:VodkaJobTimer = $null
    }
    if ($job) {
        foreach ($k in @('FileStream','Stream','Response','Client','DlClient','SumsClient','Process')) {
            $o = $null
            try { $o = $job[$k] } catch {}
            if ($o) {
                try { $o.Dispose() } catch {}
                try { $job[$k] = $null } catch {}
            }
        }
        foreach ($k in @('Request','DlRequest')) {
            $o = $null
            try { $o = $job[$k] } catch {}
            if ($o) {
                try { $o.Dispose() } catch {}
                try { $job[$k] = $null } catch {}
            }
        }
        $tmp = ''
        try { $tmp = [string]$job.TempDir } catch {}
        if ($tmp -and (Test-Path -LiteralPath $tmp -PathType Container)) {
            try {
                $full = [System.IO.Path]::GetFullPath($tmp)
                $base = [System.IO.Path]::GetFullPath([System.IO.Path]::GetTempPath())
                $leaf = Split-Path -Leaf $full
                if ($full.StartsWith($base, [System.StringComparison]::OrdinalIgnoreCase) -and
                    $leaf.StartsWith('larplauncher-vodka-', [System.StringComparison]::OrdinalIgnoreCase)) {
                    Remove-Item -LiteralPath $full -Recurse -Force -ErrorAction SilentlyContinue
                }
            } catch {}
        }
    }
    $script:VodkaBusy = $false
}

function Fail-VodkaJob {
    param([string]$Message, [bool]$ShowBox = $true)
    Stop-VodkaJob
    $script:VodkaBusy = $false
    Update-VodkaUi
    Set-VodkaStatus $Message '#FF6B6B'
    if ($ShowBox) {
        try {
            [System.Windows.Forms.MessageBox]::Show($form, $Message, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        } catch {}
    }
}

function Complete-VodkaJobDone {
    param($Job, [string]$Message, [bool]$Warning = $false)
    $root = ''
    try { $root = [string]$Job.Root } catch {}
    Stop-VodkaJob
    $script:VodkaBusy = $false
    if ($root) {
        try { $script:VodkaRoot = $root } catch {}
    }
    Update-VodkaUi
    if ($Warning) {
        $firstWarn = (T 'Operacion completada con avisos. Revisa el mensaje.')
        $linesW = @($Message -split "`n")
        if ($linesW.Count -gt 0 -and $linesW[0].Trim()) { $firstWarn = (T '{0} (con avisos)' $linesW[0].Trim()) }
        Set-VodkaStatus $firstWarn '#FFC857'
    } else {
        $first = (T 'Operacion completada.')
        $lines = @($Message -split "`n")
        if ($lines.Count -gt 0 -and $lines[0].Trim()) { $first = $lines[0].Trim() }
        Set-VodkaStatus $first '#4ADE80'
    }
    try {
        $icon = if ($Warning) { [System.Windows.Forms.MessageBoxIcon]::Warning } else { [System.Windows.Forms.MessageBoxIcon]::Information }
        [System.Windows.Forms.MessageBox]::Show($form, $Message, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, $icon) | Out-Null
    } catch {}
}

function Update-VodkaCheckStatus {
    $l = $script:VodkaLatest
    if (-not $l) { return }
    $vtxt = [string]$l.VersionText
    if (-not $vtxt) { $vtxt = [string]$l.Version }
    $s = Get-VodkaState
    if (-not $s.Valid) {
        Set-VodkaStatus ((T "Ultima version en GitHub: v{0}. VODKA no esta instalado; usa Instalar VODKA (ultima version).") -f $vtxt) '#FFC857'
        return
    }
    $inst = ConvertTo-VodkaVersion -Text ([string]$s.Version)
    if (-not $inst) {
        Set-VodkaStatus ((T "Ultima version en GitHub: v{0}. No se pudo leer la version instalada de VODKA.") -f $vtxt) '#FFC857'
        return
    }
    if ($l.Version -gt $inst) {
        Set-VodkaStatus ((T "Hay una version nueva: v{0} (instalada: v{1}). Usa Actualizar / reparar VODKA.") -f $vtxt, [string]$s.Version) '#FFC857'
    } elseif ($l.Version -eq $inst) {
        Set-VodkaStatus ((T "VODKA esta al dia: v{0} es la ultima version publicada.") -f [string]$s.Version) '#4ADE80'
    } else {
        Set-VodkaStatus ((T "La version instalada (v{0}) es mas nueva que la publicada (v{1}).") -f [string]$s.Version, $vtxt) '#4ADE80'
    }
}

function Start-VodkaJobTimer {
    if ($script:VodkaJobTimer) {
        try { $script:VodkaJobTimer.Stop(); $script:VodkaJobTimer.Dispose() } catch {}
        $script:VodkaJobTimer = $null
    }
    $t = New-Object System.Windows.Forms.Timer
    $t.Interval = 120
    $t.Add_Tick({ Step-VodkaJob })
    $script:VodkaJobTimer = $t
    $t.Start()
}

function Start-VodkaCheck {
    if ($script:VodkaBusy -or $script:VodkaJob) { return }
    $client = $null
    $req = $null
    try {
        $client = New-VodkaHttpClient -TimeoutSeconds 30
        try { $client.DefaultRequestHeaders.Accept.ParseAdd('application/vnd.github+json') } catch {}
        $req = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Get, $script:VodkaReleaseApi)
        $task = $client.SendAsync($req)
        $script:VodkaJob = @{
            Kind = 'check'; Stage = 'check'; Client = $client; Request = $req; Task = $task
            StartedAt = (Get-Date)
        }
        $client = $null
        $req = $null
        Set-VodkaStatus (T 'Buscando la ultima version de VODKA en GitHub...') '#38BDF8'
        Update-VodkaUi
        Start-VodkaJobTimer
    } catch {
        if ($req) { try { $req.Dispose() } catch {} }
        if ($client) { try { $client.Dispose() } catch {} }
        $msg = (T 'No se pudo iniciar la comprobacion de VODKA:`n{0}' $_.Exception.Message)
        Update-VodkaUi
        Set-VodkaStatus $msg '#FF6B6B'
        try { [System.Windows.Forms.MessageBox]::Show($form, $msg, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null } catch {}
    }
}

function Start-VodkaUpdateJob {
    param([string]$Root, [string]$Mode = 'update', [bool]$SaveRoot = $false, [string]$GameDir = '')
    if ($script:VodkaBusy -or $script:VodkaJob) { return }
    $script:VodkaBusy = $true
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    $tmp = Join-Path ([System.IO.Path]::GetTempPath()) ("larplauncher-vodka-$stamp")
    $client = $null
    $req = $null
    try {
        [System.IO.Directory]::CreateDirectory($tmp) | Out-Null
        $client = New-VodkaHttpClient -TimeoutSeconds 30
        try { $client.DefaultRequestHeaders.Accept.ParseAdd('application/vnd.github+json') } catch {}
        $req = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Get, $script:VodkaReleaseApi)
        $task = $client.SendAsync($req)
        $script:VodkaJob = @{
            Kind = 'apply'; Mode = $Mode; Root = $Root; GameDir = $GameDir; SaveRoot = $SaveRoot
            Stamp = $stamp; TempDir = $tmp; Stage = 'meta'
            Client = $client; Request = $req; Task = $task
            StartedAt = (Get-Date); Total = 0L; ExpectedSize = 0L; LastUi = [DateTime]::MinValue
        }
        $client = $null
        $req = $null
        Set-VodkaStatus (T 'Consultando el ultimo release oficial de VODKA en GitHub...') '#38BDF8'
        Update-VodkaUi
        Start-VodkaJobTimer
    } catch {
        if ($req) { try { $req.Dispose() } catch {} }
        if ($client) { try { $client.Dispose() } catch {} }
        if ($tmp -and (Test-Path -LiteralPath $tmp)) { try { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue } catch {} }
        $script:VodkaBusy = $false
        $msg = (T 'No se pudo iniciar la operacion de VODKA:`n{0}' $_.Exception.Message)
        Update-VodkaUi
        Set-VodkaStatus $msg '#FF6B6B'
        try { [System.Windows.Forms.MessageBox]::Show($form, $msg, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null } catch {}
    }
}

function Start-VodkaUpdateAction {
    if ($script:VodkaBusy -or $script:VodkaJob) { return }
    $s = Get-VodkaState
    if (-not $s.Valid) {
        Start-VodkaInstallAction
        return
    }
    $busy = @(Get-VodkaBusyProcesses)
    if ($busy.Count -gt 0) {
        $msg = (T 'Cierra GTA 6 y VODKA antes de actualizar.`n`nProcesos abiertos:`n  ') + ($busy -join "`n  ") + (T '`n`nEsta operacion no cierra procesos automaticamente. (VODKA Launcher tambien debe estar cerrado.)')
        [System.Windows.Forms.MessageBox]::Show($form, $msg, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        Set-VodkaStatus (T 'Actualizacion cancelada: hay procesos de VODKA o GTA 6 abiertos.') '#FFC857'
        Update-VodkaUi
        return
    }
    $verTxt = if ($s.Version) { "v$($s.Version)" } else { (T 'version desconocida') }
    $msg = (T 'Actualizar / reparar VODKA en:`n`n{0}`nVersion instalada: {1}`n`nSe descarga el ultimo release oficial (vodka-win64.zip y SHA256SUMS.txt), se verifica SHA-256 y se hace backup en backups\vodka-update-<fecha>.`n`nSe reemplazan vodka.exe, vodka-launcher.exe, README.md, CHANGELOG.md, LICENSE, shader-replace y las carpetas del paquete.`n`nSe conservan data, cache, bindings.ini, launcher-config.json, vodka-portable.txt y los runtimes (D3D12, fsr, SDL3.dll).`n`nContinuar?' $s.Root $verTxt)
    $ans = [System.Windows.Forms.MessageBox]::Show($form, $msg, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) { return }
    Start-VodkaUpdateJob -Root $s.Root -Mode 'update' -SaveRoot $false
}

function Start-VodkaInstallAction {
    if ($script:VodkaBusy -or $script:VodkaJob) { return }
    $s = Get-VodkaState
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = (T 'Elige la carpeta donde instalar VODKA (puedes crear una nueva, por ejemplo C:\Games\VODKA).')
    $dlg.ShowNewFolderButton = $true
    if (Test-Path -LiteralPath 'C:\Games' -PathType Container) { $dlg.SelectedPath = 'C:\Games' }
    elseif ($script:GameDir -and (Test-Path -LiteralPath $script:GameDir -PathType Container)) { $dlg.SelectedPath = $script:GameDir }
    if ($dlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }
    $target = ''
    try { $target = ([System.IO.Path]::GetFullPath($dlg.SelectedPath)).TrimEnd('\') } catch { $target = ([string]$dlg.SelectedPath).TrimEnd('\') }
    if (-not $target) { return }
    if ($target.Length -le 3 -and $target -match '^[A-Za-z]:$') {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Elige una carpeta propia para VODKA, no la raiz de una unidad (por ejemplo C:\Games\VODKA).'), 'LarpCity - VODKA') | Out-Null
        return
    }
    if (Test-Path -LiteralPath (Join-Path $target 'game_scarlett_master.exe') -PathType Leaf) {
        [System.Windows.Forms.MessageBox]::Show($form, (T "Esa es la carpeta de GTA 6 (contiene game_scarlett_master.exe).`n`nElige una carpeta propia para VODKA, por ejemplo C:\Games\VODKA."), 'LarpCity - VODKA') | Out-Null
        return
    }
    $childInstalls = @()
    try {
        foreach ($cd in @(Get-ChildItem -LiteralPath $target -Directory -Force -ErrorAction SilentlyContinue)) {
            if (Test-VodkaRoot -Path $cd.FullName) { $childInstalls += $cd.Name }
        }
    } catch {}
    if ($childInstalls.Count -gt 0) {
        [System.Windows.Forms.MessageBox]::Show($form, (T 'Esa carpeta contiene otra instalacion de VODKA ({0}).`n`nElige una carpeta propia para esta instalacion, por ejemplo C:\Games\VODKA, o usa ''Cambiar carpeta VODKA'' para seleccionar la existente.' ($childInstalls -join ', ')), 'LarpCity - VODKA') | Out-Null
        return
    }
    $gameKnown = @()
    if ($s.GameDir) { $gameKnown += [string]$s.GameDir }
    if ($script:GameDir) { $gameKnown += [string]$script:GameDir }
    foreach ($gk in $gameKnown) {
        $gfull = ''
        try { $gfull = ([System.IO.Path]::GetFullPath($gk)).TrimEnd('\') } catch { $gfull = '' }
        if (-not $gfull) { continue }
        if ($gfull -ieq $target -or $gfull.StartsWith($target + '\', [System.StringComparison]::OrdinalIgnoreCase)) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'Esa carpeta es la carpeta de GTA 6 o la contiene (`n{0}`n).`n`nElige una carpeta propia para VODKA, por ejemplo C:\Games\VODKA.' $gfull), 'LarpCity - VODKA') | Out-Null
            return
        }
    }
    $parentCheck = Split-Path -Parent $target
    while ($parentCheck) {
        if (Test-VodkaRoot -Path $parentCheck) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'No instales VODKA dentro de otra instalacion de VODKA:`n{0}`n`nElige una carpeta propia, por ejemplo C:\Games\VODKA.' $parentCheck), 'LarpCity - VODKA') | Out-Null
            return
        }
        $nextParent = Split-Path -Parent $parentCheck
        if (-not $nextParent -or $nextParent -eq $parentCheck) { break }
        $parentCheck = $nextParent
    }
    if (Test-VodkaRoot -Path $target) {
        $ans0 = [System.Windows.Forms.MessageBox]::Show($form, (T 'Esa carpeta ya tiene una instalacion de VODKA valida:`n`n{0}`n`nSe usara como destino y se actualizara / reparara con la ultima version oficial (con backup). Continuar?' $target), 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
        if ($ans0 -ne [System.Windows.Forms.DialogResult]::Yes) { return }
        $busy = @(Get-VodkaBusyProcesses)
        if ($busy.Count -gt 0) {
            [System.Windows.Forms.MessageBox]::Show($form, ((T 'Cierra GTA 6 y VODKA antes de actualizar.`n`nProcesos abiertos:`n  ') + ($busy -join "`n  ")), 'LarpCity - VODKA') | Out-Null
            return
        }
        Save-VodkaRoot -Path $target
        Update-VodkaUi
        Start-VodkaUpdateJob -Root $target -Mode 'update' -SaveRoot $true
        return
    }
    $gameDir = ''
    if ($script:GameDir -and (Test-Path -LiteralPath (Join-Path $script:GameDir 'game_scarlett_master.exe') -PathType Leaf)) { $gameDir = $script:GameDir }
    elseif ($s.GameDir -and (Test-Path -LiteralPath (Join-Path $s.GameDir 'game_scarlett_master.exe') -PathType Leaf)) { $gameDir = $s.GameDir }
    if (-not $gameDir) {
        $gdlg = New-Object System.Windows.Forms.FolderBrowserDialog
        $gdlg.Description = (T 'Elige la carpeta de GTA 6 (debe contener game_scarlett_master.exe).')
        $gdlg.ShowNewFolderButton = $false
        if ($script:GameDir -and (Test-Path -LiteralPath $script:GameDir -PathType Container)) { $gdlg.SelectedPath = $script:GameDir }
        if ($gdlg.ShowDialog($form) -ne [System.Windows.Forms.DialogResult]::OK) { return }
        $picked = $gdlg.SelectedPath
        if (-not $picked -or -not (Test-Path -LiteralPath (Join-Path $picked 'game_scarlett_master.exe') -PathType Leaf)) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'No se encontro game_scarlett_master.exe en:`n{0}`n`nVODKA necesita la carpeta que contiene el ejecutable del juego. Configura la carpeta en Jugar (LarpCity) o en VODKA Launcher y vuelve a intentar.' $picked), 'LarpCity - VODKA') | Out-Null
            return
        }
        try { $gameDir = ([System.IO.Path]::GetFullPath($picked)).TrimEnd('\') } catch { $gameDir = $picked }
    }
    $hasContent = $false
    try { $hasContent = [bool](Get-ChildItem -LiteralPath $target -Force -ErrorAction SilentlyContinue | Select-Object -First 1) } catch {}
    $extra = ''
    if ($hasContent) {
        $extra = "`n`n" + (T 'La carpeta no esta vacia: no se borran archivos ajenos. Si existiera algun archivo con el mismo nombre que el del paquete o la configuracion, se guarda antes en backups\vodka-install-<fecha>.')
    }
    $msg = (T 'Instalar VODKA (ultima version oficial de GitHub) en:`n`n{0}`n`nCarpeta de GTA 6:`n{1}{2}`n`nSe descargan vodka-win64.zip y SHA256SUMS.txt, se verifica SHA-256 y se crea la configuracion portable (launcher-config.json, vodka-portable.txt, data y cache). Si faltan runtimes (D3D12, FSR, SDL3) se descargan con el script oficial de VODKA.`n`nContinuar?' $target $gameDir $extra)
    $ans = [System.Windows.Forms.MessageBox]::Show($form, $msg, 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($ans -ne [System.Windows.Forms.DialogResult]::Yes) { return }
    Start-VodkaUpdateJob -Root $target -Mode 'install' -SaveRoot $true -GameDir $gameDir
}

function Invoke-VodkaApplyJob {
    param($Job)
    $root = ([System.IO.Path]::GetFullPath([string]$Job.Root)).TrimEnd('\')
    $mode = [string]$Job.Mode
    $stamp = [string]$Job.Stamp
    $pkgNames = @($script:VodkaPackageEntries)

    $busy = @()
    if ($mode -eq 'update') { $busy = @(Get-VodkaBusyProcesses) }
    else { $busy = @(Get-VodkaBusyProcesses -Root $root) }
    if ($busy.Count -gt 0) {
        throw ((T 'Hay procesos abiertos que usan VODKA:`n  ') + ($busy -join "`n  ") + (T '`n`nCierra GTA 6 y VODKA (incluido VODKA Launcher) y vuelve a intentar. No se cierran procesos automaticamente.'))
    }
    if ($mode -eq 'update' -and -not (Test-VodkaRoot -Path $root)) {
        throw ((T 'La carpeta VODKA ya no es una instalacion valida: {0}' $root))
    }

    Set-VodkaStatus (T 'Extrayendo el paquete oficial en una carpeta temporal...') '#38BDF8'
    Update-VodkaUi
    try { [System.Windows.Forms.Application]::DoEvents() } catch {}
    $extract = Join-Path ([string]$Job.TempDir) 'extract'
    Expand-VodkaZipSafe -ZipPath ([string]$Job.ZipPath) -Destination $extract
    foreach ($req in @('vodka.exe','vodka-launcher.exe','shader-replace')) {
        if (-not (Test-Path -LiteralPath (Join-Path $extract $req))) {
            throw ((T 'El ZIP oficial no contiene ''{0}'' en la raiz. Se cancela la operacion.' $req))
        }
    }
    $present = @()
    foreach ($name in $pkgNames) {
        if (Test-Path -LiteralPath (Join-Path $extract $name)) { $present += $name }
    }
    if ($mode -eq 'install') {
        if (-not (Test-Path -LiteralPath $root -PathType Container)) { [System.IO.Directory]::CreateDirectory($root) | Out-Null }
    }

    $backupDir = Join-Path $root ("backups\vodka-{0}-{1}" -f $mode, $stamp)
    $extraBackup = @()
    if ($mode -eq 'install') {
        foreach ($x in @('launcher-config.json','vodka-portable.txt')) {
            if (Test-Path -LiteralPath (Join-Path $root $x) -PathType Leaf) { $extraBackup += $x }
        }
    }
    $backupItems = @()
    foreach ($name in $present) {
        if (Test-Path -LiteralPath (Join-Path $root $name)) { $backupItems += $name }
    }
    foreach ($x in $extraBackup) { $backupItems += $x }
    $backupMade = $false
    if ($backupItems.Count -gt 0) {
        Set-VodkaStatus (T 'Creando backup de los archivos actuales...') '#38BDF8'
        try { [System.Windows.Forms.Application]::DoEvents() } catch {}
        foreach ($name in $backupItems) {
            $src = Join-Path $root $name
            $dst = Join-Path $backupDir $name
            if (Test-Path -LiteralPath $src -PathType Container) {
                Copy-VodkaTree -Source $src -Destination $dst
            } else {
                [System.IO.Directory]::CreateDirectory($backupDir) | Out-Null
                [System.IO.File]::Copy($src, $dst, $true)
            }
        }
        $backupMade = $true
        try {
            $prevVer = Get-VodkaVersion -Root $root
            $note = @()
            $note += (T 'Backup de VODKA antes de {0}' $mode)
            $note += (T 'Fecha: {0}' (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
            if ($prevVer) { $note += (T 'Version anterior: {0}' $prevVer) }
            if ($Job.VersionText) { $note += (T 'Version nueva: {0}' ([string]$Job.VersionText)) }
            $note += (T 'Elementos respaldados: {0}' ($backupItems -join ', '))
            [System.IO.File]::WriteAllLines((Join-Path $backupDir 'LEEME-BACKUP.txt'), [string[]]$note, (New-Object System.Text.UTF8Encoding($false)))
        } catch {}
    }

    Set-VodkaStatus (T 'Copiando archivos nuevos...') '#38BDF8'
    try { [System.Windows.Forms.Application]::DoEvents() } catch {}
    $touchedNames = @()
    try {
        foreach ($name in $present) {
            $src = Join-Path $extract $name
            $dst = Join-Path $root $name
            $isSrcDir = (Test-Path -LiteralPath $src -PathType Container)
            $dstExists = (Test-Path -LiteralPath $dst)
            if ($isSrcDir) {
                $touchedNames += $name
                if ($dstExists) { Remove-Item -LiteralPath $dst -Recurse -Force }
                Copy-VodkaTree -Source $src -Destination $dst
            } else {
                if ($dstExists -and (Test-Path -LiteralPath $dst -PathType Container)) { Remove-Item -LiteralPath $dst -Recurse -Force }
                [System.IO.File]::Copy($src, $dst, $true)
                $touchedNames += $name
            }
        }
        if ($mode -eq 'install') {
            foreach ($d in @('data','data\7952987A','cache','cache\shaders','logs')) {
                [System.IO.Directory]::CreateDirectory((Join-Path $root $d)) | Out-Null
            }
            $portable = Join-Path $root 'vodka-portable.txt'
            if (-not (Test-Path -LiteralPath $portable)) {
                $touchedNames += 'vodka-portable.txt'
                [System.IO.File]::WriteAllBytes($portable, [byte[]]@())
            }
            $cfgPath = Join-Path $root 'launcher-config.json'
            $json = New-VodkaPortableConfigJson -Root $root -GameDir ([string]$Job.GameDir)
            $touchedNames += 'launcher-config.json'
            [System.IO.File]::WriteAllText($cfgPath, $json, (New-Object System.Text.UTF8Encoding($false)))
            if (-not (Test-Path -LiteralPath $cfgPath -PathType Leaf)) { throw (T 'No se pudo escribir launcher-config.json.') }
        }
        if (-not (Test-VodkaRoot -Path $root)) {
            throw ((T 'La copia termino pero no se encontro vodka.exe y shader-replace en {0}.' $root))
        }
    } catch {
        $applyMsg = $_.Exception.Message
        $rbErrors = @()
        try {
            foreach ($name in $touchedNames) {
                $dst = Join-Path $root $name
                $bk = Join-Path $backupDir $name
                $hadBackup = ($backupItems -contains $name)
                try {
                    if ($hadBackup) {
                        if (Test-Path -LiteralPath $bk -PathType Container) {
                            if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force }
                            Copy-VodkaTree -Source $bk -Destination $dst
                        } elseif (Test-Path -LiteralPath $bk -PathType Leaf) {
                            if (Test-Path -LiteralPath $dst -PathType Container) { Remove-Item -LiteralPath $dst -Recurse -Force }
                            [System.IO.File]::Copy($bk, $dst, $true)
                        }
                    } else {
                        if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force }
                    }
                } catch { $rbErrors += ("{0}: {1}" -f $name, $_.Exception.Message) }
            }
        } catch {}
        $rbMsg = ''
        if ($backupMade) {
            if ($rbErrors.Count -eq 0) { $rbMsg = (T '`nSe restauro el estado anterior desde el backup.') }
            else { $rbMsg = (T '`nEl backup quedo en {0} (no se pudo restaurar todo: {1})' $backupDir ($rbErrors -join '; ')) }
        } elseif ($rbErrors.Count -gt 0) {
            $rbMsg = (T '`nNo se pudo limpiar del todo la copia parcial: {0}' ($rbErrors -join '; '))
        }
        throw ((T 'Error al copiar los archivos de VODKA: {0}{1}' $applyMsg $rbMsg))
    }

    $newVer = Get-VodkaVersion -Root $root
    $displayVer = [string]$Job.VersionText
    if (-not $displayVer) { $displayVer = $newVer }
    if (-not $displayVer) { $displayVer = (T 'desconocida') }
    $lines = @()
    if ($mode -eq 'update') { $lines += (T 'VODKA actualizado a v{0}.' $displayVer) }
    else { $lines += (T 'VODKA v{0} instalado correctamente.' $displayVer) }
    $lines += (T 'Carpeta: {0}' $root)
    if ($backupMade) { $lines += (T 'Backup: {0}' $backupDir) }
    return [pscustomobject]@{
        Message = ($lines -join "`n")
        Root = $root
        BackupDir = $(if ($backupMade) { $backupDir } else { '' })
        Version = $displayVer
    }
}

function Start-VodkaRuntimeStage {
    param($Job, [string]$AppliedMessage)
    $root = [string]$Job.Root
    $Job.AppliedMessage = $AppliedMessage
    $rtScript = Join-Path $root 'scripts\get-runtimes.ps1'
    if (-not (Test-Path -LiteralPath $rtScript -PathType Leaf)) {
        Complete-VodkaJobDone -Job $Job -Message ($AppliedMessage + (T '`n`nNo se verificaron los runtimes: falta scripts\get-runtimes.ps1.')) -Warning $true
        return
    }
    $ps = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    if (-not (Test-Path -LiteralPath $ps -PathType Leaf)) { $ps = 'powershell.exe' }
    $cmdExe = Join-Path $env:SystemRoot 'System32\cmd.exe'
    if (-not (Test-Path -LiteralPath $cmdExe -PathType Leaf)) { $cmdExe = 'cmd.exe' }
    $logDir = Join-Path $root 'logs'
    try { [System.IO.Directory]::CreateDirectory($logDir) | Out-Null } catch {}
    $outLog = Join-Path $logDir ("vodka-runtimes-{0}.out.log" -f [string]$Job.Stamp)
    $errLog = Join-Path $logDir ("vodka-runtimes-{0}.err.log" -f [string]$Job.Stamp)
    # cmd redirige stdout/stderr a archivos; Start-Process -PassThru con -RedirectStandardOutput
    # deja ExitCode vacio en Windows PowerShell 5.1. El codigo de salida del proceso cmd es el de PowerShell.
    $argLine = '"' + $ps + '" -NoProfile -ExecutionPolicy Bypass -File "' + $rtScript + '" -Destination "' + $root + '" -Components D3D12,FSR,SDL3 > "' + $outLog + '" 2> "' + $errLog + '"'
    $proc = $null
    try {
        $proc = Start-Process -FilePath $cmdExe -ArgumentList ('/d /s /c "' + $argLine + '"') -WorkingDirectory $root -WindowStyle Hidden -PassThru
    } catch {
        Complete-VodkaJobDone -Job $Job -Message ($AppliedMessage + (T '`n`nNo se pudo iniciar el script de runtimes: {0}' $_.Exception.Message)) -Warning $true
        return
    }
    $Job.Process = $proc
    $Job.RtOutLog = $outLog
    $Job.RtErrLog = $errLog
    $Job.Stage = 'runtimes'
    Set-VodkaStatus (T 'Verificando y descargando runtimes (D3D12, FSR, SDL3) con el script oficial...') '#38BDF8'
    Update-VodkaUi
}

function Step-VodkaJob {
    $job = $script:VodkaJob
    if (-not $job) { return }
    if ($script:VodkaJobStepping) { return }
    if ($form.IsDisposed) { Stop-VodkaJob; return }
    $script:VodkaJobStepping = $true
    try {
        if ($job.Kind -eq 'check' -and $job.Stage -eq 'check') {
            if (-not $job.Task -or -not $job.Task.IsCompleted) { return }
            $latest = $null
            $latest = Get-VodkaLatestFromResponseTask -Task $job.Task
            $script:VodkaLatest = $latest
            Stop-VodkaJob
            Update-VodkaUi
            Update-VodkaCheckStatus
            return
        }
        switch ([string]$job.Stage) {
            'meta' {
                if (-not $job.Task -or -not $job.Task.IsCompleted) { return }
                $latest = Get-VodkaLatestFromResponseTask -Task $job.Task
                $script:VodkaLatest = $latest
                $job.Version = $latest.Version
                $job.VersionText = [string]$latest.VersionText
                $job.Tag = [string]$latest.Tag
                $job.ZipUrl = [string]$latest.ZipUrl
                $job.SumsUrl = [string]$latest.SumsUrl
                $job.ZipDigest = [string]$latest.ZipDigest
                if ($job.Request) { try { $job.Request.Dispose() } catch {} }
                $job.Request = $null
                if ($job.Client) { try { $job.Client.Dispose() } catch {} }
                $job.Client = $null
                $sc = New-VodkaHttpClient -TimeoutSeconds 30
                $job.SumsClient = $sc
                $job.SumsTask = $sc.GetStringAsync([string]$job.SumsUrl)
                $job.Stage = 'sums'
                Set-VodkaStatus (T 'Leyendo SHA256SUMS.txt del release oficial...') '#38BDF8'
                return
            }
            'sums' {
                if (-not $job.SumsTask -or -not $job.SumsTask.IsCompleted) { return }
                $sumsTxt = ''
                $sumsTxt = $job.SumsTask.GetAwaiter().GetResult()
                if ($job.SumsClient) { try { $job.SumsClient.Dispose() } catch {} }
                $job.SumsClient = $null
                $expected = Get-VodkaZipHashFromSums -Text $sumsTxt -FileName 'vodka-win64.zip'
                if (-not $expected) { throw (T 'SHA256SUMS.txt no contiene una linea valida para vodka-win64.zip.') }
                $dg = [string]$job.ZipDigest
                if ($dg) {
                    $dm = [regex]::Match($dg.Trim(), '^sha256:([0-9a-fA-F]{64})$')
                    if ($dm.Success) {
                        $dgh = $dm.Groups[1].Value.ToLowerInvariant()
                        if ($dgh -ne $expected) {
                            throw ((T 'El SHA-256 publicado en el release no coincide con SHA256SUMS.txt (asset: {0}, sums: {1}). Se cancela por seguridad.' $dgh $expected))
                        }
                    }
                }
                $job.ExpectedSha = $expected
                $zipPath = Join-Path ([string]$job.TempDir) 'vodka-win64.zip'
                $job.ZipPath = $zipPath
                $fs = New-Object System.IO.FileStream($zipPath, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
                $job.FileStream = $fs
                $dc = New-VodkaHttpClient -TimeoutSeconds 900
                $job.DlClient = $dc
                $dreq = New-Object System.Net.Http.HttpRequestMessage([System.Net.Http.HttpMethod]::Get, [string]$job.ZipUrl)
                $job.DlRequest = $dreq
                $job.RespTask = $dc.SendAsync($dreq, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead)
                $job.Stage = 'dlresp'
                $job.Total = 0L
                $job.ReportedAt = [DateTime]::MinValue
                Set-VodkaStatus (T 'Conectando con GitHub para descargar vodka-win64.zip...') '#38BDF8'
                Update-VodkaUi
                return
            }
            'dlresp' {
                if (-not $job.RespTask -or -not $job.RespTask.IsCompleted) { return }
                $resp = $job.RespTask.GetAwaiter().GetResult()
                $job.Response = $resp
                if (-not $resp.IsSuccessStatusCode) {
                    throw ((T 'No se pudo descargar vodka-win64.zip: GitHub respondio {0} {1}.' ([int]$resp.StatusCode) ([string]$resp.ReasonPhrase)))
                }
                $len = $resp.Content.Headers.ContentLength
                if ($len -and [long]$len -gt 0) { $job.ExpectedSize = [long]$len }
                elseif ($script:VodkaLatest -and [long]$script:VodkaLatest.ZipSize -gt 0) { $job.ExpectedSize = [long]$script:VodkaLatest.ZipSize }
                else { $job.ExpectedSize = 0L }
                $job.StreamTask = $resp.Content.ReadAsStreamAsync()
                $job.Stage = 'dlstream'
                Set-VodkaStatus (T 'Descargando vodka-win64.zip...') '#38BDF8'
                return
            }
            'dlstream' {
                if (-not $job.StreamTask -or -not $job.StreamTask.IsCompleted) { return }
                $ms = $job.StreamTask.GetAwaiter().GetResult()
                if (-not $ms) { throw (T 'GitHub no devolvio contenido para vodka-win64.zip.') }
                $job.Stream = $ms
                $job.Buffer = New-Object byte[] 262144
                $job.ReadTask = $ms.ReadAsync($job.Buffer, 0, $job.Buffer.Length)
                $job.Stage = 'dlread'
                return
            }
            'dlread' {
                if (-not $job.ReadTask -or -not $job.ReadTask.IsCompleted) { return }
                $n = $job.ReadTask.GetAwaiter().GetResult()
                if ($n -le 0) {
                    try { $job.FileStream.Flush() } catch {}
                    if ($job.FileStream) { try { $job.FileStream.Dispose() } catch {} }
                    $job.FileStream = $null
                    if ($job.Stream) { try { $job.Stream.Dispose() } catch {} }
                    $job.Stream = $null
                    if ($job.Response) { try { $job.Response.Dispose() } catch {} }
                    $job.Response = $null
                    if ($job.DlClient) { try { $job.DlClient.Dispose() } catch {} }
                    $job.DlClient = $null
                    if ($job.DlRequest) { try { $job.DlRequest.Dispose() } catch {} }
                    $job.DlRequest = $null
                    $job.Stage = 'verify'
                    Set-VodkaStatus (T 'Descarga completa. Verificando SHA-256...') '#38BDF8'
                    return
                }
                $fs = $job.FileStream
                $fs.Write($job.Buffer, 0, $n)
                $job.Total = [long]$job.Total + [long]$n
                $now = Get-Date
                if (($now - $job.LastUi).TotalMilliseconds -ge 150) {
                    $job.LastUi = $now
                    $txt = (T 'Descargando vodka-win64.zip...')
                    $totalMb = ([double]$job.Total) / 1048576.0
                    if ([long]$job.ExpectedSize -gt 0) {
                        $expMb = ([double]$job.ExpectedSize) / 1048576.0
                        $pct = [int][math]::Floor(($totalMb / $expMb) * 100.0)
                        if ($pct -gt 99) { $pct = 99 }
                        if ($pct -lt 0) { $pct = 0 }
                        $txt = (T 'Descargando VODKA... {0}% ({1:N1} / {2:N1} MB)' $pct $totalMb $expMb)
                    } else {
                        $txt = (T 'Descargando VODKA... {0:N1} MB' $totalMb)
                    }
                    Set-VodkaStatus $txt '#38BDF8'
                }
                $job.ReadTask = $job.Stream.ReadAsync($job.Buffer, 0, $job.Buffer.Length)
                return
            }
            'verify' {
                Set-VodkaStatus (T 'Verificando SHA-256 del ZIP descargado...') '#38BDF8'
                try { [System.Windows.Forms.Application]::DoEvents() } catch {}
                $actual = Get-VodkaFileSha256 -Path ([string]$job.ZipPath)
                $expected = ([string]$job.ExpectedSha).ToLowerInvariant()
                if (-not $actual -or $actual -ne $expected) {
                    throw ((T 'El SHA-256 de vodka-win64.zip no coincide.`nEsperado: {0}`nObtenido: {1}`nSe descarta la descarga.' $expected $actual))
                }
                $job.ZipSha = $actual
                $job.Stage = 'applying'
                try { [System.Windows.Forms.Application]::DoEvents() } catch {}
                $applyRes = Invoke-VodkaApplyJob -Job $job
                if ([string]$job.Mode -eq 'install' -or [bool]$job.SaveRoot) {
                    Save-VodkaRoot -Path ([string]$applyRes.Root)
                }
                $job.AppliedResult = $applyRes
                Start-VodkaRuntimeStage -Job $job -AppliedMessage ([string]$applyRes.Message)
                return
            }
            'runtimes' {
                $p = $job.Process
                if (-not $p) {
                    $missing0 = @(Get-VodkaMissingRuntimes -Root ([string]$job.Root))
                    $msg0 = ([string]$job.AppliedMessage) + (T '`n`nNo se pudo comprobar el proceso de runtimes.')
                    if ($missing0.Count -gt 0) { $msg0 += (T '`nFaltan: {0}' ($missing0 -join ', ')) }
                    Complete-VodkaJobDone -Job $job -Message $msg0 -Warning ($missing0.Count -gt 0 -or $true)
                    return
                }
                $exited = $false
                $code = $null
                try {
                    if ($p.HasExited) { $exited = $true; $code = $p.ExitCode }
                } catch { $exited = $true }
                if (-not $exited) { return }
                $missing = @(Get-VodkaMissingRuntimes -Root ([string]$job.Root))
                if ($code -eq 0 -and $missing.Count -eq 0) {
                    $msg = ([string]$job.AppliedMessage) + (T '`n`nRuntimes D3D12, FSR y SDL3 verificados con el script oficial de VODKA.')
                    Complete-VodkaJobDone -Job $job -Message $msg -Warning $false
                } else {
                    $detail = ''
                    if ($code -ne 0) { $detail = (T 'codigo de salida {0}' $code) }
                    if ($missing.Count -gt 0) {
                        if ($detail) { $detail += '; ' }
                        $detail += (T 'faltan: {0}' ($missing -join ', '))
                    }
                    $msg = ([string]$job.AppliedMessage) + (T '`n`nAviso: no se pudieron verificar todos los runtimes ({0}).`nRevisa el log: {1}`nCuando tengas conexion puedes ejecutar scripts\get-runtimes.ps1 desde la carpeta VODKA.' $detail ([string]$job.RtErrLog))
                    Complete-VodkaJobDone -Job $job -Message $msg -Warning $true
                }
                return
            }
            default { return }
        }
    } catch {
        $ex = $_.Exception
        $msg = ''
        if ($ex -is [System.Threading.Tasks.TaskCanceledException] -or $ex -is [System.OperationCanceledException]) {
            $msg = (T 'Se agoto el tiempo de espera de la conexion con GitHub.')
        } else {
            $msg = [string]$ex.Message
        }
        $kind = ''
        try { $kind = [string]$job.Kind } catch {}
        if ($kind -eq 'check') { $full = (T 'No se pudo comprobar la version de VODKA:`n{0}' $msg) }
        else { $full = (T 'No se pudo completar la operacion de VODKA:`n{0}' $msg) }
        Fail-VodkaJob -Message $full
    } finally {
        $script:VodkaJobStepping = $false
    }
}

$script:PolishMainControls = $true
$form = New-Object System.Windows.Forms.Form
$form.Text = (T 'VODKA/LARP Launcher')
$form.ClientSize = New-Object System.Drawing.Size(1180, 740)
$form.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen
$form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedSingle
$form.MaximizeBox = $false
$form.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
$form.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
$form.Font = New-Object System.Drawing.Font('Segoe UI', 9)
try {
    if (Test-Path -LiteralPath $LarpExe) { $form.Icon = [System.Drawing.Icon]::ExtractAssociatedIcon($LarpExe) }
} catch {}

# --- sidebar
$side = New-Panel -X 0 -Y 0 -W 240 -H 740 -Back '#0F0F0F'
$form.Controls.Add($side)
$side.Controls.Add((New-Panel -X 239 -Y 0 -W 1 -H 740 -Back '#262626'))

$logo = New-Label -Text 'VODKA/LARP' -X 22 -Y 20 -W 200 -H 42 -Size 20 -Color '#FFFFFF' -Bold $true
$logo.Font = New-Object System.Drawing.Font -ArgumentList @('Segoe UI', [single]20, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Point)
$side.Controls.Add($logo)
$side.Controls.Add((New-Label -Text 'LAUNCHER GTA 6 + LARPCITY' -X 24 -Y 62 -W 200 -H 20 -Size 9 -Color '#9A9A9A' -Bold $true))
$badge = New-Panel -X 24 -Y 88 -W 124 -H 22 -Back '#22C55E'
$side.Controls.Add($badge)
$badge.Controls.Add((New-Label -Text 'POR EMILIO C.' -X 0 -Y 0 -W 124 -H 22 -Size 9 -Color '#07120B' -Bold $true -Align 'MiddleCenter'))

$navDefs = @(
    @{ Key = 'play';      Text = ([char]0x25B6 + '   ' + (T 'Jugar'));      Y = 132 },
    @{ Key = 'vodka';     Text = ([char]0x25C6 + '   GTA 6 ' + [char]0x00B7 + ' VODKA'); Y = 176 },
    @{ Key = 'settings';  Text = ([char]0x2699 + '   ' + (T 'Ajustes'));    Y = 220 },
    @{ Key = 'saves';     Text = ([char]0x25A4 + '   ' + (T 'Partidas'));   Y = 264 },
    @{ Key = 'mods';      Text = ([char]0x25C8 + '   ' + (T 'Mods'));       Y = 308 },
    @{ Key = 'system';    Text = ([char]0x25C9 + '   ' + (T 'Sistema'));    Y = 352 },
    @{ Key = 'registros'; Text = ([char]0x2261 + '   ' + (T 'Registros'));  Y = 396 }
)
$script:shellNavs = @{}
foreach ($def in $navDefs) {
    $navButton = New-ShellNav -Text $def.Text -Y $def.Y -Key $def.Key
    $side.Controls.Add($navButton)
    $script:shellNavs[$def.Key] = $navButton
    $navButton.Add_Click({
        param($sender, $e)
        $key = [string]$sender.Tag
        if ($key -eq 'registros') {
            try { Show-HistorySafe } catch {}
        } else {
            try { Set-ShellPage -Key $key } catch {}
        }
    })
}
$script:navIndicator = New-Panel -X 0 -Y 135 -W 3 -H 34 -Back '#22C55E'
$side.Controls.Add($script:navIndicator)
$script:navIndicator.BringToFront()

$sideCard = New-Panel -X 16 -Y 478 -W 208 -H 104 -Back '#171717' -Surface
$side.Controls.Add($sideCard)
$sideCard.Controls.Add((New-Label -Text 'SESIÓN ACTUAL' -X 14 -Y 10 -W 180 -H 18 -Size 9 -Color '#8C8C8C' -Bold $true))
$script:lblSideState = New-Label -Text 'Juego cerrado' -X 14 -Y 28 -W 180 -H 24 -Size 12 -Color '#E8E8E8' -Bold $true
$sideCard.Controls.Add($script:lblSideState)
$script:lblSideTime = New-Label -Text '00:00' -X 14 -Y 51 -W 180 -H 28 -Size 16 -Color '#FACC15' -Bold $true
$script:lblSideTime.Visible = $false
$sideCard.Controls.Add($script:lblSideTime)
$script:lblSideDetail = New-Label -Text ((T 'launcher v{0} · {1}' $script:LauncherVersion $GameVersion)) -X 14 -Y 56 -W 180 -H 18 -Size 8 -Color '#8C8C8C'
$sideCard.Controls.Add($script:lblSideDetail)

$script:lblVersion = New-Label -Text ((T '{0} · launcher v{1}' $GameVersion $script:LauncherVersion)) -X 16 -Y 598 -W 208 -H 18 -Size 9 -Color '#7A7A7A'
$script:lblVersion.AutoEllipsis = $true
$script:lblVersion.Cursor = [System.Windows.Forms.Cursors]::Hand
$side.Controls.Add($script:lblVersion)
$script:tipVersion = New-Object System.Windows.Forms.ToolTip
$script:tipVersion.SetToolTip($script:lblVersion, (T 'Clic para buscar actualizacion'))

$script:btnSideUpdate = New-Button -Text 'Buscar actualización' -X 16 -Y 620 -W 208 -H 36 -Back '#1C1C1C' -Fore '#D8D8D8' -Size 10.5 -Hover '#262626'
$side.Controls.Add($script:btnSideUpdate)
$side.Controls.Add((New-Label -Text 'No toca saves ni caché.' -X 16 -Y 668 -W 200 -H 18 -Size 9 -Color '#7A7A7A'))

# --- header
$script:lblPageTitle = New-Label -Text 'Jugar' -X 272 -Y 12 -W 360 -H 42 -Size 24 -Color '#FFFFFF' -Bold $true
$form.Controls.Add($script:lblPageTitle)
$script:lblPageSub = New-Label -Text 'Estado de la partida y verificación previa' -X 274 -Y 56 -W 620 -H 22 -Size 10.5 -Color '#9A9A9A'
$form.Controls.Add($script:lblPageSub)

$script:lblPill = New-Label -Text ([char]0x25CF + '  ' + (T 'LISTO PARA JUGAR')) -X 918 -Y 26 -W 230 -H 40 -Size 10.5 -Color '#4ADE80' -Bold $true -Align 'MiddleCenter'
$script:lblPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#14351F')
$form.Controls.Add($script:lblPill)

$script:shellCurrentPage = 'play'
$script:lblNvPill = New-Label -Text ([char]0x25CF + '  ' + (T 'AVISO NVIDIA')) -X 650 -Y 26 -W 256 -H 40 -Size 9.5 -Color '#FFC857' -Bold $true -Align 'MiddleCenter'
$script:lblNvPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#3A2E14')
$script:lblNvPill.Cursor = [System.Windows.Forms.Cursors]::Hand
$script:lblNvPill.Visible = $false
$form.Controls.Add($script:lblNvPill)
$script:tipNvPill = New-Object System.Windows.Forms.ToolTip

# --- pages
$script:pageHost = New-Panel -X 240 -Y 96 -W 940 -H 594 -Back '#0B0B0B'
$form.Controls.Add($script:pageHost)
$script:shellPages = @{}
$script:pageMeta = @{
    vodka    = @{ Title = "GTA 6 $([char]0x00B7) VODKA"; Sub = 'Lanzar GTA 6 con VODKA, version instalada, actualizacion e instalacion' }
    play     = @{ Title = 'Jugar';    Sub = 'Estado de la partida y verificación previa' }
    settings = @{ Title = 'Ajustes';  Sub = 'Imagen, rendimiento y archivos del launcher' }
    saves    = @{ Title = 'Partidas'; Sub = 'Guardados, backups e historial de sesiones' }
    mods     = @{ Title = 'Mods';     Sub = 'WorldSmith y complementos instalados' }
    system   = @{ Title = 'Sistema'; Sub = 'Hardware, versiones y diagnóstico' }
}

# --- page: Jugar
$pgPlay = New-ShellPage -Key 'play'
$play = New-Panel -X 28 -Y 16 -W 540 -H 192 -Back '#151515' -Hero
$pgPlay.Controls.Add($play)
$play.Controls.Add((New-Label -Text 'LARPCITY' -X 20 -Y 12 -W 300 -H 28 -Size 18 -Color '#E2FFEF' -Bold $true))
$script:playBtnPage = New-Button -Text ([char]0x25B6 + '  ' + (T 'JUGAR')) -X 20 -Y 70 -W 300 -H 70 -Back '#22C55E' -Fore '#07120B' -Size 21 -Bold $true -Hover '#3BE477'
$play.Controls.Add($script:playBtnPage)
$script:lblPlayProfile = New-Label -Text 'Series S  ·  1080p  ·  FSR Quality  ·  60 fps' -X 20 -Y 42 -W 300 -H 20 -Size 9 -Color '#ACBDB4'
$script:lblPlayProfile.AutoEllipsis = $true
$play.Controls.Add($script:lblPlayProfile)
$play.Controls.Add((New-Label -Text 'ESTADO' -X 344 -Y 38 -W 176 -H 18 -Size 9 -Color '#8C8C8C' -Bold $true))
$script:lblStatus = New-Label -Text 'Listo para jugar' -X 344 -Y 58 -W 176 -H 30 -Size 15 -Color '#FFFFFF' -Bold $true
$play.Controls.Add($script:lblStatus)
$script:lblStatusDetail = New-Label -Text 'El juego está cerrado' -X 344 -Y 92 -W 176 -H 20 -Size 9 -Color '#9A9A9A'
$play.Controls.Add($script:lblStatusDetail)
$play.Controls.Add((New-Label -Text 'RENDIMIENTO' -X 344 -Y 118 -W 176 -H 18 -Size 9 -Color '#8C8C8C' -Bold $true))
$script:lblLastSession = New-Label -Text '-' -X 344 -Y 138 -W 176 -H 22 -Size 10.5 -Color '#F0F0F0'
$script:lblLastSession.AutoEllipsis = $true
$play.Controls.Add($script:lblLastSession)

$checksPanel = New-Panel -X 28 -Y 220 -W 540 -H 358 -Back '#151515' -Surface
$pgPlay.Controls.Add($checksPanel)
$checksPanel.Controls.Add((New-Label -Text 'VERIFICACIÓN PRE-VUELO' -X 20 -Y 14 -W 300 -H 20 -Size 9 -Color '#8C8C8C' -Bold $true))
$btnReview = New-Button -Text 'Revisar' -X 432 -Y 10 -W 92 -H 28 -Back '#212121' -Fore '#E0E0E0' -Size 9 -Hover '#2C2C2C'
$checksPanel.Controls.Add($btnReview)
$script:checkLabels = @()
for ($i = 0; $i -lt 7; $i++) {
    $lbl = New-Label -Text '' -X 20 -Y (54 + ($i * 36)) -W 500 -H 30 -Size 10.5 -Color '#B8B8B8'
    $script:checkLabels += $lbl
    $checksPanel.Controls.Add($lbl)
}
$script:lblCheckSummary = New-Label -Text '' -X 20 -Y 308 -W 500 -H 22 -Size 10.5 -Color '#4ADE80' -Bold $true
$checksPanel.Controls.Add($script:lblCheckSummary)
$checksPanel.Controls.Add((New-Label -Text 'Solo lectura: no modifica partidas, ajustes ni archivos del juego.' -X 20 -Y 334 -W 500 -H 18 -Size 9 -Color '#8C8C8C'))

$cardSesion = New-ShellCard -Title 'PARTIDA' -X 596 -Y 16 -W 316 -H 136
$pgPlay.Controls.Add($cardSesion)
$script:lblSave = Add-ShellRow -Card $cardSesion -Key 'Autoguardado' -Value '-' -Y 38 -KeyW 140 -ValueW 144
$script:lblCrash = Add-ShellRow -Card $cardSesion -Key 'Último crash' -Value '-' -Y 64 -KeyW 140 -ValueW 144
$script:lblPlayTime = Add-ShellRow -Card $cardSesion -Key 'Sesión' -Value '-' -Y 90 -KeyW 140 -ValueW 144
$cardSesion.Controls.Add((New-Label -Text 'La partida se guarda automáticamente.' -X 16 -Y 114 -W 284 -H 18 -Size 9 -Color '#8C8C8C'))

$cardWs = New-ShellCard -Title 'WORLDSMITH' -X 596 -Y 168 -W 316 -H 190
$pgPlay.Controls.Add($cardWs)
$script:lblWsPerf = Add-ShellRow -Card $cardWs -Key 'Perfil' -Value '-' -Y 38 -KeyW 130 -ValueW 154
$script:lblWsWeapons = Add-ShellRow -Card $cardWs -Key 'Armas' -Value '-' -Y 64 -KeyW 130 -ValueW 154
$script:lblWsVehicles = Add-ShellRow -Card $cardWs -Key 'Vehículos' -Value '-' -Y 90 -KeyW 130 -ValueW 154
$script:lblWsKeys = Add-ShellRow -Card $cardWs -Key 'Teclas' -Value 'F8 menú · F6 actuar' -Y 116 -KeyW 130 -ValueW 154
$script:lblWsKeys.Font = New-Object System.Drawing.Font('Segoe UI', 9)
$script:btnMods = New-Button -Text 'Abrir carpeta Mods' -X 16 -Y 144 -W 284 -H 38 -Back '#212121' -Fore '#E8E8E8' -Size 10.5 -Hover '#2C2C2C'
$cardWs.Controls.Add($script:btnMods)
$script:btnMods.BringToFront()

$cardGame = New-ShellCard -Title 'CARPETA DEL JUEGO  ·  GTA 6 XBOX' -X 596 -Y 374 -W 316 -H 160
$pgPlay.Controls.Add($cardGame)
$script:lblGamePath = New-Label -Text '-' -X 16 -Y 36 -W 284 -H 42 -Size 9 -Color '#D8D8D8'
$script:lblGamePath.AutoEllipsis = $true
$cardGame.Controls.Add($script:lblGamePath)
$script:lblGameState = New-Label -Text '' -X 16 -Y 82 -W 284 -H 20 -Size 9 -Color '#9A9A9A'
$cardGame.Controls.Add($script:lblGameState)
$script:btnBrowse = New-Button -Text 'BROWSE' -X 16 -Y 108 -W 284 -H 40 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Bold $true -Hover '#2C2C2C'
$cardGame.Controls.Add($script:btnBrowse)

# --- page: Ajustes
$pgSettings = New-ShellPage -Key 'settings'
$cardImg = New-ShellCard -Title 'IMAGEN' -X 28 -Y 16 -W 560 -H 236
$pgSettings.Controls.Add($cardImg)
$script:lblRes = Add-ShellRow -Card $cardImg -Key 'Resolución' -Value '-' -Y 42 -KeyW 240 -ValueW 272
$script:lblUp = Add-ShellRow -Card $cardImg -Key 'Escalado' -Value '-' -Y 70 -KeyW 240 -ValueW 272
$script:lblFg = Add-ShellRow -Card $cardImg -Key 'Frames extra' -Value '-' -Y 98 -KeyW 240 -ValueW 272
$script:lblFps = Add-ShellRow -Card $cardImg -Key 'Límite' -Value '-' -Y 126 -KeyW 240 -ValueW 272
$script:lblImgVendorNote = New-Label -Text 'Perfil recomendado: AMD usa 1080p + FSR Quality + FG Off; NVIDIA usa DLSS o FSR Quality.' -X 16 -Y 164 -W 528 -H 52 -Size 9 -Color '#8C8C8C'
$cardImg.Controls.Add($script:lblImgVendorNote)

$script:btnGraphics = New-Button -Text 'Abrir ajustes gráficos' -X 28 -Y 268 -W 270 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
$pgSettings.Controls.Add($script:btnGraphics)
$btnSettings = New-Button -Text 'Abrir settings.ini' -X 314 -Y 268 -W 274 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$pgSettings.Controls.Add($btnSettings)

$cardPerf = New-ShellCard -Title 'RENDIMIENTO' -X 28 -Y 326 -W 560 -H 168
$pgSettings.Controls.Add($cardPerf)
[void](Add-ShellRow -Card $cardPerf -Key 'Perfil de juego' -Value 'Series S' -Y 42 -KeyW 240 -ValueW 272)
[void](Add-ShellRow -Card $cardPerf -Key 'Límite de fotogramas' -Value '60 fps' -Y 70 -KeyW 240 -ValueW 272)
[void](Add-ShellRow -Card $cardPerf -Key 'stream_budget' -Value 'default' -Y 98 -KeyW 240 -ValueW 272)
[void](Add-ShellRow -Card $cardPerf -Key 'Margen de pipelines' -Value '8 ms' -Y 126 -KeyW 240 -ValueW 272)
$cardPerf.Controls.Add((New-Label -Text 'El launcher no cambia estos valores por su cuenta.' -X 16 -Y 150 -W 528 -H 18 -Size 9 -Color '#8C8C8C'))

$cardFolders = New-ShellCard -Title 'CARPETAS Y ARCHIVOS' -X 616 -Y 16 -W 276 -H 306
$pgSettings.Controls.Add($cardFolders)
$btnBrowseSettings = New-Button -Text 'Cambiar carpeta GTA 6' -X 16 -Y 44 -W 244 -H 40 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$btnLogs = New-Button -Text 'Abrir carpeta de logs' -X 16 -Y 94 -W 244 -H 40 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$btnLeeme = New-Button -Text 'Abrir LEEME' -X 16 -Y 144 -W 244 -H 40 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$btnBrowseSettingsLarp = New-Button -Text 'Cambiar carpeta LarpCity' -X 16 -Y 194 -W 244 -H 40 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$cardFolders.Controls.AddRange(@($btnBrowseSettings, $btnLogs, $btnLeeme, $btnBrowseSettingsLarp))
$cardFolders.Controls.Add((New-Label -Text 'BROWSE cambia la carpeta de GTA 6. La otra opción cambia LarpCity. Los logs son de solo lectura.' -X 16 -Y 242 -W 244 -H 48 -Size 8.5 -Color '#8C8C8C'))

$cardNote = New-ShellCard -Title 'IMPORTANTE' -X 616 -Y 338 -W 276 -H 156
$pgSettings.Controls.Add($cardNote)
$cardNote.Controls.Add((New-Label -Text 'Los cambios gráficos se aplican al volver a abrir el juego. settings.ini se copia antes de guardar.' -X 16 -Y 44 -W 244 -H 72 -Size 9 -Color '#A0A0A0'))
$cardNote.Controls.Add((New-Label -Text 'No se tocan saves, caché ni opciones de rendimiento.' -X 16 -Y 120 -W 244 -H 32 -Size 9 -Color '#8C8C8C'))

# --- page: Partidas
$pgSaves = New-ShellPage -Key 'saves'
$cardSaves = New-ShellCard -Title 'GUARDADOS' -X 28 -Y 16 -W 420 -H 256
$pgSaves.Controls.Add($cardSaves)
$script:lblSaveCount = Add-ShellRow -Card $cardSaves -Key 'Guardados' -Value '-' -Y 44 -KeyW 150 -ValueW 238
$script:lblLastVram = Add-ShellRow -Card $cardSaves -Key 'VRAM sesión' -Value '-' -Y 72 -KeyW 150 -ValueW 238
$cardSaves.Controls.Add((New-Label -Text 'Carpeta de partidas' -X 16 -Y 108 -W 388 -H 18 -Size 9 -Color '#8C8C8C' -Bold $true))
$lblSavesPath = New-Label -Text $SavesDir -X 16 -Y 128 -W 388 -H 42 -Size 9 -Color '#A0A0A0'
$lblSavesPath.AutoEllipsis = $true
$cardSaves.Controls.Add($lblSavesPath)
$btnSaves = New-Button -Text 'Abrir Saves' -X 16 -Y 198 -W 120 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 9.5 -Hover '#2C2C2C'
$btnImportSaves = New-Button -Text (T 'Traer partidas') -X 144 -Y 198 -W 132 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 9.5 -Bold $true -Hover '#3BE477'
$btnBackups = New-Button -Text 'Abrir Backups' -X 284 -Y 198 -W 120 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 9.5 -Hover '#2C2C2C'
$cardSaves.Controls.AddRange(@($btnSaves, $btnImportSaves, $btnBackups))

$cardBackup = New-ShellCard -Title 'COPIA COMPLETA' -X 464 -Y 16 -W 448 -H 256
$pgSaves.Controls.Add($cardBackup)
$cardBackup.Controls.Add((New-Label -Text 'Copia ajustes y partida en un ZIP con fecha. Solo funciona con el juego cerrado, para no capturar archivos a medio escribir.' -X 16 -Y 44 -W 416 -H 84 -Size 10.5 -Color '#A8A8A8'))
$cardBackup.Controls.Add((New-Label -Text 'Nunca borra ni reemplaza la partida original.' -X 16 -Y 136 -W 416 -H 20 -Size 9 -Color '#8C8C8C'))
$btnBackupAll = New-Button -Text 'Crear backup completo' -X 16 -Y 196 -W 300 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
$cardBackup.Controls.Add($btnBackupAll)

$cardHistory = New-ShellCard -Title 'HISTORIAL' -X 28 -Y 288 -W 884 -H 190
$pgSaves.Controls.Add($cardHistory)
$cardHistory.Controls.Add((New-Label -Text 'Consulta las sesiones, los crashes y el diagnóstico en la consola de Registros. También puedes abrir la carpeta de logs.' -X 16 -Y 44 -W 852 -H 48 -Size 10.5 -Color '#A8A8A8'))
$btnHistory = New-Button -Text 'Abrir Registros' -X 16 -Y 120 -W 220 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$cardHistory.Controls.Add($btnHistory)

# --- page: Mods
$pgMods = New-ShellPage -Key 'mods'
$cardWsPage = New-ShellCard -Title 'WORLDSMITH' -X 28 -Y 16 -W 560 -H 312
$pgMods.Controls.Add($cardWsPage)
$script:lblWsPerf2 = Add-ShellRow -Card $cardWsPage -Key 'Perfil' -Value '-' -Y 46 -KeyW 200 -ValueW 328
$script:lblWsWeapons2 = Add-ShellRow -Card $cardWsPage -Key 'Armas' -Value '-' -Y 76 -KeyW 200 -ValueW 328
$script:lblWsVehicles2 = Add-ShellRow -Card $cardWsPage -Key 'Vehículos' -Value '-' -Y 106 -KeyW 200 -ValueW 328
$script:lblWsKeys2 = Add-ShellRow -Card $cardWsPage -Key 'Teclas' -Value 'F8 menú · F6 actuar' -Y 136 -KeyW 200 -ValueW 328
$btnModsPage = New-Button -Text 'Abrir carpeta Mods' -X 16 -Y 244 -W 300 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
$cardWsPage.Controls.Add($btnModsPage)

$cardWsInfo = New-ShellCard -Title 'CONTROLES Y NOTAS' -X 616 -Y 16 -W 276 -H 312
$pgMods.Controls.Add($cardWsInfo)
$cardWsInfo.Controls.Add((New-Label -Text 'F8  ·  abrir menú' -X 16 -Y 46 -W 244 -H 26 -Size 10.5 -Color '#F0F0F0'))
$cardWsInfo.Controls.Add((New-Label -Text 'F6  ·  actuar sobre la opción marcada' -X 16 -Y 78 -W 244 -H 44 -Size 9 -Color '#A8A8A8'))
$cardWsInfo.Controls.Add((New-Label -Text 'DualSense compatible. Gatillos adaptativos activados.' -X 16 -Y 132 -W 244 -H 66 -Size 9 -Color '#A8A8A8'))
$cardWsInfo.Controls.Add((New-Label -Text 'Perfil Performance, sin maximizar mejoras.' -X 16 -Y 206 -W 244 -H 48 -Size 9 -Color '#8C8C8C'))

$cardWsNote = New-ShellCard -Title 'OPCIONAL' -X 28 -Y 344 -W 884 -H 114
$pgMods.Controls.Add($cardWsNote)
$cardWsNote.Controls.Add((New-Label -Text 'WorldSmith no es obligatorio: si falta, el launcher avisa pero puedes jugar igual. Para instalarlo o actualizarlo, usa la carpeta Mods.' -X 16 -Y 44 -W 852 -H 48 -Size 10.5 -Color '#A8A8A8'))

# --- page: Sistema
$pgSystem = New-ShellPage -Key 'system'
$cardHw = New-ShellCard -Title 'HARDWARE' -X 28 -Y 16 -W 560 -H 266
$pgSystem.Controls.Add($cardHw)
$script:lblGpu = Add-ShellRow -Card $cardHw -Key 'Tarjeta gráfica' -Value '-' -Y 42 -KeyW 200 -ValueW 328
$script:lblVram = Add-ShellRow -Card $cardHw -Key 'VRAM' -Value '-' -Y 70 -KeyW 200 -ValueW 328
$script:lblRam = Add-ShellRow -Card $cardHw -Key 'RAM' -Value '-' -Y 98 -KeyW 200 -ValueW 328
$script:lblCpu = Add-ShellRow -Card $cardHw -Key 'CPU' -Value '-' -Y 126 -KeyW 200 -ValueW 328
$script:lblOs = Add-ShellRow -Card $cardHw -Key 'Sistema operativo' -Value '-' -Y 154 -KeyW 200 -ValueW 328
$script:lblCompat = Add-ShellRow -Card $cardHw -Key 'Estado' -Value '-' -Y 182 -KeyW 200 -ValueW 328 -ValueColor '#4ADE80'
$script:lblHeaderHw = New-Label -Text 'Detectando hardware...' -X 16 -Y 218 -W 528 -H 30 -Size 9 -Color '#8C8C8C'
$script:lblHeaderHw.AutoEllipsis = $true
$cardHw.Controls.Add($script:lblHeaderHw)
$script:lblRuntimeHw = New-Label -Text 'Runtimes: FSR ? · FSR-FG ? · DLSS ? · DLSS-FG ?' -X 16 -Y 242 -W 528 -H 18 -Size 8.5 -Color '#7A7A7A'
$script:lblRuntimeHw.AutoEllipsis = $true
$cardHw.Controls.Add($script:lblRuntimeHw)

$cardLauncher = New-ShellCard -Title 'LAUNCHER' -X 616 -Y 16 -W 276 -H 266
$pgSystem.Controls.Add($cardLauncher)
[void](Add-ShellRow -Card $cardLauncher -Key 'Launcher' -Value ("v" + $script:LauncherVersion) -Y 44 -KeyW 110 -ValueW 134)
[void](Add-ShellRow -Card $cardLauncher -Key 'Juego' -Value $GameVersion -Y 72 -KeyW 110 -ValueW 134)
[void](Add-ShellRow -Card $cardLauncher -Key 'Perfil' -Value $(if ($ProfileName) { $ProfileName } else { 'Series S' }) -Y 100 -KeyW 110 -ValueW 134)
$btnUpdateSystem = New-Button -Text 'Buscar actualización' -X 16 -Y 138 -W 244 -H 36 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$btnReviewSystem = New-Button -Text 'Comprobar todo de nuevo' -X 16 -Y 178 -W 244 -H 36 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$btnNewsSystem = New-Button -Text 'Ver novedades' -X 16 -Y 218 -W 244 -H 34 -Back '#1A2B20' -Fore '#4ADE80' -Size 9.5 -Bold $true -Hover '#22402D'
$cardLauncher.Controls.AddRange(@($btnUpdateSystem, $btnReviewSystem, $btnNewsSystem))

$cardSupport = New-ShellCard -Title 'SOPORTE' -X 28 -Y 298 -W 560 -H 200
$pgSystem.Controls.Add($cardSupport)
$cardSupport.Controls.Add((New-Label -Text 'Registros, crashes y diagnóstico del launcher y del juego.' -X 16 -Y 46 -W 528 -H 26 -Size 10.5 -Color '#A8A8A8'))
$btnDiag = New-Button -Text 'Abrir carpeta de diagnósticos' -X 16 -Y 88 -W 260 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$btnHistorySystem = New-Button -Text 'Abrir Registros' -X 288 -Y 88 -W 220 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
$cardSupport.Controls.AddRange(@($btnDiag, $btnHistorySystem))
$btnRecovery = New-Button -Text 'Diagnostico VODKA' -X 16 -Y 144 -W 260 -H 36 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$btnRecoveryCancel = New-Button -Text 'Cancelar prueba pendiente' -X 288 -Y 144 -W 220 -H 36 -Back '#212121' -Fore '#F0F0F0' -Size 9.5 -Hover '#2C2C2C'
$cardSupport.Controls.AddRange(@($btnRecovery, $btnRecoveryCancel))
$btnRecovery.Add_Click({ Show-VodkaRecovery })
$btnRecoveryCancel.Add_Click({
    try {
        $s = Get-VodkaState
        if (-not $s.Valid) { return }
        $rs = Read-VodkaRecoveryState -Root $s.Root
        $rs.Pending = ''
        Save-VodkaRecoveryState -Root $s.Root -State $rs
        [void][System.Windows.Forms.MessageBox]::Show($form, (T 'Prueba pendiente cancelada. El siguiente inicio usara tu configuracion habitual.'), (T 'Diagnostico de VODKA'))
    } catch { [void][System.Windows.Forms.MessageBox]::Show($form, $_.Exception.Message, (T 'Diagnostico de VODKA')) }
})

$cardSysNote = New-ShellCard -Title 'COMPATIBILIDAD' -X 616 -Y 298 -W 276 -H 200
$pgSystem.Controls.Add($cardSysNote)
$cardSysNote.Controls.Add((New-Label -Text '8 GB o más de VRAM recomendado para 1080p.' -X 16 -Y 46 -W 244 -H 54 -Size 10.5 -Color '#A8A8A8'))
$script:lblCompatVendorNote = New-Label -Text 'Perfil recomendado: 1080p, escalado Quality, 60 fps y stream_budget default.' -X 16 -Y 108 -W 244 -H 84 -Size 9 -Color '#A0A0A0'
$cardSysNote.Controls.Add($script:lblCompatVendorNote)

$cardLang = New-ShellCard -Title 'IDIOMA / LANGUAGE' -X 28 -Y 506 -W 884 -H 72
$pgSystem.Controls.Add($cardLang)
$script:btnLangEs = New-Button -Text 'Español' -X 16 -Y 36 -W 150 -H 28 -Back '#212121' -Fore '#F0F0F0' -Size 9.5 -Hover '#2C2C2C'
$script:btnLangEn = New-Button -Text 'English' -X 174 -Y 36 -W 150 -H 28 -Back '#212121' -Fore '#F0F0F0' -Size 9.5 -Hover '#2C2C2C'
$script:lblLangNote = New-Label -Text 'El cambio se aplica al instante: la ventana se vuelve a abrir en el idioma elegido.' -X 344 -Y 36 -W 524 -H 28 -Size 9 -Color '#8C8C8C'
$cardLang.Controls.AddRange(@($script:btnLangEs, $script:btnLangEn, $script:lblLangNote))

function Update-LangUi {
    foreach ($pair in @(@{ Lang = 'es'; Btn = $script:btnLangEs }, @{ Lang = 'en'; Btn = $script:btnLangEn })) {
        $b = $pair.Btn
        if (-not $b) { continue }
        if ($script:UiLang -eq $pair.Lang) {
            $b.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
            $b.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#07120B')
            $b.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#3BE477')
            $b.Font = New-Object System.Drawing.Font('Segoe UI', 9.5, [System.Drawing.FontStyle]::Bold)
        } else {
            $b.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#212121')
            $b.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#F0F0F0')
            $b.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#2C2C2C')
            $b.Font = New-Object System.Drawing.Font('Segoe UI', 9.5, [System.Drawing.FontStyle]::Regular)
        }
    }
}

function Select-UiLanguage {
    param([string]$Lang)
    if ($Lang -ne 'es' -and $Lang -ne 'en') { return }
    if ($Lang -eq $script:UiLang) { return }
    if (-not (Save-UiLanguage -Lang $Lang)) {
        [System.Windows.Forms.MessageBox]::Show($form, (T "No se pudo guardar el idioma en:`n{0}" $script:LangFile), 'LarpCity', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null
        return
    }
    $script:UiLang = $Lang
    Restart-Launcher -SkipIntro
}
Update-LangUi

# --- page: GTA 6 VODKA
$pgVodka = New-ShellPage -Key 'vodka'

$cardVkMain = New-ShellCard -Title 'GTA 6 X VODKA' -X 28 -Y 16 -W 540 -H 200 -Hero
$pgVodka.Controls.Add($cardVkMain)
$script:btnVodkaPlay = New-Button -Text ([char]0x25B6 + '  ' + (T 'JUGAR GTA 6 (VODKA)')) -X 20 -Y 48 -W 300 -H 62 -Back '#22C55E' -Fore '#07120B' -Size 15 -Bold $true -Hover '#3BE477'
$cardVkMain.Controls.Add($script:btnVodkaPlay)
$script:lblVodkaPlayState = New-Label -Text '' -X 340 -Y 38 -W 180 -H 86 -Size 9 -Color '#A8A8A8'
$cardVkMain.Controls.Add($script:lblVodkaPlayState)
$script:lblVodkaReady = New-Label -Text '' -X 20 -Y 116 -W 500 -H 44 -Size 9 -Color '#A8A8A8'
$cardVkMain.Controls.Add($script:lblVodkaReady)
$script:lblVodkaEstado = New-Label -Text 'Detectando VODKA...' -X 20 -Y 164 -W 500 -H 22 -Size 10 -Color '#A8A8A8' -Bold $true
$cardVkMain.Controls.Add($script:lblVodkaEstado)

$cardVkData = New-ShellCard -Title (T 'DATOS DE LA INSTALACION') -X 28 -Y 228 -W 540 -H 220
$pgVodka.Controls.Add($cardVkData)
$script:lblVodkaRoot = Add-ShellRow -Card $cardVkData -Key (T 'Carpeta VODKA') -Value '-' -Y 40 -KeyW 150 -ValueW 358
$script:lblVodkaGame = Add-ShellRow -Card $cardVkData -Key (T 'Carpeta del juego') -Value '-' -Y 66 -KeyW 150 -ValueW 358
$script:lblVodkaProfile = Add-ShellRow -Card $cardVkData -Key (T 'Perfil activo') -Value '-' -Y 92 -KeyW 150 -ValueW 358
$script:lblVodkaProcs = Add-ShellRow -Card $cardVkData -Key 'Procesos' -Value 'Cerrados' -Y 118 -KeyW 150 -ValueW 358
$script:lblVodkaInstalled = Add-ShellRow -Card $cardVkData -Key (T 'Version instalada') -Value '-' -Y 144 -KeyW 150 -ValueW 358
$script:lblVodkaLatest = Add-ShellRow -Card $cardVkData -Key (T 'Ultima version') -Value (T 'Sin comprobar') -Y 170 -KeyW 150 -ValueW 358
$script:lblVodkaTime = Add-ShellRow -Card $cardVkData -Key (T 'Tiempo de juego') -Value '-' -Y 196 -KeyW 150 -ValueW 358

$cardVkNotes = New-ShellCard -Title 'NOTAS' -X 28 -Y 452 -W 540 -H 132
$pgVodka.Controls.Add($cardVkNotes)
$cardVkNotes.Controls.Add((New-Label -Text 'Jugar usa la configuracion actual de VODKA (launcher-config.json y el perfil activo): mismos argumentos, entorno y carpeta de trabajo que VODKA Launcher. El launcher no cambia opciones, no toca saves ni datos del juego.' -X 16 -Y 34 -W 508 -H 48 -Size 9 -Color '#A8A8A8'))
$cardVkNotes.Controls.Add((New-Label -Text 'Actualizar / reparar descarga solo el release oficial de github.com/emilianochiny/lumen-runtime-local, verifica SHA-256, hace backup y conserva data, cache, bindings.ini, launcher-config.json, vodka-portable.txt y runtimes. Nunca cierra procesos abiertos.' -X 16 -Y 84 -W 508 -H 48 -Size 9 -Color '#8C8C8C'))

$cardVkUpd = New-ShellCard -Title (T 'ACTUALIZAR / INSTALAR') -X 596 -Y 16 -W 316 -H 300
$pgVodka.Controls.Add($cardVkUpd)
$cardVkUpd.Controls.Add((New-Label -Text 'Buscar actualizacion consulta el ultimo release oficial en GitHub. Actualizar / reparar (o Instalar si no hay VODKA) descarga vodka-win64.zip y SHA256SUMS.txt, verifica el SHA-256 y aplica con backup.' -X 16 -Y 36 -W 284 -H 78 -Size 9 -Color '#A8A8A8'))
$script:btnVodkaCheck = New-Button -Text 'Buscar actualizacion' -X 16 -Y 122 -W 284 -H 38 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$cardVkUpd.Controls.Add($script:btnVodkaCheck)
$script:btnVodkaUpdate = New-Button -Text 'Actualizar / reparar VODKA' -X 16 -Y 166 -W 284 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
$cardVkUpd.Controls.Add($script:btnVodkaUpdate)
$script:lblVodkaUpdState = New-Label -Text 'Sin comprobar. Usa Buscar actualizacion, o Actualizar / reparar VODKA (Instalar si todavia no lo tienes).' -X 16 -Y 214 -W 284 -H 78 -Size 9 -Color '#A8A8A8'
$cardVkUpd.Controls.Add($script:lblVodkaUpdState)

$cardVkFiles = New-ShellCard -Title (T 'CARPETAS Y ARCHIVOS') -X 596 -Y 328 -W 316 -H 256
$pgVodka.Controls.Add($cardVkFiles)
$script:btnVodkaFolder = New-Button -Text 'Cambiar carpeta VODKA' -X 16 -Y 40 -W 284 -H 34 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$script:btnVodkaOpenRoot = New-Button -Text 'Abrir carpeta VODKA' -X 16 -Y 80 -W 284 -H 34 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$script:btnVodkaOpenLauncher = New-Button -Text 'Abrir VODKA Launcher' -X 16 -Y 120 -W 284 -H 34 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$script:btnVodkaOpenConfig = New-Button -Text 'Abrir launcher-config.json' -X 16 -Y 160 -W 284 -H 34 -Back '#212121' -Fore '#F0F0F0' -Size 10 -Hover '#2C2C2C'
$script:btnVodkaMods = New-Button -Text 'Copiar mods de LarpCity a VODKA' -X 16 -Y 200 -W 284 -H 34 -Back '#22C55E' -Fore '#07120B' -Size 10 -Bold $true -Hover '#3BE477'
$cardVkFiles.Controls.AddRange(@($script:btnVodkaFolder, $script:btnVodkaOpenRoot, $script:btnVodkaOpenLauncher, $script:btnVodkaOpenConfig, $script:btnVodkaMods))
# --- bottom bar
$bottom = New-Panel -X 240 -Y 690 -W 940 -H 50 -Back '#0F0F0F'
$form.Controls.Add($bottom)
$bottom.Controls.Add((New-Panel -X 0 -Y 0 -W 940 -H 1 -Back '#262626'))
$script:lblFooter = New-Label -Text 'No toca saves ni caché. Gráficos y BROWSE escriben con backup.' -X 32 -Y 9 -W 680 -H 32 -Size 10.5 -Color '#9A9A9A'
$bottom.Controls.Add($script:lblFooter)
$script:playBtn = New-Button -Text ([char]0x25B6 + '  ' + (T 'JUGAR')) -X 736 -Y 5 -W 180 -H 40 -Back '#22C55E' -Fore '#07120B' -Size 12 -Bold $true -Hover '#3BE477'
$bottom.Controls.Add($script:playBtn)
$script:PolishMainControls = $false

function Set-OpaqueLabelBackgrounds {
    param($Parent)
    foreach ($c in $Parent.Controls) {
        if ($c -is [System.Windows.Forms.Label] -and $c.BackColor -eq [System.Drawing.Color]::Transparent -and
            $Parent -isnot [VodkaSurface]) {
            $c.BackColor = $Parent.BackColor
        }
        if ($c.HasChildren) { Set-OpaqueLabelBackgrounds -Parent $c }
    }
}

Set-ShellPage -Key 'play'
Set-OpaqueLabelBackgrounds -Parent $form

# ---------------------------------------------------------------- state

$script:launcherProc = $null
$script:launching = $false
$script:lastExit = $null
$script:sysCache = $null
$script:sysCacheAt = [DateTime]::MinValue
$script:historyRecorded = $false
$script:historyForm = $null
$script:gfxForm = $null
$script:gfxTimer = $null
$script:gfxState = $null
$script:gfxScaler = $null
$script:gfxScalerValues = $null
$script:gfxMode = $null
$script:gfxModeValues = $null
$script:gfxFg = $null
$script:gfxFgValues = $null
$script:gfxGenInfo = $null
$script:gfxStatus = $null
$script:gfxStatusPanel = $null
$script:gfxSave = $null
$script:nvNoticeDiag = $null

function Update-NvNotice {
    param($Diag)
    if (-not $script:lblNvPill) { return }
    if (-not $Diag -or -not $Diag.Show) {
        $script:nvNoticeDiag = $null
        if ($script:lblNvPill.Visible) { $script:lblNvPill.Visible = $false }
        return
    }
    $fg = '#FFC857'
    $bg = '#3A2E14'
    if ($Diag.Severity -eq 'err') { $fg = '#FF6B6B'; $bg = '#3A1A1E' }
    $script:lblNvPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml($bg)
    $script:lblNvPill.ForeColor = [System.Drawing.ColorTranslator]::FromHtml($fg)
    $script:lblNvPill.Text = $Diag.PillText
    $script:nvNoticeDiag = $Diag
    if ($script:tipNvPill) {
        try { $script:tipNvPill.SetToolTip($script:lblNvPill, ($Diag.Title + (T ' · Clic para revisar.'))) } catch {}
    }
    $showIt = ($script:shellCurrentPage -eq 'play')
    if ($script:lblNvPill.Visible -ne $showIt) { $script:lblNvPill.Visible = $showIt }
}

function Update-All {
    try {
        $res    = Get-IniValue -Path $Settings -Key 'resolution'
        $up     = Get-IniValue -Path $Settings -Key 'upscaler'
        $mode   = Get-IniValue -Path $Settings -Key 'upscaler_mode'
        $fg     = Get-IniValue -Path $Settings -Key 'frame_generation'
        $fgen   = Get-IniValue -Path $Settings -Key 'frame_generator'
        $fpsCap = Get-IniValue -Path $Options -Key 'frame_rate'
        $budget = Get-IniValue -Path $Options -Key 'stream_budget'
        $perf   = Get-IniValue -Path $WsSettings -Key 'perf'

        $resTxt = if ($res) { $res } else { '-' }
        $upName = switch ($up) {
            'fsr'     { 'FSR' }
            'dlss'    { 'DLSS' }
            'dittosr' { 'DittoSR' }
            'off'     { 'Off' }
            default   { '-' }
        }
        $modeName = if ($mode) { $mode.Substring(0, 1).ToUpperInvariant() + $mode.Substring(1) } else { '' }
        $upTxt = if ($up -eq 'off') { 'Off' } elseif ($up) { "$upName · $modeName" } else { '-' }
        $fgenName = switch ($fgen) {
            'dlss'  { (T 'DLSS FG') }
            'fsr'   { (T 'FSR FG') }
            'mvfg'  { 'MVFG' }
            'ditto' { (T 'DittoSR FG') }
            default { '' }
        }
        $fgTxt = if (-not $fg) { '-' } elseif ($fg -eq 'off') { 'Off' } else { if ($fgenName) { "$fg · $fgenName" } else { $fg } }
        $fpsTxt = if ($fpsCap) { "$fpsCap fps" } else { '-' }

        $perfName = switch ($perf) {
            '2' { (T 'Performance · 382 m') }
            '1' { 'Balanced' }
            '0' { 'Stock' }
            default { if ($perf) { "Perfil $perf" } else { '-' } }
        }
        $perfShort = switch ($perf) {
            '2' { 'Performance' }
            '1' { 'Balanced' }
            '0' { 'Stock' }
            default { if ($perf) { "perf=$perf" } else { '-' } }
        }

        $wc = Get-ListCount -Path $Weapons
        $vc = Get-ListCount -Path $Vehicles

        $saveFiles = @(Get-ChildItem -LiteralPath $SavesDir -Recurse -File -ErrorAction SilentlyContinue)
        $lastSave = $saveFiles | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        $saveTxt = if ($lastSave) { Format-When -When $lastSave.LastWriteTime } else { (T 'Sin datos') }
        $saveCountTxt = if ($saveFiles.Count -gt 0) {
            (T '{0} archivos · {1:N1} MB') -f $saveFiles.Count, ((($saveFiles | Measure-Object Length -Sum).Sum) / 1MB)
        } else { '-' }

        $vram = Get-LastVramInfo
        $vramTxt = if ($vram) { '{0:N1} / {1:N1} GB' -f ($vram.Used / 1024), ($vram.Budget / 1024) } else { '-' }

        $crash = Get-LastCrashInfo
        $crashTxt = if ($crash) {
            $code = if ($crash.Code -eq '0x887A0006') { 'GPU' } elseif ($crash.Code) { $crash.Code } else { 'GPU' }
            "$(Format-When -When $crash.Time) · $code"
        } else { (T 'Ninguno') }

        $stats = Get-LastSessionStats
        $statsTxt = if ($stats) { (T '{0:N1} fps · {1:N0} draws') -f $stats.Fps, $stats.Draws } else { '-' }

        # system card
        $snap = Get-SystemSnapshot
        $script:lblHeaderHw.Text = if ($snap -and $snap.Gpu) {
            if ($snap.Cpu) { "$($snap.Gpu.Name) · $($snap.Cpu)" } else { $snap.Gpu.Name }
        } else { (T 'Hardware no detectado') }
        $runtimeMark = [char]0x2713
        $runtimeMissing = [char]0x2717
        $runtimeItems = @(
            $(if (Test-Path -LiteralPath $FsrDll) { "FSR $runtimeMark" } else { "FSR $runtimeMissing" }),
            $(if (Test-Path -LiteralPath $FsrFgDll) { "FSR-FG $runtimeMark" } else { "FSR-FG $runtimeMissing" }),
            $(if (Test-Path -LiteralPath $DlssDll) { "DLSS $runtimeMark" } else { "DLSS $runtimeMissing" }),
            $(if (Test-Path -LiteralPath $DlssgDll) { "DLSS-FG $runtimeMark" } else { "DLSS-FG $runtimeMissing" })
        )
        $script:lblRuntimeHw.Text = (T 'Runtimes: {0}' ($runtimeItems -join ' · '))
        if ($snap -and $snap.Gpu) {
            $vramGb = $snap.Gpu.VramBytes / 1GB
            $ramGb  = $snap.RamTotal / 1GB
            $freeGb = $snap.RamFree / 1GB
            $script:lblGpu.Text  = $snap.Gpu.Name
            $script:lblVram.Text = '{0:N1} GB' -f $vramGb
            $script:lblRam.Text  = (T '{0:N1} GB · {1:N1} libres') -f $ramGb, $freeGb
            if ($vramGb -ge 8) {
                $script:lblCompat.Text = [char]0x2713 + (T ' Compatible')
                $script:lblCompat.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
            } elseif ($vramGb -ge 6) {
                $script:lblCompat.Text = (T '! VRAM justa')
                $script:lblCompat.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            } else {
                $script:lblCompat.Text = [char]0x2717 + (T ' No compatible')
                $script:lblCompat.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF6B6B')
            }
        } else {
            $script:lblGpu.Text = (T 'No detectada')
            $script:lblVram.Text = (T '-')
            $script:lblRam.Text = (T '-')
            $script:lblCompat.Text = [char]0x2717 + (T ' Sin GPU')
            $script:lblCompat.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF6B6B')
        }
        $script:lblCpu.Text = if ($snap -and $snap.Cpu) { $snap.Cpu } else { '-' }
        $osVer = [System.Environment]::OSVersion.Version
        $osName = if ($osVer.Build -ge 22000) { (T 'Windows 11') } elseif ($osVer.Major -ge 10) { (T 'Windows 10') } else { 'Windows' }
        $script:lblOs.Text = "$osName · $osVer"

        # game folder card
        $script:lblGamePath.Text = if ($script:GameDir) { $script:GameDir } else { (T 'Sin carpeta seleccionada') }
        if ($script:GameDir -and (Test-Path -LiteralPath $script:GameExe)) {
            $script:lblGamePath.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8ECF4')
            $script:lblGameState.Text = ([char]0x2713 + (T ' game_scarlett_master.exe encontrado'))
            $script:lblGameState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
        } else {
            $script:lblGamePath.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $script:lblGameState.Text = (T '! Elige la carpeta con game_scarlett_master.exe')
            $script:lblGameState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        }

        # labels
        $script:lblRes.Text = $resTxt
        $script:lblUp.Text = $upTxt
        $script:lblFg.Text = $fgTxt
        $script:lblFps.Text = $fpsTxt
        $script:lblPlayProfile.Text = (T 'Series S · {0} · {1} · {2}' $resTxt $upTxt $fpsTxt)
        $script:lblWsPerf.Text = $perfName
        $script:lblWsWeapons.Text = "$wc"
        $script:lblWsVehicles.Text = "$vc"
        $script:lblWsPerf2.Text = $perfName
        $script:lblWsWeapons2.Text = "$wc"
        $script:lblWsVehicles2.Text = "$vc"
        $script:lblSave.Text = $saveTxt
        $script:lblSaveCount.Text = $saveCountTxt
        $script:lblLastVram.Text = $vramTxt
        $script:lblCrash.Text = $crashTxt

        # checks
        $okCore = $script:HasLarpCity -and (Test-Path -LiteralPath $LarpExe) -and (Test-Path -LiteralPath $LaunchPs1)
        $okGameDir = ($script:GameExe -and (Test-Path -LiteralPath $script:GameExe))
        $okWs = Test-Path -LiteralPath $WsDll
        $okFiles = $okCore -and $okGameDir -and $okWs
        if (-not $script:HasLarpCity) {
            Set-Check 0 'warn' 'LarpCity no esta instalado · el launcher sigue disponible para GTA 6 · VODKA'
        } elseif ($okCore -and $okGameDir -and $okWs) {
            Set-Check 0 'ok' 'Archivos del juego y WorldSmith presentes'
        } elseif (-not $okCore) {
            Set-Check 0 'err' 'Faltan archivos del juego (larp.exe / launch.ps1)'
        } elseif (-not $okGameDir) {
            Set-Check 0 'warn' 'Falta elegir la carpeta de GTA 6 Xbox'
        } else {
            Set-Check 0 'warn' 'Archivos del juego presentes · WorldSmith no instalado'
        }

        $isNv = ($snap -and $snap.Gpu -and $snap.Gpu.Vendor -eq 'NVIDIA')
        if ($isNv) {
            $script:lblImgVendorNote.Text = (T 'Perfil NVIDIA recomendado: 1080p, DLSS Quality (o FSR) y FG DLSS/FSR según la GPU.')
            $script:lblCompatVendorNote.Text = (T 'Perfil NVIDIA: 1080p, DLSS o FSR Quality, FG según la RTX, 60 fps y stream_budget default.')
        } elseif ($snap -and $snap.Gpu -and $snap.Gpu.Vendor -eq 'AMD') {
            $script:lblImgVendorNote.Text = (T 'Perfil AMD recomendado: 1080p, FSR Quality y generación de fotogramas desactivada.')
            $script:lblCompatVendorNote.Text = (T 'Perfil AMD: 1080p, FSR Quality, FG Off, 60 fps y stream_budget default.')
        } else {
            $script:lblImgVendorNote.Text = (T 'Perfil recomendado: 1080p con escalado Quality; FG según la GPU.')
            $script:lblCompatVendorNote.Text = (T 'Perfil Series S: 1080p, escalado Quality, 60 fps y stream_budget default.')
        }

        # Aviso NVIDIA: build AMD, shader heap por defecto o DLSS inactivo.
        try {
            $nvDiag = Get-NvDiagnosis -Snap $snap -Upscaler $up -Mode $mode
            Update-NvNotice -Diag $nvDiag
        } catch {
            Update-NvNotice -Diag $null
        }

        if ($isNv) {
            # En NVIDIA se acepta DLSS o FSR a calidad; FG libre (DLSS-G/FSR/MVFG).
            $imgOk = ($res -eq '1920x1080') -and (($up -eq 'dlss' -or $up -eq 'fsr') -and $mode -eq 'quality')
        } else {
            # Perfil AMD aceptado: 1080p, FSR Quality y FG off.
            $imgOk = ($res -eq '1920x1080') -and ($up -eq 'fsr') -and ($mode -eq 'quality') -and ($fg -eq 'off')
        }
        $imgMsg = (T 'Imagen: {0} · {1} · FG {2}' $resTxt $upTxt $fgTxt)
        if ($imgOk) { Set-Check 1 'ok' $imgMsg } else { Set-Check 1 'warn' $imgMsg }

        $perfOk = ($fpsCap -eq '60') -and ($budget -eq 'default')
        $perfMsg = (T 'Rendimiento: {0} · stream_budget {1}' $fpsTxt $(if ($budget) { $budget } else { '-' }))
        if ($perfOk) { Set-Check 2 'ok' $perfMsg } else { Set-Check 2 'warn' $perfMsg }

        $launchTxt = ''
        try { $launchTxt = [System.IO.File]::ReadAllText($LaunchPs1) } catch {}
        $pipeOk = $launchTxt -match "LARP_PIPELINE_WAIT_MS\s*=\s*'8'"
        # Desde 1.3.1 el ajuste vive en user.ps1 o user.env, no en launch.ps1.
        if (-not $pipeOk) {
            $userPs1Path = Join-Path $LarpDir 'user.ps1'
            $userEnvPath = Join-Path $LarpDir 'user.env'
            if (Test-Path -LiteralPath $userPs1Path) {
                try { $pipeOk = ([System.IO.File]::ReadAllText($userPs1Path)) -match "LARP_PIPELINE_WAIT_MS\s*=\s*'8'" } catch {}
            }
            if (-not $pipeOk -and (Test-Path -LiteralPath $userEnvPath)) {
                try { $pipeOk = ([System.IO.File]::ReadAllText($userEnvPath)) -match 'LARP_PIPELINE_WAIT_MS\s*=\s*8' } catch {}
            }
        }
        $lastLog = ''
        try { $lastLog = (Get-Content -LiteralPath $PlayLog -TotalCount 25 -ErrorAction SilentlyContinue) -join "`n" } catch {}
        $pipeUsed = $lastLog -match 'LARP_PIPELINE_WAIT_MS=8'
        $pipeAllOk = $pipeOk -and $pipeUsed
        if ($pipeAllOk) {
            Set-Check 3 'ok' 'Pipelines: margen de 8 ms activo'
        } elseif ($pipeOk) {
            Set-Check 3 'warn' 'Pipelines: margen de 8 ms (se aplica al arrancar)'
        } else {
            Set-Check 3 'warn' 'Pipelines: sin margen de 8 ms (opcional)'
        }

        $wsOk = ($perf -eq '2') -and ($wc -eq 74) -and ($vc -eq 327)
        $wsMsg = (T 'WorldSmith: {0} · {1} armas · {2} vehículos' $perfShort $wc $vc)
        if ($wsOk) { Set-Check 4 'ok' $wsMsg } else { Set-Check 4 'warn' $wsMsg }

        $saveOk = $null -ne $lastSave
        if ($saveOk) {
            Set-Check 5 'ok' (T 'Partida: autoguardado {0}' (Format-When -When $lastSave.LastWriteTime))
        } else {
            Set-Check 5 'warn' 'Partida: sin autoguardados todavía'
        }

        $game = Get-GameProcess
        if ($game) { Set-Check 6 'warn' 'Juego en marcha · cierra para editar o hacer backup' }
        else { Set-Check 6 'ok' 'Juego cerrado · listo para lanzar' }

        $score = 0
        foreach ($b in @($okFiles, $imgOk, $perfOk, $pipeAllOk, $wsOk, $saveOk)) { if ($b) { $score++ } }
        if ($score -eq 6) {
            $script:lblCheckSummary.Text = (T '{0}  6 de 6 comprobaciones correctas' ([char]0x2713))
            $script:lblCheckSummary.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
        } else {
            $script:lblCheckSummary.Text = (T '!  {0} de 6 correctas · revisa los avisos' $score)
            $script:lblCheckSummary.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        }

        # live game state
        $starting = $false
        if ($script:launching -and $script:launcherProc) {
            try { if (-not $script:launcherProc.HasExited) { $starting = $true } } catch {}
        }

        # guarda un resumen de la sesion cuando el juego ya se cerro
        if ($game) {
            $script:historyRecorded = $false
        } elseif (-not $starting -and -not $script:historyRecorded) {
            Update-SessionHistory
            $script:historyRecorded = $true
        }

        if ($game) {
            foreach ($pb in @($script:playBtn, $script:playBtnPage)) {
                $pb.Text = (T 'EN PARTIDA')
                $pb.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#7A7A7A')
                $pb.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.Enabled = $false
            }
            $script:lblPill.Text = [char]0x25CF + (T '  EN PARTIDA')
            $script:lblPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#3A2A0A')
            $script:lblPill.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
            $script:lblStatus.Text = (T 'Sesión en curso')
            $elapsedTxt = ''
            try { $elapsedTxt = Format-PlayClock -Span ((Get-Date) - $game.StartTime) } catch {}
            $script:lblStatusDetail.Text = if ($elapsedTxt) { (T 'Tiempo: {0}' $elapsedTxt) } else { (T 'Sesión activa') }
            $script:lblSideState.Text = (T 'Juego abierto')
            $script:lblSideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
            $script:lblSideDetail.Text = (T 'launcher v{0} · sesión activa' $script:LauncherVersion)
            $script:lblFooter.Text = (T 'Juego en marcha: puedes cerrar esta ventana, la partida sigue. Cierra el juego para usar Gráficos o backup.')
        } elseif ($starting) {
            foreach ($pb in @($script:playBtn, $script:playBtnPage)) {
                $pb.Text = (T 'INICIANDO...')
                $pb.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#7A7A7A')
                $pb.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.Enabled = $false
            }
            $script:lblPill.Text = ([char]0x25CF + '  ' + (T 'INICIANDO'))
            $script:lblPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0A2A33')
            $script:lblPill.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#38BDF8')
            $script:lblStatus.Text = (T 'Arrancando el juego')
            $script:lblStatusDetail.Text = (T 'Espera unos segundos')
            $script:lblSideState.Text = (T 'Iniciando...')
            $script:lblSideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#38BDF8')
            $script:lblSideDetail.Text = (T 'launcher v{0} · arrancando' $script:LauncherVersion)
            $script:lblFooter.Text = (T 'El juego se está iniciando con el mismo launch.ps1 de siempre.')
        } else {
            foreach ($pb in @($script:playBtn, $script:playBtnPage)) {
                $pb.Text = ([char]0x25B6 + '  ' + (T 'JUGAR'))
                $pb.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
                $pb.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#07120B')
                $pb.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#3BE477')
                $pb.Enabled = $true
            }
            $script:lblPill.Text = [char]0x25CF + (T '  LISTO PARA JUGAR')
            $script:lblPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#14351F')
            $script:lblPill.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#4ADE80')
            $script:lblStatus.Text = (T 'Listo para jugar')
            if ($null -ne $script:lastExit -and $script:lastExit -ne 0) {
                $script:lblStatusDetail.Text = (T 'La última salida fue código {0}' $script:lastExit)
            } elseif ($null -ne $script:lastExit) {
                $script:lblStatusDetail.Text = (T 'La última sesión cerró bien')
            } else {
                $script:lblStatusDetail.Text = (T 'El juego está cerrado')
            }
            $script:lblSideState.Text = (T 'Juego cerrado')
            $script:lblSideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#D8D8D8')
            $script:lblSideDetail.Text = (T 'launcher v{0} · {1}' $script:LauncherVersion $GameVersion)
            $script:lblFooter.Text = if ($script:HasLarpCity) {
                (T 'No toca saves ni caché. Gráficos escribe settings.ini y BROWSE game-dir.txt, siempre con backup.')
            } else {
                (T 'LarpCity no esta instalado. Usa la pagina GTA 6 · VODKA para instalar o actualizar VODKA por separado.')
            }
        }

        if (-not $script:HasLarpCity) {
            foreach ($pb in @($script:playBtn, $script:playBtnPage)) {
                $pb.Text = (T 'LARPCITY NO INSTALADO')
                $pb.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#8C8C8C')
                $pb.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#242424')
                $pb.Enabled = $false
            }
            $script:lblPill.Text = [char]0x25CF + (T '  LARPCITY NO INSTALADO')
            $script:lblPill.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#3A2E14')
            $script:lblPill.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $script:lblStatus.Text = (T 'LarpCity no instalado')
            $script:lblStatusDetail.Text = (T 'Puedes usar GTA 6 · VODKA sin LarpCity')
            $script:lblSideState.Text = (T 'Sin LarpCity')
            $script:lblSideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
            $script:lblSideDetail.Text = (T 'launcher v{0} · GTA 6 · VODKA disponible' $script:LauncherVersion)
        }

        try { Update-VodkaProcess } catch {}
        try { Update-VodkaUi } catch {}
        try { Update-PlayClock } catch {}
        $script:lblLastSession.Text = $statsTxt
    } catch {
        try { $script:lblFooter.Text = (T 'Error al actualizar: {0}' $_.Exception.Message) } catch {}
    }
}

# ---------------------------------------------------------------- registros window
# Consola de registros al estilo VODKA: filtros, busqueda, copia y contador de
# sesion en vivo. Solo lee play.log y crashes.log; nunca los modifica.

function New-RoundedPath {
    param([int]$W, [int]$H, [int]$R)
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = [Math]::Max(1, $R * 2)
    if ($d -gt $W) { $d = $W }
    if ($d -gt $H) { $d = $H }
    $p.AddArc(0, 0, $d, $d, 180, 90)
    $p.AddArc($W - $d, 0, $d, $d, 270, 90)
    $p.AddArc($W - $d, $H - $d, $d, $d, 0, 90)
    $p.AddArc(0, $H - $d, $d, $d, 90, 90)
    $p.CloseFigure()
    return $p
}

function ConvertTo-RtfText {
    param([string]$Text)
    if ($null -eq $Text) { return '' }
    $sb = New-Object System.Text.StringBuilder
    foreach ($ch in $Text.ToCharArray()) {
        $code = [int]$ch
        if ($ch -eq '\') { [void]$sb.Append('\\') }
        elseif ($ch -eq '{') { [void]$sb.Append('\{') }
        elseif ($ch -eq '}') { [void]$sb.Append('\}') }
        elseif ($code -eq 9) { [void]$sb.Append('\tab ') }
        elseif ($code -eq 10 -or $code -eq 13) { [void]$sb.Append('\line ') }
        elseif ($code -lt 32) { }
        elseif ($code -gt 126) {
            if ($code -gt 32767) { $code -= 65536 }
            [void]$sb.Append('\u' + $code + '?')
        } else {
            [void]$sb.Append($ch)
        }
    }
    return $sb.ToString()
}

function Get-RtfHighlightedText {
    param([string]$Text, [string]$Search)
    if ($null -eq $Text) { return '' }
    if (-not $Search) { return (ConvertTo-RtfText $Text) }
    $sb = New-Object System.Text.StringBuilder
    $start = 0
    while ($start -lt $Text.Length) {
        $pos = $Text.IndexOf($Search, $start, [System.StringComparison]::OrdinalIgnoreCase)
        if ($pos -lt 0) {
            [void]$sb.Append((ConvertTo-RtfText $Text.Substring($start)))
            break
        }
        if ($pos -gt $start) {
            [void]$sb.Append((ConvertTo-RtfText $Text.Substring($start, $pos - $start)))
        }
        [void]$sb.Append('{\highlight7\cf1 ' + (ConvertTo-RtfText $Text.Substring($pos, $Search.Length)) + '}')
        $start = $pos + $Search.Length
    }
    return $sb.ToString()
}

function ConvertFrom-PlayLogText {
    param([string]$Raw)
    $list = New-Object System.Collections.ArrayList
    if (-not $Raw) { return @() }
    $ansi = [regex]::Escape([string][char]27) + '\[[0-9;]*m'
    $seq = 0
    foreach ($line in ($Raw -split "`r?`n")) {
        if (-not $line) { continue }
        $clean = ($line -replace $ansi, '').TrimEnd()
        if (-not $clean) { continue }

        # El destino de Rust no tiene espacios y puede llevar "::": se corta en
        # el ultimo ":" del token para no perder el "host" de "larp_gpu::host".
        $m = [regex]::Match($clean, '^(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:Z|[+-]\d{2}:\d{2}))\s+(TRACE|DEBUG|INFO|WARN|ERROR)\s+(\S+):\s?(.*)$')
        if (-not $m.Success) {
            $display = $clean
            if ($display.Length -gt 700) { $display = $display.Substring(0, 700) + '...' }
            [void]$list.Add([pscustomobject]@{
                Time        = [datetime]::MinValue
                HasTime     = $false
                DisplayTime = '--:--:--'
                Source      = 'lanzador'
                Category    = 'launcher'
                Level       = 'info'
                Target      = ''
                Message     = $clean
                Display     = $display
                SearchText  = $clean
                Plain       = '[--:--:--] [lanzador] ' + $clean
                Seq         = $seq
            })
            $seq++
            continue
        }

        $hasTime = $false
        $time = [datetime]::MinValue
        $displayTime = '--:--:--'
        try {
            $dto = [DateTimeOffset]::Parse($m.Groups[1].Value, [System.Globalization.CultureInfo]::InvariantCulture)
            $time = $dto.LocalDateTime
            $hasTime = $true
            $displayTime = $time.ToString('HH:mm:ss')
        } catch {}

        $levelName = $m.Groups[2].Value
        $level = 'info'
        if ($levelName -eq 'WARN') { $level = 'warn' }
        elseif ($levelName -eq 'ERROR') { $level = 'error' }

        $target = $m.Groups[3].Value
        $message = $m.Groups[4].Value
        $category = 'game'
        if ($target -match '(?i)(pipeline|shader|spirv|dxil|fossil)') {
            $category = 'shaders'
        }

        $source = $category
        $display = $message
        if ($display.Length -gt 700) { $display = $display.Substring(0, 700) + '...' }
        $plain = '[' + $displayTime + '] [' + $source + '] ' + $message
        $search = $displayTime + ' ' + $levelName + ' ' + $target + ' ' + $message

        [void]$list.Add([pscustomobject]@{
            Time        = $time
            HasTime     = $hasTime
            DisplayTime = $displayTime
            Source      = $source
            Category    = $category
            Level       = $level
            Target      = $target
            Message     = $message
            Display     = $display
            SearchText  = $search
            Plain       = $plain
            Seq         = $seq
        })
        $seq++
    }
    return @($list)
}

function ConvertFrom-CrashLogText {
    param([string]$Raw)
    $list = New-Object System.Collections.ArrayList
    if (-not $Raw) { return @() }
    $blocks = [regex]::Split($Raw, "\r?\n\r?\n")
    $seq = 0
    foreach ($block in $blocks) {
        if ($block -notmatch 'unix time (\d+)') { continue }
        $unix = [long]$Matches[1]
        $time = [datetime]::MinValue
        try { $time = [DateTimeOffset]::FromUnixTimeSeconds($unix).LocalDateTime } catch { continue }
        $code = ''
        $codes = [regex]::Matches($block, '0x[0-9A-Fa-f]{8}')
        if ($codes.Count -gt 0) {
            $rawCode = $codes[$codes.Count - 1].Value
            $code = '0x' + $rawCode.Substring(2).ToUpperInvariant()
        }
        $detail = ''
        foreach ($ln in @($block -split "`r?`n")) {
            $t = $ln.Trim()
            if (-not $t) { continue }
            if ($t -match '^unix time') { continue }
            $detail = $t
            break
        }
        if ($detail.Length -gt 600) { $detail = $detail.Substring(0, 600) + '...' }
        $message = 'CRASH ' + $code + ' - ' + $detail
        $display = $message
        if ($display.Length -gt 700) { $display = $display.Substring(0, 700) + '...' }
        [void]$list.Add([pscustomobject]@{
            Time        = $time
            HasTime     = $true
            DisplayTime = $time.ToString('HH:mm:ss')
            Source      = 'crash'
            Category    = 'game'
            Level       = 'error'
            Target      = 'crash'
            Message     = $message
            Display     = $display
            SearchText  = 'crash ' + $code + ' ' + $detail
            Plain       = '[' + $time.ToString('HH:mm:ss') + '] [crash] ' + $message
            Seq         = $seq
        })
        $seq++
    }
    return @($list)
}

function Merge-RegistroEntries {
    param($PlayEntries, $CrashEntries, [int]$Max = 8000)
    $all = New-Object System.Collections.ArrayList
    foreach ($e in @($PlayEntries)) { if ($e) { [void]$all.Add($e) } }
    foreach ($e in @($CrashEntries)) { if ($e) { [void]$all.Add($e) } }
    $sorted = @($all | Sort-Object Time, Seq)
    if ($sorted.Count -gt $Max) {
        $sorted = @($sorted[($sorted.Count - $Max)..($sorted.Count - 1)])
    }
    return $sorted
}

function Read-RegistroChunk {
    param(
        [string]$Path,
        [long]$StartPos = 0,
        [long]$MaxBytes = 4194304,
        [switch]$SkipPartialFirst
    )
    $result = [pscustomobject]@{ Text = ''; NextPos = $StartPos; Reset = $false; Length = [long]0 }
    if (-not $Path -or -not (Test-Path -LiteralPath $Path)) { return $result }
    $fs = $null
    try {
        $fs = [System.IO.File]::Open($Path, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
        $len = $fs.Length
        $result.Length = $len
        if ($len -lt $StartPos) {
            $result.Reset = $true
            return $result
        }
        if ($len -eq $StartPos) { return $result }
        $readLen = [int][Math]::Min([long]($len - $StartPos), $MaxBytes)
        if ($readLen -le 0) { return $result }
        [void]$fs.Seek($StartPos, [System.IO.SeekOrigin]::Begin)
        $buf = New-Object byte[] $readLen
        $read = 0
        while ($read -lt $readLen) {
            $n = $fs.Read($buf, $read, $readLen - $read)
            if ($n -le 0) { break }
            $read += $n
        }
        if ($read -le 0) { return $result }

        $first = 0
        if ($SkipPartialFirst -and $StartPos -gt 0) {
            $lf = -1
            for ($i = 0; $i -lt $read; $i++) {
                if ($buf[$i] -eq 10) { $lf = $i; break }
            }
            if ($lf -lt 0) {
                $result.NextPos = $StartPos + $read
                return $result
            }
            $first = $lf + 1
        }

        $last = -1
        for ($i = $read - 1; $i -ge $first; $i--) {
            if ($buf[$i] -eq 10) { $last = $i; break }
        }
        if ($last -lt $first) {
            if ($read -ge $MaxBytes) { $result.NextPos = $StartPos + $read }
            return $result
        }

        $result.Text = [System.Text.Encoding]::UTF8.GetString($buf, $first, $last - $first + 1)
        $result.NextPos = $StartPos + $last + 1
        return $result
    } catch {
        return $result
    } finally {
        if ($fs) { $fs.Dispose() }
    }
}

function Test-RegistroVisible {
    param($Entry, [string]$Filter, [string]$Search)
    if (-not $Entry) { return $false }
    if ($Filter -eq 'problems') {
        if ($Entry.Level -ne 'warn' -and $Entry.Level -ne 'error') { return $false }
    } elseif ($Filter -ne 'all' -and $Entry.Category -ne $Filter) {
        return $false
    }
    if ($Search) {
        return ($Entry.SearchText.IndexOf($Search, [System.StringComparison]::OrdinalIgnoreCase) -ge 0)
    }
    return $true
}

function Get-RegistroRtfDocument {
    param($Entries, [string]$Search = '')
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.Append('{\rtf1\ansi\ansicpg1252\deff0{\fonttbl{\f0\fmodern Consolas;}{\f1\fswiss Segoe UI;}}')
    [void]$sb.Append('{\colortbl ;\red214\green214\blue214;\red132\green132\blue132;\red255\green122\blue26;\red255\green107\blue107;\red38\green38\blue38;\red155\green155\blue155;\red74\green36\blue0;}')
    [void]$sb.Append('\viewkind4\uc1\f0\fs17 ')
    foreach ($e in @($Entries)) {
        if (-not $e) { continue }
        $time = ConvertTo-RtfText $e.DisplayTime
        $src = ConvertTo-RtfText $e.Source
        $msg = Get-RtfHighlightedText -Text $e.Display -Search $Search
        $sevColor = 1
        $sevText = '\u160?'
        if ($e.Level -eq 'warn') { $sevColor = 3; $sevText = '!' }
        elseif ($e.Level -eq 'error') { $sevColor = 4; $sevText = 'x' }
        # li/fi negativos: la primera linea empieza a la izquierda y las
        # continuaciones quedan alineadas con el mensaje, como en VODKA.
        [void]$sb.Append('{\pard\li2100\fi-2100\brdrb\brdrs\brdrw1\brdrcf5\tx900\tx1800\tx2100\sl240\sa0\sb0\cf2 ')
        [void]$sb.Append($time)
        [void]$sb.Append('\tab\cf6 ')
        [void]$sb.Append($src)
        [void]$sb.Append('\tab\cf' + $sevColor + ' ')
        [void]$sb.Append($sevText)
        [void]$sb.Append('\tab\cf1 ')
        [void]$sb.Append($msg)
        [void]$sb.Append('\par}' + "`r`n")
    }
    [void]$sb.Append('}')
    return $sb.ToString()
}

function Update-RegistroChips {
    param($State)
    $names = @{ all = (T 'Todo'); game = (T 'Juego'); shaders = (T 'Shaders'); launcher = (T 'Lanzador'); problems = (T 'Problemas') }
    foreach ($key in @('all', 'game', 'shaders', 'launcher', 'problems')) {
        $chip = $State.Chips[$key]
        if ($chip) { $chip.Text = $names[$key] + ' ' + [string]$State.Counts[$key] }
    }
}

function Update-RegistroChipStyles {
    param($State)
    foreach ($key in @('all', 'game', 'shaders', 'launcher', 'problems')) {
        $chip = $State.Chips[$key]
        if (-not $chip) { continue }
        if ($State.Filter -eq $key) {
            $chip.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
            $chip.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#111111')
        } else {
            $chip.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
            $chip.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#B8B8B8')
        }
    }
}

function Update-RegistroEmptyState {
    param($State)
    if (-not $State.Empty) { return }
    if ([int]$State.VisibleCount -gt 0) {
        $State.Empty.Visible = $false
        return
    }
    $State.Empty.Visible = $true
    if ($State.Entries.Count -eq 0) {
        $State.Empty.Text = (T 'Todavia no hay registros. Abre el juego para empezar a escribir en play.log.')
    } elseif ($State.Search) {
        $State.Empty.Text = (T 'Ninguna linea coincide con la busqueda.')
    } else {
        $State.Empty.Text = (T 'No hay lineas para este filtro.')
    }
    $State.Empty.BringToFront()
}

function Set-RegistroScrollToEnd {
    param($State)
    if (-not $State.Box) { return }
    $box = $State.Box
    try {
        $box.SelectionStart = $box.TextLength
        $box.SelectionLength = 0
        $box.ScrollToCaret()
        # EM_SCROLLCARET + EM_LINESCROLL + WM_VSCROLL(SB_BOTTOM): funcionan
        # aunque el foco este en otro control (ScrollToCaret solo no basta).
        [void][LarpWin]::SendMessage($box.Handle, 0x00B7, [IntPtr]::Zero, [IntPtr]::Zero)
        [void][LarpWin]::SendMessage($box.Handle, 0x00B6, [IntPtr]::Zero, [IntPtr](-100000))
        [void][LarpWin]::SendMessage($box.Handle, 0x0115, [IntPtr]7, [IntPtr]::Zero)
    } catch {}
}

function Rebuild-RegistroView {
    param($State)
    if (-not $State.Box) { return }
    $visible = New-Object System.Collections.ArrayList
    foreach ($e in $State.Entries) {
        if (Test-RegistroVisible -Entry $e -Filter $State.Filter -Search $State.Search) {
            [void]$visible.Add($e)
        }
    }
    $doc = Get-RegistroRtfDocument -Entries $visible -Search $State.Search
    try {
        $State.Box.Rtf = $doc
    } catch {
        $plain = New-Object System.Text.StringBuilder
        foreach ($e in $visible) { [void]$plain.AppendLine($e.Plain) }
        $State.Box.Text = $plain.ToString()
    }
    $State.VisibleCount = $visible.Count
    if ($State.AutoScroll) {
        Set-RegistroScrollToEnd -State $State
    }
    Update-RegistroEmptyState -State $State
    if ($State.Jump) {
        $State.Jump.Visible = ((-not $State.AutoScroll) -and ([int]$State.VisibleCount -gt 0))
    }
}

function Add-RegistroRows {
    param($State, $Entries)
    if (-not $State.Box) { return }
    $visible = New-Object System.Collections.ArrayList
    foreach ($e in @($Entries)) {
        if (Test-RegistroVisible -Entry $e -Filter $State.Filter -Search $State.Search) {
            [void]$visible.Add($e)
        }
    }
    if ($visible.Count -eq 0) {
        Update-RegistroEmptyState -State $State
        return
    }
    $doc = Get-RegistroRtfDocument -Entries $visible -Search $State.Search
    try {
        if ($State.Box.TextLength -gt 0 -and -not $State.Box.Text.EndsWith("`n")) {
            $State.Box.AppendText("`n")
        }
        $State.Box.SelectionStart = $State.Box.TextLength
        $State.Box.SelectionLength = 0
        $State.Box.SelectedRtf = $doc
    } catch {
        foreach ($e in $visible) { $State.Box.AppendText($e.Plain + "`r`n") }
    }
    $State.VisibleCount = [int]$State.VisibleCount + $visible.Count
    if ($State.AutoScroll) {
        Set-RegistroScrollToEnd -State $State
    }
    Update-RegistroEmptyState -State $State
    if ($State.Jump) {
        $State.Jump.Visible = ((-not $State.AutoScroll) -and ([int]$State.VisibleCount -gt 0))
    }
}

function Add-RegistroEntriesToState {
    param($State, $Entries)
    $added = 0
    foreach ($e in @($Entries)) {
        if (-not $e) { continue }
        [void]$State.Entries.Add($e)
        $State.Counts['all'] = [int]$State.Counts['all'] + 1
        $State.Counts[$e.Category] = [int]$State.Counts[$e.Category] + 1
        if ($e.Level -eq 'warn' -or $e.Level -eq 'error') {
            $State.Counts['problems'] = [int]$State.Counts['problems'] + 1
        }
        $added++
    }
    if ($added -eq 0) { return }
    if ($State.Entries.Count -gt 8000) {
        $excess = $State.Entries.Count - 8000
        $State.Entries.RemoveRange(0, $excess)
        $State.NeedsRebuild = $true
    }
    Update-RegistroChips -State $State
    if ($State.NeedsRebuild) {
        Rebuild-RegistroView -State $State
    } else {
        Add-RegistroRows -State $State -Entries $Entries
    }
}

function Reload-RegistroFromDisk {
    param($State)
    $State.Entries.Clear()
    $State.Counts = @{ all = 0; game = 0; shaders = 0; launcher = 0; problems = 0 }
    $State.VisibleCount = 0
    $State.NeedsRebuild = $false

    $len = [long]0
    try { $len = (Get-Item -LiteralPath $State.LogPath -ErrorAction Stop).Length } catch {}
    $start = [Math]::Max([long]0, [long]($len - 8388608))
    $chunk = Read-RegistroChunk -Path $State.LogPath -StartPos $start -MaxBytes 8388608 -SkipPartialFirst:($start -gt 0)
    $State.FilePos = $chunk.NextPos
    $play = @(ConvertFrom-PlayLogText -Raw $chunk.Text)

    $crashes = @()
    if (Test-Path -LiteralPath $State.CrashPath) {
        try {
            $rawCrash = [System.IO.File]::ReadAllText($State.CrashPath)
            $crashes = @(ConvertFrom-CrashLogText -Raw $rawCrash)
        } catch {}
    }
    $State.CrashCount = $crashes.Count

    $all = @(Merge-RegistroEntries -PlayEntries $play -CrashEntries $crashes -Max 8000)
    foreach ($e in $all) {
        [void]$State.Entries.Add($e)
        $State.Counts['all'] = [int]$State.Counts['all'] + 1
        $State.Counts[$e.Category] = [int]$State.Counts[$e.Category] + 1
        if ($e.Level -eq 'warn' -or $e.Level -eq 'error') {
            $State.Counts['problems'] = [int]$State.Counts['problems'] + 1
        }
    }
    Update-RegistroChips -State $State
    if ($State.Box) { Rebuild-RegistroView -State $State }
}

function Update-RegistroCrashes {
    param($State)
    if (-not $State.CrashPath -or -not (Test-Path -LiteralPath $State.CrashPath)) { return }
    try {
        $raw = [System.IO.File]::ReadAllText($State.CrashPath)
        $crashes = @(ConvertFrom-CrashLogText -Raw $raw)
        if ($crashes.Count -gt [int]$State.CrashCount) {
            $new = @($crashes | Select-Object -Last ($crashes.Count - [int]$State.CrashCount))
            $State.CrashCount = $crashes.Count
            Add-RegistroEntriesToState -State $State -Entries $new
        } elseif ($crashes.Count -lt [int]$State.CrashCount) {
            $State.CrashCount = $crashes.Count
        }
    } catch {}
}

function Format-RegistroElapsed {
    param([TimeSpan]$Span)
    return Format-PlayClock -Span $Span
}

function Update-RegistroSession {
    param($State)
    if (-not $State.Status) { return }
    $game = Get-GameProcess
    $toastActive = ($State.Toast -and (Get-Date) -lt $State.ToastUntil)

    if ($game) {
        $elapsed = [TimeSpan]::Zero
        try { $elapsed = (Get-Date) - $game.StartTime } catch {}
        $txt = Format-RegistroElapsed -Span $elapsed
        $State.LastGame = $true
        $State.Dot.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
        if ($State.SideState) {
            $State.SideState.Text = (T 'En ejecucion')
            $State.SideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
        }
        if ($State.SideDetail) { $State.SideDetail.Text = (T 'Tiempo ') + $txt }
        if ($State.CloseGame) {
            $State.CloseGame.Enabled = $true
            $State.CloseGame.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF8A70')
            $State.CloseGame.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#B8482E')
        }
        if ($toastActive) {
            $State.Status.Text = $State.Toast
            $State.Status.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
        } else {
            $State.Status.Text = (T 'En ejecucion · ') + $txt
            $State.Status.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#D8D8D8')
        }
    } else {
        if ($State.LastGame -eq $true) {
            $sessions = @(Get-SessionHistory)
            if ($sessions.Count -gt 0) {
                $State.LastSessionText = (T 'ultima sesion ') + (Format-Duration -Span ([TimeSpan]::FromMinutes($sessions[0].Minutes)))
            } else {
                $State.LastSessionText = (T 'sin sesion activa')
            }
        }
        $State.LastGame = $false
        $State.Dot.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#555555')
        if ($State.SideState) {
            $State.SideState.Text = (T 'Juego cerrado')
            $State.SideState.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#C8C8C8')
        }
        if ($State.SideDetail) { $State.SideDetail.Text = (T 'launcher v{0} · {1}' $script:LauncherVersion $GameVersion) }
        if ($State.CloseGame) {
            $State.CloseGame.Enabled = $false
            $State.CloseGame.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#7A4A42')
            $State.CloseGame.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#4A2620')
        }
        if ($toastActive) {
            $State.Status.Text = $State.Toast
            $State.Status.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
        } else {
            $State.Status.Text = (T 'Juego cerrado · ') + $State.LastSessionText
            $State.Status.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#B8B8B8')
        }
    }
}

function Set-RegistroAutoScroll {
    param($State, [bool]$On)
    $State.AutoScroll = $On
    if ($State.Toggle) {
        $State.Toggle.Tag = $On
        $State.Toggle.Invalidate()
    }
    if ($State.Jump) {
        $State.Jump.Visible = ((-not $On) -and ([int]$State.VisibleCount -gt 0))
    }
    if ($On) {
        Set-RegistroScrollToEnd -State $State
    }
}

function Show-RegistroToast {
    param($State, [string]$Text)
    $State.Toast = $Text
    $State.ToastUntil = (Get-Date).AddSeconds(2.8)
    Update-RegistroSession -State $State
}

function Get-RegistroDiagnosticText {
    param($State)
    $game = Get-GameProcess
    $snap = Get-SystemSnapshot
    $os = $null
    try { $os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue } catch {}
    $res = Get-IniValue -Path $Settings -Key 'resolution'
    $up = Get-IniValue -Path $Settings -Key 'upscaler'
    $mode = Get-IniValue -Path $Settings -Key 'upscaler_mode'
    $fg = Get-IniValue -Path $Settings -Key 'frame_generation'
    $fgen = Get-IniValue -Path $Settings -Key 'frame_generator'
    $fpsCap = Get-IniValue -Path $Options -Key 'frame_rate'
    $budget = Get-IniValue -Path $Options -Key 'stream_budget'
    $perf = Get-IniValue -Path $WsSettings -Key 'perf'

    $lines = New-Object System.Collections.ArrayList
    [void]$lines.Add((T 'LarpCity {0} - Diagnostico de Registros' $GameVersion))
    [void]$lines.Add((T 'Fecha local: {0}' (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')))
    [void]$lines.Add((T 'Launcher: v{0} AMD/NVIDIA' $script:LauncherVersion))
    [void]$lines.Add((T 'Juego: {0}' $(if ($game) { (T 'abierto') } else { (T 'cerrado') })))
    if ($game) {
        try { [void]$lines.Add((T 'Sesion: {0}' (Format-RegistroElapsed -Span ((Get-Date) - $game.StartTime)))) } catch {}
    }
    [void]$lines.Add('')
    [void]$lines.Add((T 'SISTEMA'))
    if ($snap -and $snap.Gpu) {
        [void]$lines.Add((T 'GPU: {0}' $snap.Gpu.FullName))
        [void]$lines.Add((T 'Driver: {0}' $snap.Gpu.Driver))
        [void]$lines.Add((T 'VRAM: {0:N1} GB' ($snap.Gpu.VramBytes / 1GB)))
    } else {
        [void]$lines.Add((T 'GPU: no detectada'))
    }
    [void]$lines.Add((T 'CPU: {0}' $(if ($snap) { $snap.Cpu } else { '-' })))
    if ($snap) {
        [void]$lines.Add((T 'RAM: {0:N1} GB total, {1:N1} GB libres' ($snap.RamTotal / 1GB) ($snap.RamFree / 1GB)))
    }
    if ($os) {
        [void]$lines.Add((T 'SO: {0} {1} build {2}' $os.Caption $os.Version $os.BuildNumber))
    }
    [void]$lines.Add((T 'Perfil: {0}' $(if ($ProfileName) { $ProfileName } else { (T 'no detectado') })))
    $buildInfo = Get-GameBuildInfo
    $nvDiag = Get-NvDiagnosis -Snap $snap -Upscaler $up -Mode $mode
    [void]$lines.Add('')
    [void]$lines.Add((T 'BUILD Y NVIDIA'))
    [void]$lines.Add((T 'Build del juego: {0}{1}' $buildInfo.Label $(if ($buildInfo.Source) { " ($($buildInfo.Source))" } else { '' })))
    if ($nvDiag.IsNvGpu) {
        if ($nvDiag.Heap) { [void]$lines.Add((T 'Shader heap NVIDIA: {0}' $nvDiag.Heap.Text)) }
        else { [void]$lines.Add((T 'Shader heap NVIDIA: no comprobado (build AMD)')) }
        [void]$lines.Add((T 'Aviso NVIDIA: {0}' $nvDiag.Summary))
    } else {
        [void]$lines.Add((T 'GPU no NVIDIA: sin aviso NVIDIA.'))
    }
    [void]$lines.Add('')
    [void]$lines.Add((T 'AJUSTES'))
    [void]$lines.Add((T 'Resolucion: {0}' $(if ($res) { $res } else { '-' })))
    [void]$lines.Add((T 'Escalado: {0} {1}' $up $mode))
    [void]$lines.Add((T 'Frame Generation: {0} ({1})' $(if ($fg) { $fg } else { '-' }) $(if ($fgen) { $fgen } else { '-' })))
    [void]$lines.Add((T 'Limite: {0}' $(if ($fpsCap) { "$fpsCap fps" } else { '-' })))
    [void]$lines.Add((T 'stream_budget: {0}' $(if ($budget) { $budget } else { '-' })))
    [void]$lines.Add((T 'WorldSmith: perf={0}, {1} armas, {2} vehiculos' $perf (Get-ListCount -Path $Weapons) (Get-ListCount -Path $Vehicles)))
    [void]$lines.Add('')
    [void]$lines.Add((T 'REGISTROS'))
    [void]$lines.Add((T 'Todo {0} · Juego {1} · Shaders {2} · Lanzador {3} · Problemas {4}' $State.Counts['all'] $State.Counts['game'] $State.Counts['shaders'] $State.Counts['launcher'] $State.Counts['problems']))
    [void]$lines.Add('play.log: ' + $State.LogPath)
    [void]$lines.Add('crashes.log: ' + $State.CrashPath)
    [void]$lines.Add('')
    [void]$lines.Add((T 'ULTIMAS LINEAS'))
    $all = @($State.Entries)
    if ($all.Count -eq 0) {
        [void]$lines.Add((T 'Sin lineas cargadas.'))
    } else {
        $start = [Math]::Max(0, $all.Count - 120)
        for ($i = $start; $i -lt $all.Count; $i++) { [void]$lines.Add($all[$i].Plain) }
    }
    return ($lines -join "`r`n")
}

function New-RegistroChip {
    param([string]$Text, [int]$X, [int]$Y, [int]$W, [int]$H)
    $l = New-Object System.Windows.Forms.Label
    $l.Text = (T $Text)
    $l.Location = New-Object System.Drawing.Point($X, $Y)
    $l.Size = New-Object System.Drawing.Size($W, $H)
    $l.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
    $l.Font = New-Object System.Drawing.Font('Segoe UI', 9.5)
    $l.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
    $l.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#B8B8B8')
    $l.Cursor = [System.Windows.Forms.Cursors]::Hand
    $path = New-RoundedPath -W $W -H $H -R 16
    $l.Region = New-Object System.Drawing.Region -ArgumentList $path
    return $l
}

function New-RegistroToggle {
    param([int]$X, [int]$Y)
    $p = New-Object System.Windows.Forms.Panel
    $p.Location = New-Object System.Drawing.Point($X, $Y)
    $p.Size = New-Object System.Drawing.Size(44, 24)
    $p.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
    $p.Cursor = [System.Windows.Forms.Cursors]::Hand
    $p.Tag = $true
    $p.Add_Paint({
        param($sender, $e)
        $g = $e.Graphics
        $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $g.Clear($sender.BackColor)
        $on = [bool]$sender.Tag
        $track = if ($on) {
            [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
        } else {
            [System.Drawing.ColorTranslator]::FromHtml('#3A3A3A')
        }
        $path = New-RoundedPath -W 44 -H 20 -R 10
        $g.TranslateTransform(0, 2)
        $brush = New-Object System.Drawing.SolidBrush($track)
        $g.FillPath($brush, $path)
        $brush.Dispose()
        $g.ResetTransform()
        $knobX = if ($on) { 26 } else { 2 }
        $white = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
        $g.FillEllipse($white, $knobX, 4, 16, 16)
        $white.Dispose()
        $path.Dispose()
    })
    $p.Add_Click({
        param($sender, $e)
        $st = $script:regState
        if ($st) { Set-RegistroAutoScroll -State $st -On (-not [bool]$sender.Tag) }
    })
    return $p
}

function Show-History {
    if ($script:historyForm -and -not $script:historyForm.IsDisposed) {
        try { $script:historyForm.Close() } catch {}
    }
    if ($script:regTimer) {
        try { $script:regTimer.Stop(); $script:regTimer.Dispose() } catch {}
        $script:regTimer = $null
    }

    $lastSessionText = (T 'sin sesion activa')
    try {
        $sessions = @(Get-SessionHistory)
        if ($sessions.Count -gt 0) {
            $lastSessionText = (T 'ultima sesion ') + (Format-Duration -Span ([TimeSpan]::FromMinutes($sessions[0].Minutes)))
        }
    } catch {}

    $script:regState = [pscustomobject]@{
        Form            = $null
        Box             = $null
        Empty           = $null
        Jump            = $null
        Toggle          = $null
        Chips           = @{}
        Counts          = @{ all = 0; game = 0; shaders = 0; launcher = 0; problems = 0 }
        Entries         = (New-Object System.Collections.ArrayList)
        Filter          = 'all'
        Search          = ''
        AutoScroll      = $true
        FilePos         = [long]0
        LogPath         = $PlayLog
        CrashPath       = $Crashes
        CrashCount      = 0
        NeedsRebuild    = $false
        VisibleCount    = 0
        Toast           = ''
        ToastUntil      = [datetime]::MinValue
        Status          = $null
        Dot             = $null
        SideState       = $null
        SideDetail      = $null
        CloseGame       = $null
        Tick            = 0
        LastGame        = $null
        LastSessionText = $lastSessionText
    }
    $st = $script:regState

    Reload-RegistroFromDisk -State $st

    $reg = New-Object System.Windows.Forms.Form
    $reg.Text = (T 'VODKA/LARP · Registros')
    $reg.ClientSize = New-Object System.Drawing.Size(1180, 740)
    $reg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $reg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedSingle
    $reg.MaximizeBox = $false
    $reg.MinimizeBox = $true
    $reg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
    $reg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $reg.ShowInTaskbar = $false
    try { if ($form.Icon) { $reg.Icon = $form.Icon } } catch {}
    $script:historyForm = $reg
    $st.Form = $reg

    # --- sidebar
    $side = New-Panel -X 0 -Y 0 -W 232 -H 740 -Back '#0A0A0A'
    $reg.Controls.Add($side)
    $side.Controls.Add((New-Panel -X 231 -Y 0 -W 1 -H 740 -Back '#1E1E1E'))

    $side.Controls.Add((New-Label -Text 'VODKA/LARP' -X 20 -Y 22 -W 200 -H 34 -Size 20 -Color '#FFFFFF' -Bold $true))
    $badge = New-Panel -X 20 -Y 58 -W 92 -H 20 -Back '#22C55E'
    $side.Controls.Add($badge)
    $badge.Controls.Add((New-Label -Text 'LAUNCHER' -X 0 -Y 0 -W 92 -H 20 -Size 7.5 -Color '#111111' -Bold $true -Align 'MiddleCenter'))
    $side.Controls.Add((New-Label -Text "v$($script:LauncherVersion)" -X 120 -Y 58 -W 92 -H 20 -Size 8 -Color '#6A6A6A' -Align 'MiddleLeft'))

    function Add-RegistroNav {
        param([string]$Text, [int]$Y, [string]$Key)
        $b = New-Button -Text $Text -X 16 -Y $Y -W 200 -H 38 -Back '#0A0A0A' -Fore '#C8C8C8' -Size 9.5 -Hover '#161616'
        $b.TextAlign = [System.Drawing.ContentAlignment]::MiddleLeft
        $b.Padding = New-Object System.Windows.Forms.Padding(14, 0, 0, 0)
        $b.Tag = $Key
        $path = New-RoundedPath -W 200 -H 38 -R 8
        $b.Region = New-Object System.Drawing.Region -ArgumentList $path
        return $b
    }

    $navPlay = Add-RegistroNav -Text ([char]0x25B6 + '   ' + (T 'Jugar')) -Y 130 -Key 'play'
    $navSettings = Add-RegistroNav -Text ([char]0x2699 + '   ' + (T 'Ajustes')) -Y 174 -Key 'settings'
    $navSaves = Add-RegistroNav -Text ([char]0x25A4 + '   ' + (T 'Partidas')) -Y 218 -Key 'saves'
    $navMods = Add-RegistroNav -Text ([char]0x25C8 + '   ' + (T 'Mods')) -Y 262 -Key 'mods'
    $navSystem = Add-RegistroNav -Text ([char]0x25C9 + '   ' + (T 'Sistema')) -Y 306 -Key 'system'
    $navRegistros = Add-RegistroNav -Text ([char]0x2261 + '   ' + (T 'Registros')) -Y 366 -Key 'registros'
    $side.Controls.AddRange(@($navPlay, $navSettings, $navSaves, $navMods, $navSystem, $navRegistros))
    $navRegistros.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#1B1B1B')
    $navRegistros.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#22C55E')
    $navRegistros.FlatAppearance.MouseOverBackColor = [System.Drawing.ColorTranslator]::FromHtml('#1B1B1B')
    $navDot = New-Label -Text ([char]0x25CF) -X 198 -Y 366 -W 12 -H 38 -Size 7 -Color '#22C55E' -Align 'MiddleCenter'
    $navDot.Cursor = [System.Windows.Forms.Cursors]::Hand
    $side.Controls.Add($navDot)
    $navDot.BringToFront()

    $navPlay.Add_Click({
        try { $script:historyForm.Close() } catch {}
        try {
            $g = Get-GameProcess
            if ($g) { Show-GameWindow -Game $g } else { $script:playBtn.PerformClick() }
            $form.Activate()
        } catch {}
    })
    $navSettings.Add_Click({ try { Open-SettingsFile } catch {} })
    $navSaves.Add_Click({ try { Open-Folder -Path $SavesDir } catch {} })
    $navMods.Add_Click({ try { Open-Folder -Path $ModsDir } catch {} })
    $navSystem.Add_Click({
        try {
            New-Item -ItemType Directory -Force -Path $Diagnostics | Out-Null
            Open-Folder -Path $Diagnostics
        } catch {}
    })
    $navRegistros.Add_Click({})
    $navDot.Add_Click({})

    $cardSession = New-Panel -X 16 -Y 470 -W 200 -H 86 -Back '#141414'
    $side.Controls.Add($cardSession)
    $cardSession.Controls.Add((New-Label -Text 'SESION ACTUAL' -X 14 -Y 10 -W 172 -H 16 -Size 7.5 -Color '#7A7A7A' -Bold $true))
    $st.SideState = New-Label -Text 'Juego cerrado' -X 14 -Y 28 -W 172 -H 24 -Size 11 -Color '#C8C8C8' -Bold $true
    $cardSession.Controls.Add($st.SideState)
    $st.SideDetail = New-Label -Text (T 'launcher v{0} · {1}' $script:LauncherVersion $GameVersion) -X 14 -Y 54 -W 172 -H 18 -Size 7.5 -Color '#7A7A7A'
    $cardSession.Controls.Add($st.SideDetail)

    $btnBackToLauncher = New-Button -Text 'Volver al launcher' -X 16 -Y 570 -W 200 -H 36 -Back '#1C1C1C' -Fore '#E8E8E8' -Size 9 -Hover '#262626'
    $btnUpdate = New-Button -Text 'Buscar actualizacion' -X 16 -Y 614 -W 200 -H 30 -Back '#141414' -Fore '#A8A8A8' -Size 8.5 -Hover '#202020'
    $side.Controls.AddRange(@($btnBackToLauncher, $btnUpdate))
    $side.Controls.Add((New-Label -Text 'No toca saves ni archivos de registro.' -X 16 -Y 656 -W 200 -H 16 -Size 7.2 -Color '#5A5A5A'))
    $side.Controls.Add((New-Label -Text 'play.log + crashes.log' -X 16 -Y 700 -W 200 -H 18 -Size 7.5 -Color '#4E4E4E'))

    $btnBackToLauncher.Add_Click({
        try { $script:historyForm.Close() } catch {}
        try { $form.Activate() } catch {}
    })
    $btnUpdate.Add_Click({ try { Start-LauncherUpdateCheck -Manual $true } catch {} })

    # --- header
    $reg.Controls.Add((New-Label -Text 'Registros' -X 260 -Y 18 -W 300 -H 48 -Size 26 -Color '#FFFFFF' -Bold $true))
    $btnCopyDiag = New-Button -Text ([char]0x25A3 + '  ' + (T 'Copiar diagnostico')) -X 700 -Y 24 -W 200 -H 40 -Back '#22C55E' -Fore '#111111' -Size 9.5 -Bold $true -Hover '#3BE477'
    $btnOpenLogs = New-Button -Text ([char]0x25A4 + (T '  Abrir carpeta de registros')) -X 910 -Y 24 -W 242 -H 40 -Back '#161616' -Fore '#E8E8E8' -Size 9.5 -Hover '#222222'
    $btnOpenLogs.FlatAppearance.BorderSize = 1
    $btnOpenLogs.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#333333')
    $reg.Controls.AddRange(@($btnCopyDiag, $btnOpenLogs))

    # --- filters
    $chipDefs = @(
        @{ Key = 'all'; W = 92 },
        @{ Key = 'game'; W = 102 },
        @{ Key = 'shaders'; W = 112 },
        @{ Key = 'launcher'; W = 116 },
        @{ Key = 'problems'; W = 124 }
    )
    $cx = 260
    foreach ($def in $chipDefs) {
        $chip = New-RegistroChip -Text ' ' -X $cx -Y 96 -W $def.W -H 34
        $chip.Tag = $def.Key
        $chip.Add_Click({
            param($sender, $e)
            $state = $script:regState
            if ($state) {
                $state.Filter = [string]$sender.Tag
                Update-RegistroChipStyles -State $state
                Rebuild-RegistroView -State $state
            }
        })
        $chip.Add_MouseEnter({
            param($sender, $e)
            $state = $script:regState
            if ($state -and $state.Filter -ne [string]$sender.Tag) {
                $sender.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#1A1A1A')
            }
        })
        $chip.Add_MouseLeave({
            param($sender, $e)
            $state = $script:regState
            if ($state -and $state.Filter -ne [string]$sender.Tag) {
                $sender.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0B0B0B')
            }
        })
        $st.Chips[$def.Key] = $chip
        $reg.Controls.Add($chip)
        $cx += $def.W + 6
    }
    Update-RegistroChips -State $st
    Update-RegistroChipStyles -State $st

    # --- search
    $searchOuter = New-Panel -X 844 -Y 96 -W 308 -H 34 -Back '#2A2A2A'
    $reg.Controls.Add($searchOuter)
    $searchInner = New-Panel -X 1 -Y 1 -W 306 -H 32 -Back '#141414'
    $searchOuter.Controls.Add($searchInner)
    $searchInner.Controls.Add((New-Label -Text ([char]0x2315) -X 8 -Y 1 -W 26 -H 30 -Size 14 -Color '#8A8A8A' -Align 'MiddleCenter'))
    $searchBox = New-Object System.Windows.Forms.TextBox
    $searchBox.BorderStyle = [System.Windows.Forms.BorderStyle]::None
    $searchBox.Location = New-Object System.Drawing.Point(38, 6)
    $searchBox.Size = New-Object System.Drawing.Size(256, 22)
    $searchBox.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $searchBox.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#6A6A6A')
    $searchBox.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $searchBox.Text = (T 'Filtrar lineas...')
    $searchInner.Controls.Add($searchBox)
    $searchBox.Add_GotFocus({
        if ($searchBox.Text -eq (T 'Filtrar lineas...')) {
            $searchBox.Text = ''
            $searchBox.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#E8E8E8')
        }
    })
    $searchBox.Add_LostFocus({
        if (-not $searchBox.Text) {
            $searchBox.Text = (T 'Filtrar lineas...')
            $searchBox.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#6A6A6A')
        }
    })
    $searchBox.Add_TextChanged({
        try {
            $state = $script:regState
            if (-not $state) { return }
            $text = ([string]$searchBox.Text).Trim()
            if ($text -eq (T 'Filtrar lineas...')) { $text = '' }
            if ($state.Search -eq $text) { return }
            $state.Search = $text
            Rebuild-RegistroView -State $state
        } catch {
            try {
                $msg = ($_ | Out-String) + "`r`nSTACK:`r`n" + $_.ScriptStackTrace
                $errPath = Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-registros-error.txt'
                [System.IO.File]::WriteAllText($errPath, $msg, (New-Object System.Text.UTF8Encoding($false)))
            } catch {}
        }
    })
    $searchBox.Add_KeyDown({
        param($sender, $e)
        if ($e.KeyCode -eq [System.Windows.Forms.Keys]::Escape) {
            $sender.Text = ''
            $e.SuppressKeyPress = $true
            try { $script:regState.Box.Focus() } catch {}
        }
    })

    # --- console
    $consoleOuter = New-Panel -X 260 -Y 142 -W 892 -H 454 -Back '#242424'
    $reg.Controls.Add($consoleOuter)
    $consoleInner = New-Panel -X 1 -Y 1 -W 890 -H 452 -Back '#080808'
    $consoleOuter.Controls.Add($consoleInner)
    $box = New-Object System.Windows.Forms.RichTextBox
    $box.Location = New-Object System.Drawing.Point(16, 12)
    $box.Size = New-Object System.Drawing.Size(848, 428)
    $box.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#080808')
    $box.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#D6D6D6')
    $box.BorderStyle = [System.Windows.Forms.BorderStyle]::None
    $box.Font = New-Object System.Drawing.Font('Consolas', 8.5)
    $box.ReadOnly = $true
    $box.WordWrap = $true
    $box.ScrollBars = [System.Windows.Forms.RichTextBoxScrollBars]::Vertical
    $box.DetectUrls = $false
    $box.HideSelection = $false
    $consoleInner.Controls.Add($box)
    $st.Box = $box

    $st.Empty = New-Label -Text 'Todavia no hay registros.' -X 16 -Y 12 -W 848 -H 428 -Size 9.5 -Color '#6A6A6A' -Align 'MiddleCenter'
    $st.Empty.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#080808')
    $st.Empty.Visible = $false
    $consoleInner.Controls.Add($st.Empty)

    $st.Jump = New-Button -Text 'Ir al final' -X 758 -Y 396 -W 110 -H 34 -Back '#22C55E' -Fore '#111111' -Size 9 -Bold $true -Hover '#3BE477'
    $st.Jump.Visible = $false
    $consoleInner.Controls.Add($st.Jump)
    $st.Jump.BringToFront()
    $st.Jump.Add_Click({
        $state = $script:regState
        if ($state) { Set-RegistroAutoScroll -State $state -On $true }
    })
    $box.Add_MouseWheel({
        param($sender, $e)
        if ($e.Delta -gt 0) {
            $state = $script:regState
            if ($state -and $state.AutoScroll) { Set-RegistroAutoScroll -State $state -On $false }
        }
    })
    $box.Add_KeyDown({
        param($sender, $e)
        if ($e.KeyCode -eq [System.Windows.Forms.Keys]::PageUp -or $e.KeyCode -eq [System.Windows.Forms.Keys]::Up -or $e.KeyCode -eq [System.Windows.Forms.Keys]::Home) {
            $state = $script:regState
            if ($state -and $state.AutoScroll) { Set-RegistroAutoScroll -State $state -On $false }
        }
    })

    # --- bottom actions
    $reg.Controls.Add((New-Label -Text 'Desplazamiento automatico' -X 260 -Y 606 -W 214 -H 36 -Size 9.5 -Color '#C8C8C8'))
    $st.Toggle = New-RegistroToggle -X 472 -Y 612
    $reg.Controls.Add($st.Toggle)

    $btnCopy = New-Button -Text 'Copiar' -X 948 -Y 606 -W 100 -H 36 -Back '#161616' -Fore '#E8E8E8' -Size 9 -Hover '#222222'
    $btnClear = New-Button -Text 'Borrar' -X 1058 -Y 606 -W 94 -H 36 -Back '#161616' -Fore '#E8E8E8' -Size 9 -Hover '#222222'
    $btnCopy.FlatAppearance.BorderSize = 1
    $btnCopy.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#333333')
    $btnClear.FlatAppearance.BorderSize = 1
    $btnClear.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#333333')
    $reg.Controls.AddRange(@($btnCopy, $btnClear))

    $reg.Controls.Add((New-Label -Text 'Borrar solo limpia esta vista; play.log y crashes.log no se modifican.' -X 260 -Y 650 -W 650 -H 18 -Size 7.5 -Color '#6A6A6A'))
    $reg.Controls.Add((New-Label -Text 'play.log · crashes.log' -X 900 -Y 650 -W 252 -H 18 -Size 7.5 -Color '#4E4E4E' -Align 'MiddleRight'))

    # --- bottom status bar
    $statusBar = New-Panel -X 232 -Y 688 -W 948 -H 52 -Back '#0C0C0C'
    $reg.Controls.Add($statusBar)
    $statusBar.Controls.Add((New-Panel -X 0 -Y 0 -W 948 -H 1 -Back '#222222'))
    $st.Dot = New-Label -Text ([char]0x25CF) -X 16 -Y 12 -W 16 -H 28 -Size 10 -Color '#555555' -Align 'MiddleCenter'
    $statusBar.Controls.Add($st.Dot)
    $st.Status = New-Label -Text ((T 'Juego cerrado · ') + $st.LastSessionText) -X 38 -Y 12 -W 680 -H 28 -Size 9.5 -Color '#B8B8B8'
    $statusBar.Controls.Add($st.Status)
    $st.CloseGame = New-Button -Text ([char]0x25A0 + (T '  Cerrar el juego')) -X 740 -Y 7 -W 192 -H 38 -Back '#0C0C0C' -Fore '#7A4A42' -Size 9.5 -Bold $true -Hover '#241010'
    $st.CloseGame.FlatAppearance.BorderSize = 1
    $st.CloseGame.FlatAppearance.BorderColor = [System.Drawing.ColorTranslator]::FromHtml('#4A2620')
    $st.CloseGame.Enabled = $false
    $statusBar.Controls.Add($st.CloseGame)

    # --- events
    $btnCopyDiag.Add_Click({
        try {
            $state = $script:regState
            $text = Get-RegistroDiagnosticText -State $state
            [System.Windows.Forms.Clipboard]::SetText($text)
            Show-RegistroToast -State $state -Text (T 'Diagnostico copiado al portapapeles')
        } catch {
            $state = $script:regState
            if ($state) { Show-RegistroToast -State $state -Text (T 'No se pudo copiar el diagnostico') }
        }
    })
    $btnOpenLogs.Add_Click({
        try { Open-Folder -Path (Join-Path $LarpDir 'logs') } catch {}
    })
    $btnCopy.Add_Click({
        try {
            $state = $script:regState
            $lines = New-Object System.Collections.ArrayList
            foreach ($e in $state.Entries) {
                if (Test-RegistroVisible -Entry $e -Filter $state.Filter -Search $state.Search) {
                    [void]$lines.Add($e.Plain)
                }
            }
            if ($lines.Count -eq 0) {
                Show-RegistroToast -State $state -Text (T 'No hay lineas visibles para copiar')
            } else {
                [System.Windows.Forms.Clipboard]::SetText(($lines -join "`r`n"))
                Show-RegistroToast -State $state -Text (T 'Copiadas {0} lineas' $lines.Count)
            }
        } catch {}
    })
    $btnClear.Add_Click({
        try {
            $state = $script:regState
            $state.Entries.Clear()
            $state.Counts = @{ all = 0; game = 0; shaders = 0; launcher = 0; problems = 0 }
            $state.VisibleCount = 0
            $state.NeedsRebuild = $false
            $state.Box.Clear()
            Update-RegistroChips -State $state
            Update-RegistroEmptyState -State $state
            if ($state.Jump) { $state.Jump.Visible = $false }
            Show-RegistroToast -State $state -Text (T 'Vista limpiada; los archivos siguen intactos')
        } catch {}
    })
    $st.CloseGame.Add_Click({
        $state = $script:regState
        $game = Get-GameProcess
        if (-not $game) { return }
        $answer = [System.Windows.Forms.MessageBox]::Show(
            (T 'Cerrar LarpCity ahora? Si la partida no se ha guardado, puedes perder el progreso.'),
            'LarpCity', [System.Windows.Forms.MessageBoxButtons]::YesNo, [System.Windows.Forms.MessageBoxIcon]::Warning)
        if ($answer -ne [System.Windows.Forms.DialogResult]::Yes) { return }
        try {
            [void]$game.CloseMainWindow()
            Show-RegistroToast -State $state -Text (T 'Cerrando el juego...')
        } catch {
            Show-RegistroToast -State $state -Text (T 'No se pudo cerrar el juego')
        }
    })

    $reg.Add_Shown({
        try {
            $v = 1
            $h = $script:historyForm.Handle
            $r = [DwmDark]::DwmSetWindowAttribute($h, 20, [ref]$v, 4)
            if ($r -ne 0) { [void][DwmDark]::DwmSetWindowAttribute($h, 19, [ref]$v, 4) }
        } catch {}
        try { [void][LarpWin]::SetForegroundWindow($script:historyForm.Handle) } catch {}
        try { Rebuild-RegistroView -State $script:regState } catch {}
        try { Update-RegistroSession -State $script:regState } catch {}

        $script:regTimer = New-Object System.Windows.Forms.Timer
        $script:regTimer.Interval = 1000
        $script:regTimer.Add_Tick({
            $state = $script:regState
            if (-not $state) { return }
            if (-not $state.Form -or $state.Form.IsDisposed) {
                try { $script:regTimer.Stop(); $script:regTimer.Dispose() } catch {}
                return
            }
            try {
                $state.Tick = [int]$state.Tick + 1
                Update-RegistroSession -State $state
                if (($state.Tick % 2) -eq 0) {
                    $chunk = Read-RegistroChunk -Path $state.LogPath -StartPos $state.FilePos -MaxBytes 4194304
                    if ($chunk.Reset) {
                        Reload-RegistroFromDisk -State $state
                    } elseif ($chunk.Text) {
                        $state.FilePos = $chunk.NextPos
                        $new = @(ConvertFrom-PlayLogText -Raw $chunk.Text)
                        if ($new.Count -gt 0) { Add-RegistroEntriesToState -State $state -Entries $new }
                    } elseif ($chunk.NextPos -gt $state.FilePos) {
                        $state.FilePos = $chunk.NextPos
                    }
                }
                if (($state.Tick % 5) -eq 0) {
                    Update-RegistroCrashes -State $state
                }
            } catch {}
        })
        $script:regTimer.Start()
    })
    $reg.Add_FormClosed({
        try { if ($script:regTimer) { $script:regTimer.Stop(); $script:regTimer.Dispose() } } catch {}
        $script:regTimer = $null
        $script:regState = $null
        $script:historyForm = $null
    })

    $reg.Show($form)
}

function Show-HistorySafe {
    try {
        Show-History
    } catch {
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo abrir Registros:`n`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

# ---------------------------------------------------------------- graphics window

function Get-GfxState {
    $gpu = Get-GpuInfo
    $full = if ($gpu) { $gpu.FullName } else { '' }
    $vendor = if ($gpu) { $gpu.Vendor } else { '' }
    return [pscustomobject]@{
        Gpu      = $gpu
        Name     = $full
        Vendor   = $vendor
        IsNv     = ($vendor -eq 'NVIDIA')
        IsAmd    = ($vendor -eq 'AMD')
        IsRtx50  = ($full -match 'RTX\s*50\d\d')
        IsRtx40  = ($full -match 'RTX\s*40\d\d')
        HasDlss  = (Test-Path -LiteralPath $DlssDll)
        HasDlssg = (Test-Path -LiteralPath $DlssgDll)
        HasFsr   = (Test-Path -LiteralPath $FsrDll)
        HasFsrFg = (Test-Path -LiteralPath $FsrFgDll)
        HasDitto = (Test-Path -LiteralPath $DittoSrDll)
    }
}

function Get-GfxGenInfo {
    param($State, [string]$Scaler, [string]$Fg)
    if (-not $Fg -or $Fg -eq 'off' -or $Fg -eq 'default') {
        return [pscustomobject]@{ Value = ''; Text = 'Off'; Detail = (T 'No se generan fotogramas extra.') }
    }
    if (-not $Scaler -or $Scaler -eq 'off' -or $Scaler -eq 'default') {
        return [pscustomobject]@{ Value = ''; Text = (T 'Sin escalador'); Detail = (T 'La generación necesita DLSS, FSR o DittoSR.') }
    }

    $count = 2
    if ($Fg -match '^([2-6])x$') { $count = [int]$Matches[1] }

    $dlssFgOk = $State.IsNv -and $State.HasDlssg -and ($State.IsRtx50 -or ($State.IsRtx40 -and $count -eq 2))
    if ($Scaler -eq 'dlss' -and $dlssFgOk) {
        return [pscustomobject]@{ Value = 'dlss'; Text = 'DLSS FG'; Detail = (T 'NVIDIA DLSS frame generation.') }
    }
    if ($Scaler -eq 'dittosr' -and $State.HasDitto -and $count -eq 2) {
        return [pscustomobject]@{ Value = 'ditto'; Text = 'DittoSR FG'; Detail = (T 'El generador propio de DittoSR (2x).') }
    }
    if ($count -eq 2 -and $State.HasFsrFg) {
        return [pscustomobject]@{ Value = 'fsr'; Text = 'FSR FG'; Detail = (T 'AMD FidelityFX frame generation (2x).') }
    }
    return [pscustomobject]@{ Value = 'mvfg'; Text = 'MVFG'; Detail = (T 'Generador propio de la capa: 2x a 6x en cualquier GPU.') }
}

function Select-GfxCombo {
    param($Combo, $Values, [string]$Value)
    if (-not $Combo -or -not $Values) { return }
    $i = -1
    for ($n = 0; $n -lt $Values.Count; $n++) {
        if ($Values[$n] -eq $Value) { $i = $n; break }
    }
    if ($i -lt 0 -and $Combo.Items.Count -gt 0) { $i = 0 }
    if ($i -ge 0) { $Combo.SelectedIndex = $i }
}

function Get-GfxSelection {
    $scaler = ''
    $mode = ''
    $fg = ''
    if ($script:gfxScaler -and $script:gfxScaler.SelectedIndex -ge 0) {
        $scaler = [string]$script:gfxScalerValues[$script:gfxScaler.SelectedIndex]
    }
    if ($script:gfxMode -and $script:gfxMode.SelectedIndex -ge 0) {
        $mode = [string]$script:gfxModeValues[$script:gfxMode.SelectedIndex]
    }
    if ($script:gfxFg -and $script:gfxFg.SelectedIndex -ge 0) {
        $fg = [string]$script:gfxFgValues[$script:gfxFg.SelectedIndex]
    }
    return [pscustomobject]@{ Scaler = $scaler; Mode = $mode; Fg = $fg }
}

function Update-GfxGenLabel {
    if (-not $script:gfxGenInfo -or $script:gfxGenInfo.IsDisposed) { return }
    $pick = Get-GfxSelection
    $gen = Get-GfxGenInfo -State $script:gfxState -Scaler $pick.Scaler -Fg $pick.Fg
    if ($pick.Fg -eq 'off' -or $pick.Fg -eq 'default') {
        $script:gfxGenInfo.Text = (T "Generador: no se usa (FG Off).`nSe puede activar cuando elijas DLSS, FSR o DittoSR.")
        $script:gfxGenInfo.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#8A93A8')
    } elseif (-not $gen.Value) {
        $script:gfxGenInfo.Text = (T '!  {0}' $gen.Detail)
        $script:gfxGenInfo.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
    } else {
        $script:gfxGenInfo.Text = (T 'Generador automático: {0} · {1}`n{2}' $gen.Text $pick.Fg $gen.Detail)
        $script:gfxGenInfo.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
    }
}

function Update-GfxAvailability {
    if (-not $script:gfxStatus -or $script:gfxStatus.IsDisposed) { return }
    $game = Get-GameProcess
    $hasSettings = Test-Path -LiteralPath $Settings
    if ($game) {
        $script:gfxStatus.Text = (T '!  Juego abierto (PID {0}). Ciérralo para cambiar settings.ini.' $game.Id)
        $script:gfxStatus.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FFC857')
        if ($script:gfxStatusPanel) { $script:gfxStatusPanel.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#2A2416') }
        if ($script:gfxSave) { $script:gfxSave.Enabled = $false }
    } elseif (-not $hasSettings) {
        $script:gfxStatus.Text = [char]0x2717 + (T '  No existe settings.ini. Abre el juego una vez para crear el perfil.')
        $script:gfxStatus.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FF6B6B')
        if ($script:gfxStatusPanel) { $script:gfxStatusPanel.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#2A1618') }
        if ($script:gfxSave) { $script:gfxSave.Enabled = $false }
    } else {
        $script:gfxStatus.Text = [char]0x2713 + (T '  Listo. Se guarda solo lo elegido, con backup previo de settings.ini.')
        $script:gfxStatus.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
        if ($script:gfxStatusPanel) { $script:gfxStatusPanel.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#12241C') }
        if ($script:gfxSave) { $script:gfxSave.Enabled = $true }
    }
}

function Set-GfxRecommended {
    $state = $script:gfxState
    if (-not $state) { return }
    if ($state.IsNv -and $state.HasDlss) {
        $scaler = 'dlss'
        $mode = 'quality'
        if ($state.HasDlssg -and ($state.IsRtx40 -or $state.IsRtx50)) { $fg = '2x' } else { $fg = 'off' }
    } elseif ($state.HasFsr) {
        $scaler = 'fsr'
        $mode = 'quality'
        $fg = 'off'
    } else {
        $scaler = 'off'
        $mode = 'default'
        $fg = 'off'
    }
    Select-GfxCombo -Combo $script:gfxScaler -Values $script:gfxScalerValues -Value $scaler
    Select-GfxCombo -Combo $script:gfxMode -Values $script:gfxModeValues -Value $mode
    Select-GfxCombo -Combo $script:gfxFg -Values $script:gfxFgValues -Value $fg
    Update-GfxGenLabel
}

function Save-GfxSettings {
    param($Form)
    if (Get-GameProcess) {
        [System.Windows.Forms.MessageBox]::Show((T 'Cierra el juego antes de cambiar settings.ini. Mientras juega, el juego mantiene y reescribe ese archivo.'), (T 'LarpCity · Gráficos')) | Out-Null
        Update-GfxAvailability
        return
    }
    if (-not (Test-Path -LiteralPath $Settings)) {
        [System.Windows.Forms.MessageBox]::Show((T 'No se encontro settings.ini. Abre el juego una vez para que LarpCity cree el perfil.'), (T 'LarpCity · Gráficos')) | Out-Null
        return
    }

    $state = Get-GfxState
    $pick = Get-GfxSelection
    $scaler = $pick.Scaler
    $mode = $pick.Mode
    $fg = $pick.Fg

    $scalerOk = switch ($scaler) {
        'fsr'     { $state.HasFsr }
        'dlss'    { $state.IsNv -and $state.HasDlss }
        'dittosr' { $state.HasDitto }
        'off'     { $true }
        'default' { $true }
        default   { $false }
    }
    if (-not $scalerOk) {
        [System.Windows.Forms.MessageBox]::Show((T "Ese escalador no esta disponible en esta instalacion.`n`nRevisa la columna DETECCION antes de guardar."), (T 'LarpCity · Gráficos')) | Out-Null
        return
    }
    if (-not $mode) { $mode = 'default' }

    $gen = $null
    if ($fg -ne 'off' -and $fg -ne 'default') {
        if ($scaler -eq 'off' -or $scaler -eq 'default') {
            [System.Windows.Forms.MessageBox]::Show((T 'La generacion de fotogramas necesita DLSS, FSR o DittoSR. Elige un escalador o desactiva FG.'), (T 'LarpCity · Gráficos')) | Out-Null
            return
        }
        $gen = Get-GfxGenInfo -State $state -Scaler $scaler -Fg $fg
        if (-not $gen.Value) {
            [System.Windows.Forms.MessageBox]::Show((T 'No hay generador disponible para esa combinacion.`n`n{0}' $gen.Detail), (T 'LarpCity · Gráficos')) | Out-Null
            return
        }
    }

    $summary = (T 'Escalador: {0}' $scaler) + "`n" + (T 'Calidad: {0}' $mode) + "`n" + (T 'Frame Generation: {0}' $fg)
    if ($gen) { $summary += "`n" + (T 'Generador: {0} ({1})' $gen.Text $gen.Value) }
    $answer = [System.Windows.Forms.MessageBox]::Show(
        (T 'Se guardara en settings.ini:`n`n{0}`n`nAntes se hara un backup del archivo. Continuar?' $summary),
        (T 'LarpCity · Gráficos'),
        [System.Windows.Forms.MessageBoxButtons]::YesNo,
        [System.Windows.Forms.MessageBoxIcon]::Question)
    if ($answer -ne [System.Windows.Forms.DialogResult]::Yes) { return }

    $backupDir = $null
    try {
        $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
        $backupDir = Join-Path $Backups "graphics-$stamp"
        New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
        Copy-Item -LiteralPath $Settings -Destination (Join-Path $backupDir 'settings.ini') -Force

        $note = (T 'LarpCity - cambio desde el launcher') + "`n" + (T 'Fecha: {0}' (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')) + "`n" + (T 'Perfil: {0}' $ProfileName) + "`n`n$summary`n"
        [System.IO.File]::WriteAllText((Join-Path $backupDir 'eleccion.txt'), $note, (New-Object System.Text.UTF8Encoding($false)))

        $text = [System.IO.File]::ReadAllText($Settings)
        $text = Set-IniValueText -Text $text -Key 'upscaler' -Value $scaler
        $text = Set-IniValueText -Text $text -Key 'upscaler_mode' -Value $mode
        if ($gen -and $gen.Value) {
            $text = Set-IniValueText -Text $text -Key 'frame_generator' -Value $gen.Value
        }
        $text = Set-IniValueText -Text $text -Key 'frame_generation' -Value $fg
        [System.IO.File]::WriteAllText($Settings, $text, (New-Object System.Text.UTF8Encoding($false)))

        $readUp = Get-IniValue -Path $Settings -Key 'upscaler'
        $readMode = Get-IniValue -Path $Settings -Key 'upscaler_mode'
        $readFg = Get-IniValue -Path $Settings -Key 'frame_generation'
        $readGen = Get-IniValue -Path $Settings -Key 'frame_generator'
        $genOk = (-not $gen) -or (-not $gen.Value) -or ($readGen -eq $gen.Value)
        if ($readUp -ne $scaler -or $readMode -ne $mode -or $readFg -ne $fg -or -not $genOk) {
            Copy-Item -LiteralPath (Join-Path $backupDir 'settings.ini') -Destination $Settings -Force
            throw (T 'La verificacion fallo y se restauro el settings.ini anterior.')
        }

        [System.Windows.Forms.MessageBox]::Show(
            (T 'Guardado en settings.ini.`n`nBackup: {0}`n`nSe aplica la proxima vez que abras el juego. No se han tocado saves ni cache.' $backupDir),
            (T 'LarpCity · Gráficos')) | Out-Null
        if ($Form -and -not $Form.IsDisposed) { $Form.Close() }
        Update-All
    } catch {
        $msg = $_.Exception.Message
        if ($backupDir -and (Test-Path -LiteralPath (Join-Path $backupDir 'settings.ini'))) {
            try { Copy-Item -LiteralPath (Join-Path $backupDir 'settings.ini') -Destination $Settings -Force } catch {}
        }
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo guardar settings.ini:`n`n{0}' $msg), (T 'LarpCity · Gráficos')) | Out-Null
    }
}

function Show-Graphics {
    if ($script:gfxForm -and -not $script:gfxForm.IsDisposed) {
        try { $script:gfxForm.Activate() } catch {}
        return
    }

    $state = Get-GfxState
    $curScaler = Get-IniValue -Path $Settings -Key 'upscaler'
    if (-not $curScaler) { $curScaler = 'off' }
    $curMode = Get-IniValue -Path $Settings -Key 'upscaler_mode'
    if (-not $curMode) { $curMode = 'default' }
    $curFg = Get-IniValue -Path $Settings -Key 'frame_generation'
    if (-not $curFg) { $curFg = 'off' }

    $gc = New-Object System.Windows.Forms.Form
    $gc.Text = (T 'LarpCity · Gráficos')
    $gc.ClientSize = New-Object System.Drawing.Size(660, 600)
    $gc.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $gc.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedSingle
    $gc.MaximizeBox = $false
    $gc.MinimizeBox = $false
    $gc.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#0D0F14')
    $gc.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $gc.ShowInTaskbar = $false
    try { if ($form.Icon) { $gc.Icon = $form.Icon } } catch {}
    $script:gfxForm = $gc
    $script:gfxState = $state

    $gh = New-Panel -X 0 -Y 0 -W 660 -H 72 -Back '#12151D'
    $gh.Controls.Add((New-Label -Text 'GRÁFICOS' -X 24 -Y 4 -W 400 -H 44 -Size 22 -Color '#22C55E' -Bold $true))
    $gh.Controls.Add((New-Label -Text 'Escalado y generación de fotogramas · se guarda en settings.ini' -X 26 -Y 44 -W 580 -H 18 -Size 8 -Color '#8A93A8'))
    $gc.Controls.Add($gh)
    $gaccent = New-Panel -X 0 -Y 72 -W 660 -H 2 -Back '#22C55E'
    $gc.Controls.Add($gaccent)

    $left = New-Panel -X 20 -Y 88 -W 380 -H 368
    $left.Controls.Add((New-Label -Text 'AJUSTES DE IMAGEN' -X 16 -Y 12 -W 340 -H 20 -Size 8 -Color '#8A93A8' -Bold $true))
    $gc.Controls.Add($left)

    # --- scaler
    $left.Controls.Add((New-Label -Text 'Escalador' -X 16 -Y 40 -W 340 -H 18 -Size 8.5 -Color '#C3CAD8'))
    $scalerValues = New-Object System.Collections.ArrayList
    $scalerCombo = New-Combo -X 16 -Y 60 -W 348
    $scalerPairs = @(
        @{ V = 'dlss';    T = 'DLSS';                      Ok = ($state.IsNv -and $state.HasDlss) },
        @{ V = 'fsr';     T = 'FSR';                       Ok = $state.HasFsr },
        @{ V = 'dittosr'; T = 'DittoSR';                   Ok = $state.HasDitto },
        @{ V = 'off';     T = (T 'Off (escalado del juego)'); Ok = $true },
        @{ V = 'default'; T = (T 'Default (juego)');           Ok = $true }
    )
    foreach ($pair in $scalerPairs) {
        if (-not $pair.Ok -and $pair.V -ne $curScaler) { continue }
        $txt = $pair.T
        if (-not $pair.Ok) { $txt += (T '  (no disponible)') }
        [void]$scalerCombo.Items.Add($txt)
        [void]$scalerValues.Add($pair.V)
    }
    $left.Controls.Add($scalerCombo)

    # --- quality
    $left.Controls.Add((New-Label -Text 'Calidad' -X 16 -Y 98 -W 340 -H 18 -Size 8.5 -Color '#C3CAD8'))
    $modeValues = New-Object System.Collections.ArrayList
    $modeCombo = New-Combo -X 16 -Y 118 -W 348
    $modePairs = @(
        @{ V = 'default';         T = (T 'Default (juego)') },
        @{ V = 'native';          T = 'Native' },
        @{ V = 'ultra quality';   T = (T 'Ultra Quality') },
        @{ V = 'quality';         T = 'Quality' },
        @{ V = 'balanced';        T = 'Balanced' },
        @{ V = 'performance';     T = 'Performance' },
        @{ V = 'ultra performance'; T = (T 'Ultra Performance') }
    )
    foreach ($pair in $modePairs) {
        [void]$modeCombo.Items.Add($pair.T)
        [void]$modeValues.Add($pair.V)
    }
    $left.Controls.Add($modeCombo)

    # --- frame generation
    $left.Controls.Add((New-Label -Text 'Generación de fotogramas' -X 16 -Y 156 -W 340 -H 18 -Size 8.5 -Color '#C3CAD8'))
    $fgValues = New-Object System.Collections.ArrayList
    $fgCombo = New-Combo -X 16 -Y 176 -W 348
    $fgPairs = @(
        @{ V = 'off';     T = 'Off' },
        @{ V = '2x';      T = (T '2x (1 fotograma extra)') },
        @{ V = '3x';      T = (T '3x (2 fotogramas extra)') },
        @{ V = '4x';      T = (T '4x (3 fotogramas extra)') },
        @{ V = '5x';      T = (T '5x (4 fotogramas extra)') },
        @{ V = '6x';      T = (T '6x (5 fotogramas extra)') },
        @{ V = 'default'; T = (T 'Default (juego)') }
    )
    foreach ($pair in $fgPairs) {
        [void]$fgCombo.Items.Add($pair.T)
        [void]$fgValues.Add($pair.V)
    }
    $left.Controls.Add($fgCombo)

    $script:gfxScaler = $scalerCombo
    $script:gfxScalerValues = $scalerValues
    $script:gfxMode = $modeCombo
    $script:gfxModeValues = $modeValues
    $script:gfxFg = $fgCombo
    $script:gfxFgValues = $fgValues

    $genInfo = New-Label -Text '' -X 16 -Y 214 -W 348 -H 64 -Size 8 -Color '#8A93A8'
    $genInfo.AutoEllipsis = $false
    $left.Controls.Add($genInfo)
    $script:gfxGenInfo = $genInfo

    $btnGfxRec = New-Button -Text 'Aplicar recomendado para esta GPU' -X 16 -Y 286 -W 348 -H 34 -Back '#232838' -Fore '#E8ECF4' -Size 8.5 -Hover '#2E3548'
    $left.Controls.Add($btnGfxRec)
    $left.Controls.Add((New-Label -Text 'Consejo: NVIDIA RTX 40/50 → DLSS Quality + 2x. AMD → FSR Quality y FG Off. Se aplica al iniciar el juego.' -X 16 -Y 328 -W 348 -H 32 -Size 7.5 -Color '#6F7890'))

    # --- detection
    $right = New-Panel -X 416 -Y 88 -W 224 -H 368
    $right.Controls.Add((New-Label -Text 'DETECCIÓN' -X 16 -Y 12 -W 192 -H 20 -Size 8 -Color '#8A93A8' -Bold $true))
    $gc.Controls.Add($right)

    $gpuTxt = if ($state.Name) { $state.Name } else { (T 'GPU no detectada') }
    $lblGfxGpu = New-Label -Text $gpuTxt -X 16 -Y 36 -W 192 -H 34 -Size 8.5 -Color '#E8ECF4' -Bold $true
    $lblGfxGpu.AutoEllipsis = $true
    $right.Controls.Add($lblGfxGpu)

    $detRows = @(
        @{ N = 'DLSS';    Ok = ($state.IsNv -and $state.HasDlss); D = $(if (-not $state.HasDlss) { (T 'sin DLL') } elseif (-not $state.IsNv) { (T 'solo NVIDIA') } else { 'listo' }) },
        @{ N = (T 'DLSS FG'); Ok = ($state.IsNv -and $state.HasDlssg -and ($state.IsRtx40 -or $state.IsRtx50)); D = $(if (-not $state.HasDlssg) { (T 'sin DLL') } elseif (-not $state.IsNv) { (T 'solo NVIDIA') } elseif (-not ($state.IsRtx40 -or $state.IsRtx50)) { (T 'RTX 40+') } else { (T 'RTX 40/50') }) },
        @{ N = 'FSR';     Ok = $state.HasFsr;   D = $(if ($state.HasFsr) { 'listo' } else { (T 'sin DLL') }) },
        @{ N = (T 'FSR FG');  Ok = $state.HasFsrFg; D = $(if ($state.HasFsrFg) { 'listo' } else { (T 'sin DLL') }) },
        @{ N = 'DittoSR'; Ok = $state.HasDitto; D = $(if ($state.HasDitto) { 'listo' } else { (T 'no instalado') }) }
    )
    $rowY = 80
    foreach ($row in $detRows) {
        $mark = if ($row.Ok) { [char]0x2713 } else { [char]0x2717 }
        $col = if ($row.Ok) { '#3DDC97' } else { '#FF6B6B' }
        $right.Controls.Add((New-Label -Text $row.N -X 16 -Y $rowY -W 84 -H 20 -Size 8 -Color '#8A93A8'))
        $right.Controls.Add((New-Label -Text (T '{0} {1}' $mark (T $row.D)) -X 96 -Y $rowY -W 112 -H 20 -Size 7.5 -Color $col -Align 'MiddleRight'))
        $rowY += 25
    }
    $right.Controls.Add((New-Label -Text 'DLSS FG real necesita RTX 40/50. En RTX 20/30 usa FSR o MVFG.' -X 16 -Y 214 -W 192 -H 46 -Size 7.5 -Color '#6F7890'))
    $right.Controls.Add((New-Label -Text 'FSR y DittoSR generan 2x. MVFG llega a 6x en cualquier GPU.' -X 16 -Y 268 -W 192 -H 36 -Size 7.5 -Color '#6F7890'))
    $right.Controls.Add((New-Label -Text $(if ($ProfileName) { (T 'Perfil: {0}' $ProfileName) } else { (T 'Perfil: no detectado') }) -X 16 -Y 330 -W 192 -H 20 -Size 7 -Color '#4E5668'))

    # --- status + buttons
    $statusPanel = New-Panel -X 20 -Y 468 -W 620 -H 44 -Back '#161A23'
    $statusLbl = New-Label -Text '' -X 12 -Y 6 -W 596 -H 32 -Size 8.5
    $statusPanel.Controls.Add($statusLbl)
    $gc.Controls.Add($statusPanel)
    $script:gfxStatus = $statusLbl
    $script:gfxStatusPanel = $statusPanel

    $btnGfxSave = New-Button -Text 'Guardar en settings.ini' -X 360 -Y 522 -W 152 -H 40 -Back '#22C55E' -Fore '#FFFFFF' -Size 9 -Bold $true -Hover '#3BE477'
    $btnGfxCancel = New-Button -Text 'Cancelar' -X 520 -Y 522 -W 120 -H 40 -Back '#232838' -Hover '#2E3548'
    $gc.Controls.AddRange(@($btnGfxSave, $btnGfxCancel))
    $script:gfxSave = $btnGfxSave
    $gc.Controls.Add((New-Label -Text 'Backup automático de settings.ini antes de guardar.' -X 20 -Y 532 -W 324 -H 20 -Size 7.5 -Color '#6F7890'))
    $gc.Controls.Add((New-Label -Text 'No toca saves, caché ni opciones de rendimiento. Los cambios se aplican al abrir el juego.' -X 20 -Y 572 -W 620 -H 18 -Size 7.5 -Color '#4E5668'))

    $scalerCombo.Add_SelectedIndexChanged({ Update-GfxGenLabel })
    $fgCombo.Add_SelectedIndexChanged({ Update-GfxGenLabel })
    $btnGfxRec.Add_Click({ Set-GfxRecommended })
    $btnGfxSave.Add_Click({ Save-GfxSettings -Form $script:gfxForm })
    $btnGfxCancel.Add_Click({ if ($script:gfxForm) { $script:gfxForm.Close() } })

    Select-GfxCombo -Combo $scalerCombo -Values $scalerValues -Value $curScaler
    Select-GfxCombo -Combo $modeCombo -Values $modeValues -Value $curMode
    Select-GfxCombo -Combo $fgCombo -Values $fgValues -Value $curFg
    Update-GfxGenLabel
    Update-GfxAvailability

    $script:gfxTimer = New-Object System.Windows.Forms.Timer
    $script:gfxTimer.Interval = 2000
    $script:gfxTimer.Add_Tick({ Update-GfxAvailability })

    $gc.Add_Shown({
        try {
            $v = 1
            $h = $script:gfxForm.Handle
            $r = [DwmDark]::DwmSetWindowAttribute($h, 20, [ref]$v, 4)
            if ($r -ne 0) { [void][DwmDark]::DwmSetWindowAttribute($h, 19, [ref]$v, 4) }
        } catch {}
        try { $script:gfxTimer.Start() } catch {}
        try { [void][LarpWin]::SetForegroundWindow($script:gfxForm.Handle) } catch {}
        Update-GfxAvailability
    })
    $gc.Add_FormClosed({
        try { $script:gfxTimer.Stop(); $script:gfxTimer.Dispose() } catch {}
        $script:gfxTimer = $null
        $script:gfxForm = $null
        $script:gfxStatus = $null
        $script:gfxStatusPanel = $null
        $script:gfxSave = $null
    })

    [void]$gc.ShowDialog($form)
}

function Show-GraphicsSafe {
    try {
        Show-Graphics
    } catch {
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo abrir el panel Graficos:`n`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

# ---------------------------------------------------------------- NVIDIA dialogs

function Show-NvConfirmDialog {
    param(
        [string]$Kicker, [string]$Heading, [string]$Body,
        [string]$OkText = 'Aceptar', [string]$CancelText = 'Cancelar'
    )
    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'LarpCity · NVIDIA')
    $dlg.ClientSize = New-Object System.Drawing.Size(480, 330)
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W 480 -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text $Kicker -X 24 -Y 22 -W 432 -H 20 -Size 9 -Color '#8C8C8C' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $Heading -X 24 -Y 44 -W 432 -H 34 -Size 14 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $Body -X 24 -Y 88 -W 432 -H 142 -Size 9.5 -Color '#B8B8B8' -Align 'TopLeft'))
    $btnOk = New-Button -Text $OkText -X 24 -Y 266 -W 220 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $btnCancel = New-Button -Text $CancelText -X 320 -Y 266 -W 136 -H 42 -Back '#212121' -Fore '#E8E8E8' -Size 10.5 -Hover '#2C2C2C'
    $dlg.Controls.Add($btnOk)
    $dlg.Controls.Add($btnCancel)
    $btnOk.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $btnCancel.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::Cancel })
    $dlg.AcceptButton = $btnOk
    $dlg.CancelButton = $btnCancel
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) { $res = $dlg.ShowDialog($form) } else { $res = $dlg.ShowDialog() }
    $dlg.Dispose()
    return ($res -eq [System.Windows.Forms.DialogResult]::OK)
}

function Show-NvInfoDialog {
    param(
        [string]$Kicker, [string]$Heading, [string]$Body,
        [string]$Button = 'Cerrar', [int]$Height = 300
    )
    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'LarpCity · NVIDIA')
    $dlg.ClientSize = New-Object System.Drawing.Size(480, $Height)
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W 480 -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text $Kicker -X 24 -Y 22 -W 432 -H 20 -Size 9 -Color '#8C8C8C' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $Heading -X 24 -Y 44 -W 432 -H 34 -Size 14 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $Body -X 24 -Y 88 -W 432 -H ($Height - 158) -Size 9.5 -Color '#B8B8B8' -Align 'TopLeft'))
    $btnOk = New-Button -Text $Button -X 316 -Y ($Height - 60) -W 140 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $dlg.Controls.Add($btnOk)
    $btnOk.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $dlg.AcceptButton = $btnOk
    $dlg.CancelButton = $btnOk
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) { [void]$dlg.ShowDialog($form) } else { [void]$dlg.ShowDialog() }
    $dlg.Dispose()
}

function Show-NvBuildGuide {
    $steps = @(
        (T 'El build AMD no activa DLSS ni el perfil NVIDIA. Pasa al build NVIDIA FULL; tus partidas y ajustes se conservan.'),
        '',
        (T '1. Descarga el ZIP NVIDIA FULL de LarpCity v1.3.x.'),
        (T '2. Cierra el juego y el launcher. Extráelo en una carpeta NUEVA y vacía (no dentro de la carpeta del juego).'),
        (T '3. En la carpeta nueva ejecuta update-from-old-folder.cmd y elige tu carpeta Larp actual: trae partidas, ajustes, mods y game-dir.txt.'),
        (T '4. Como administrador, en la carpeta nueva Larp\bin: .\larp.exe nv-profile --mb 2048'),
        (T '5. Inicia con series-s.cmd. El primer arranque reconstruye la caché de shaders (30-60 min); déjalo terminar.'),
        (T '6. En Ajustes > ajustes gráficos: DLSS Quality. FG 2x solo en RTX 40/50.')
    ) -join "`r`n"

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'LarpCity · Build NVIDIA')
    $dlg.ClientSize = New-Object System.Drawing.Size(520, 430)
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W 520 -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text 'CÓMO CAMBIAR AL BUILD NVIDIA' -X 24 -Y 22 -W 472 -H 20 -Size 9 -Color '#8C8C8C' -Bold $true))
    $dlg.Controls.Add((New-Label -Text 'Tu GPU es NVIDIA, pero el juego instalado es AMD' -X 24 -Y 44 -W 472 -H 34 -Size 14 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $steps -X 24 -Y 88 -W 472 -H 252 -Size 10 -Color '#C8C8C8' -Align 'TopLeft'))
    $btnFolder = New-Button -Text 'Abrir carpeta del juego' -X 24 -Y 362 -W 220 -H 42 -Back '#212121' -Fore '#F0F0F0' -Size 10.5 -Hover '#2C2C2C'
    $btnClose = New-Button -Text 'Cerrar' -X 372 -Y 362 -W 124 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $dlg.Controls.Add($btnFolder)
    $dlg.Controls.Add($btnClose)
    $btnFolder.Add_Click({ try { Open-Folder -Path $Root } catch {} })
    $btnClose.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $dlg.AcceptButton = $btnClose
    $dlg.CancelButton = $btnClose
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) { [void]$dlg.ShowDialog($form) } else { [void]$dlg.ShowDialog() }
    $dlg.Dispose()
}

function Invoke-NvProfileApply {
    $body = (T "El shader heap de NVIDIA está en 512 MB (por defecto), lo que puede causar crashes 0x887A0005.`r`n`r`nSe ejecutará una vez larp.exe nv-profile --mb 2048 como administrador (Windows pedirá permiso). Solo cambia el perfil de NVIDIA: no toca partidas, ajustes ni archivos del juego. Si el juego está abierto, ciérralo y vuelve a abrirlo después.")
    $go = Show-NvConfirmDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'Aplicar perfil NVIDIA (2048 MB)') -Body $body -OkText (T 'Aplicar ahora') -CancelText (T 'Más tarde')
    if (-not $go) { return }

    $err = ''
    $code = $null
    try {
        $p = Start-Process -FilePath $LarpExe -ArgumentList (T 'nv-profile --mb 2048') -WorkingDirectory (Split-Path -Parent $LarpExe) -Verb RunAs -PassThru -Wait -ErrorAction Stop
        try { $code = $p.ExitCode } catch { $code = $null }
    } catch {
        $ex = $_.Exception
        $msg = $ex.Message
        $isCancel = ($msg -match '(?i)cancel|1223')
        if (-not $isCancel) {
            $cur = $ex
            while ($cur -and -not $isCancel) {
                try {
                    if ($cur -is [System.ComponentModel.Win32Exception] -and $cur.NativeErrorCode -eq 1223) { $isCancel = $true }
                } catch {}
                $cur = $cur.InnerException
            }
        }
        if ($isCancel) { $err = 'cancelado' } else { $err = $msg }
    }
    if (-not $err -and $null -ne $code -and $code -ne 0) { $err = (T 'larp.exe terminó con código {0}' $code) }

    $heap = Get-NvHeapState -Refresh
    try { Update-All } catch {}

    if ($err -eq 'cancelado') {
        Show-NvInfoDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'Sin cambios') -Body (T 'Se canceló el permiso de administrador. El perfil NVIDIA no se modificó; puedes intentarlo de nuevo cuando quieras.') -Button 'Cerrar' -Height 290
        return
    }
    if ($err) {
        Show-NvInfoDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'No se pudo aplicar') -Body ((T 'No se pudo ejecutar nv-profile --mb 2048:`n{0}`n`nPuedes ejecutarlo a mano en Larp\bin como administrador.' $err)) -Button 'Cerrar' -Height 330
        return
    }
    if ($heap -and $heap.Known -and -not $heap.Default) {
        Show-NvInfoDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'Perfil NVIDIA aplicado') -Body ((T 'Shader heap en {0} MB. Cierra el juego y vuelve a abrirlo para que lo use. El aviso desaparece cuando el perfil y DLSS Quality estén activos.' $heap.Mb)) -Button 'Cerrar' -Height 300
    } else {
        Show-NvInfoDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'Perfil NVIDIA aplicado') -Body (T 'Se ejecutó nv-profile --mb 2048. El cambio se aplica la próxima vez que inicies el juego. Cierra el juego y vuelve a abrirlo.') -Button 'Cerrar' -Height 300
    }
}

function Invoke-NvNoticeAction {
    $diag = $script:nvNoticeDiag
    if (-not $diag -or -not $diag.Show) { return }
    if ($diag.Action -eq 'guide') {
        Show-NvBuildGuide
    } elseif ($diag.Action -eq 'apply') {
        Invoke-NvProfileApply
    } elseif ($diag.Action -eq 'graphics') {
        $body = (T 'En una GPU NVIDIA se recomienda DLSS Quality para el perfil Series S. Se abrirá el panel de ajustes gráficos; solo cambia settings.ini cuando pulses Guardar y el juego esté cerrado.')
        if (Show-NvConfirmDialog -Kicker (T 'AVISO NVIDIA') -Heading (T 'DLSS no está activo') -Body $body -OkText (T 'Abrir ajustes gráficos') -CancelText 'Cerrar') {
            Show-GraphicsSafe
            try { Update-All } catch {}
        }
    }
}

# ---------------------------------------------------------------- updates

function Set-UpdateStatus {
    param([string]$Text)
    if (-not $script:lblVersion) { return }
    if ($Text) {
        $script:lblVersion.Text = $Text
        $script:lblVersion.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
    } else {
        $script:lblVersion.Text = (T '{0} · launcher v{1}' $GameVersion $script:LauncherVersion)
        $script:lblVersion.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#7A7A7A')
        try { $script:tipVersion.SetToolTip($script:lblVersion, (T 'Clic para buscar actualizacion')) } catch {}
    }
}

function Set-UpdateAvailableStatus {
    param([string]$Version)
    $script:UpdateAvailableVersion = $Version
    if (-not $script:lblVersion) { return }
    $script:lblVersion.Text = (T 'v{0} disponible · clic para instalar' $Version)
    $script:lblVersion.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#FACC15')
    try { $script:tipVersion.SetToolTip($script:lblVersion, (T 'Actualizacion v{0} disponible. Clic para instalarla.' $Version)) } catch {}
}

function Show-UpdateAvailable {
    param([string]$Version, [string]$Notes)
    if (-not $Notes) { $Notes = (T 'Mejoras y correcciones del launcher.') }

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'LarpCity · Actualizacion')
    $dlg.ClientSize = New-Object System.Drawing.Size(460, 276)
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W 460 -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text 'ACTUALIZACIÓN DISPONIBLE' -X 24 -Y 22 -W 412 -H 20 -Size 9 -Color '#8C8C8C' -Bold $true))
    $dlg.Controls.Add((New-Label -Text ('v' + $Version) -X 24 -Y 44 -W 412 -H 40 -Size 20 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text 'Hay una versión nueva del launcher. Se actualiza solo el launcher, con backup y sin tocar partidas.' -X 24 -Y 90 -W 412 -H 38 -Size 9 -Color '#A8A8A8'))
    $dlg.Controls.Add((New-Label -Text $Notes -X 24 -Y 136 -W 412 -H 58 -Size 9 -Color '#B8B8B8'))

    $btnInstall = New-Button -Text 'Instalar ahora' -X 24 -Y 212 -W 200 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $btnLater = New-Button -Text 'Más tarde' -X 300 -Y 212 -W 136 -H 42 -Back '#212121' -Fore '#E8E8E8' -Size 10.5 -Hover '#2C2C2C'
    $dlg.Controls.Add($btnInstall)
    $dlg.Controls.Add($btnLater)
    $btnInstall.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $btnLater.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::Cancel })
    $dlg.AcceptButton = $btnInstall
    $dlg.CancelButton = $btnLater
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) {
        $result = $dlg.ShowDialog($form)
    } else {
        $result = $dlg.ShowDialog()
    }
    $dlg.Dispose()
    return ($result -eq [System.Windows.Forms.DialogResult]::OK)
}

function Show-UpdateInstalled {
    param([string]$Version, [string]$Backup)

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'LarpCity · Actualizacion')
    $dlg.ClientSize = New-Object System.Drawing.Size(460, 260)
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W 460 -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text 'ACTUALIZACIÓN INSTALADA' -X 24 -Y 22 -W 412 -H 20 -Size 9 -Color '#4ADE80' -Bold $true))
    $dlg.Controls.Add((New-Label -Text (T 'v{0} lista' $Version) -X 24 -Y 44 -W 412 -H 40 -Size 20 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text 'Cierra y vuelve a abrir el launcher para aplicar los cambios. Tus partidas, ajustes y mods no se han tocado.' -X 24 -Y 94 -W 412 -H 48 -Size 9.5 -Color '#A8A8A8'))
    $backupLabel = New-Label -Text ((T 'Backup: ') + $Backup) -X 24 -Y 150 -W 412 -H 30 -Size 8.5 -Color '#7A7A7A'
    $backupLabel.AutoEllipsis = $true
    $dlg.Controls.Add($backupLabel)

    $btnRestart = New-Button -Text 'Reiniciar ahora' -X 24 -Y 198 -W 200 -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $btnClose = New-Button -Text 'Cerrar' -X 300 -Y 198 -W 136 -H 42 -Back '#212121' -Fore '#E8E8E8' -Size 10.5 -Hover '#2C2C2C'
    $dlg.Controls.Add($btnRestart)
    $dlg.Controls.Add($btnClose)
    $btnRestart.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $btnClose.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::Cancel })
    $dlg.AcceptButton = $btnRestart
    $dlg.CancelButton = $btnClose
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) {
        $result = $dlg.ShowDialog($form)
    } else {
        $result = $dlg.ShowDialog()
    }
    $dlg.Dispose()
    return ($result -eq [System.Windows.Forms.DialogResult]::OK)
}

function Get-LauncherNewsStateFile {
    $override = [Environment]::GetEnvironmentVariable('LARPCITY_NEWS_STATE')
    if ($override) { return $override.Trim() }
    return (Join-Path $ScriptDir 'launcher-novedades.txt')
}

function Get-SeenLauncherNewsVersion {
    try {
        $path = Get-LauncherNewsStateFile
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return $null }
        foreach ($line in [System.IO.File]::ReadAllLines($path)) {
            $t = ([string]$line).Trim()
            if (-not $t) { continue }
            try { return [version]$t } catch { return $null }
        }
    } catch {}
    return $null
}

function Save-SeenLauncherNewsVersion {
    param([string]$Version)
    try {
        $path = Get-LauncherNewsStateFile
        $dir = Split-Path -Parent $path
        if ($dir -and -not (Test-Path -LiteralPath $dir -PathType Container)) {
            New-Item -ItemType Directory -Path $dir -Force | Out-Null
        }
        [System.IO.File]::WriteAllText($path, ([string]$Version).Trim() + [Environment]::NewLine, (New-Object System.Text.UTF8Encoding($false)))
        return $true
    } catch { return $false }
}

function Get-PreviousLauncherVersionFromBackup {
    try {
        if (-not (Test-Path -LiteralPath $Backups -PathType Container)) { return $null }
        $dirs = @(Get-ChildItem -LiteralPath $Backups -Directory -Filter 'launcher-update-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending)
        foreach ($d in $dirs) {
            $old = Join-Path $d.FullName 'LarpCity Launcher.ps1'
            if (-not (Test-Path -LiteralPath $old -PathType Leaf)) { continue }
            try {
                $txt = [System.IO.File]::ReadAllText($old, [System.Text.Encoding]::UTF8)
                $m = [regex]::Match($txt, '(?m)^\s*\$script:LauncherVersion\s*=\s*''([0-9][0-9.]*)''')
                if ($m.Success) { return [version]$m.Groups[1].Value }
            } catch {}
        }
    } catch {}
    return $null
}

function Show-LauncherWhatsNew {
    param(
        [string]$Version = $script:LauncherVersion,
        $PreviousVersion = $null,
        [switch]$Manual
    )

    $cat = $script:LauncherNovedades
    if ($script:UiLang -eq 'en') { $cat = $script:LauncherNovedadesEn }
    $items = @()
    try {
        if ($cat.Contains($Version)) { $items = @($cat[$Version]) }
    } catch {}
    if ($items.Count -eq 0) {
        $items = @((T 'Mejoras y correcciones del launcher. Tus partidas, ajustes y mods no se tocan.'))
    }

    $prev = $null
    if ($PreviousVersion) { try { $prev = [version]$PreviousVersion } catch { $prev = $null } }

    $dialogW = 520
    $marginX = 24
    $textW = 450
    $measureFont = New-Object System.Drawing.Font('Segoe UI', 10)
    $rows = @()
    foreach ($item in $items) {
        $measured = [System.Windows.Forms.TextRenderer]::MeasureText([string]$item, $measureFont, (New-Object System.Drawing.Size($textW, 0)), [System.Windows.Forms.TextFormatFlags]::WordBreak)
        $rows += [pscustomobject]@{ Text = [string]$item; H = [Math]::Max(20, [int]$measured.Height + 2) }
    }
    $measureFont.Dispose()

    $heading = (T 'Novedades de v{0}' $Version)
    $subText = (T 'Esto es lo nuevo del launcher. Tus partidas, ajustes y mods no se tocan.')
    if ($Manual) {
        $subText = (T 'Lo nuevo del launcher. Tus partidas, ajustes y mods no se tocan.')
    } elseif ($prev) {
        $heading = (T 'Actualizado a v{0}' $Version)
        $subText = (T 'Actualizado de v{0} a v{1}. Tus partidas, ajustes y mods no se tocaron.' $prev.ToString() $Version)
    }

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = (T 'VODKA/LARP · Novedades')
    $dlg.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::FixedDialog
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false
    $dlg.ShowInTaskbar = $false
    $dlg.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterParent
    $dlg.BackColor = [System.Drawing.ColorTranslator]::FromHtml('#141414')
    $dlg.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $dlg.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::None
    $dlg.TopMost = $true
    try { if ($form.Icon) { $dlg.Icon = $form.Icon } } catch {}

    $dlg.Controls.Add((New-Panel -X 0 -Y 0 -W $dialogW -H 3 -Back '#22C55E'))
    $dlg.Controls.Add((New-Label -Text 'NOVEDADES · VODKA/LARP LAUNCHER' -X $marginX -Y 22 -W ($dialogW - 48) -H 20 -Size 9 -Color '#4ADE80' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $heading -X $marginX -Y 44 -W ($dialogW - 48) -H 40 -Size 20 -Color '#FFFFFF' -Bold $true))
    $dlg.Controls.Add((New-Label -Text $subText -X $marginX -Y 88 -W ($dialogW - 48) -H 36 -Size 9.5 -Color '#A8A8A8' -Align 'TopLeft'))

    $y = 132
    foreach ($row in $rows) {
        $dlg.Controls.Add((New-Label -Text ([string][char]0x25CF) -X $marginX -Y ($y + 3) -W 14 -H 18 -Size 8 -Color '#22C55E'))
        $dlg.Controls.Add((New-Label -Text $row.Text -X ($marginX + 20) -Y $y -W $textW -H $row.H -Size 10 -Color '#D8D8D8' -Align 'TopLeft'))
        $y += $row.H + 9
    }

    $tipY = $y + 2
    $dlg.Controls.Add((New-Label -Text 'También podés abrir esta ventana desde Sistema › Ver novedades.' -X $marginX -Y $tipY -W ($dialogW - 48) -H 18 -Size 8.5 -Color '#7A7A7A'))
    $buttonsY = $tipY + 30
    $okW = 180
    $btnOk = New-Button -Text 'Entendido' -X ($dialogW - $marginX - $okW) -Y $buttonsY -W $okW -H 42 -Back '#22C55E' -Fore '#07120B' -Size 10.5 -Bold $true -Hover '#3BE477'
    $btnOk.Add_Click({ param($sender, $e); $sender.FindForm().DialogResult = [System.Windows.Forms.DialogResult]::OK })
    $dlg.Controls.Add($btnOk)
    $dlg.AcceptButton = $btnOk
    $dlg.CancelButton = $btnOk
    $dialogH = $buttonsY + 42 + 22
    $dlg.ClientSize = New-Object System.Drawing.Size($dialogW, $dialogH)
    $dlg.Add_Shown({
        param($sender, $e)
        Set-DarkTitleBar -Target $sender
        try { $sender.Activate() } catch {}
    })

    Set-OpaqueLabelBackgrounds -Parent $dlg
    if ($form -and -not $form.IsDisposed) {
        [void]$dlg.ShowDialog($form)
    } else {
        [void]$dlg.ShowDialog()
    }
    $dlg.Dispose()
}

function Invoke-LauncherNewsCheck {
    if ($script:SkipNovedades -or $script:newsCheckDone) { return }
    $current = $null
    try { $current = [version]$script:LauncherVersion } catch { return }
    $script:newsCheckDone = $true
    $seen = Get-SeenLauncherNewsVersion
    if ($seen -and $seen -eq $current) { return }
    $previous = $null
    if ($seen -and $seen -lt $current) {
        $previous = $seen
    } elseif (-not $seen) {
        $backupPrevious = Get-PreviousLauncherVersionFromBackup
        if ($backupPrevious -and $backupPrevious -lt $current) { $previous = $backupPrevious }
    }
    Show-LauncherWhatsNew -Version $script:LauncherVersion -PreviousVersion $previous
    [void](Save-SeenLauncherNewsVersion -Version $script:LauncherVersion)
}

function Complete-LauncherUpdate {
    param([string]$Json, [bool]$Manual)

    $Json = ([string]$Json).Trim()
    if ($Json.Length -gt 0 -and $Json[0] -eq [char]0xFEFF) { $Json = $Json.Substring(1) }
    try { $manifest = $Json | ConvertFrom-Json } catch { throw (T 'El archivo de actualizacion no es JSON valido.') }
    if (-not $manifest -or [string]$manifest.app -ne 'LarpCity Launcher') { throw (T 'El archivo de actualizacion no es de LarpCity.') }
    try { $newVersion = [version]([string]$manifest.version) } catch { throw (T 'La version del archivo de actualizacion no es valida.') }
    try { $currentVersion = [version]$script:LauncherVersion } catch { $currentVersion = [version]'0.0.0' }

    if ($newVersion -le $currentVersion) {
        if ($Manual) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'Ya tienes la ultima version (v{0}).' $script:LauncherVersion), 'LarpCity') | Out-Null
            Set-UpdateStatus $null
        }
        return
    }

    $allowed = @('LarpCity Launcher.ps1', 'LarpCity Launcher.cmd', 'LarpCity Launcher.vbs', 'LEEME-LAUNCHER.txt')
    $prepared = New-Object System.Collections.ArrayList
    $hasLauncher = $false
    foreach ($f in @($manifest.files)) {
        $name = [string]$f.name
        if (-not $name -or $allowed -notcontains $name) { throw (T 'Archivo no permitido en la actualizacion: {0}' $name) }
        if ([System.IO.Path]::GetFileName($name) -ne $name) { throw (T 'Nombre de archivo no permitido: {0}' $name) }
        $b64 = [string]$f.data
        if (-not $b64) { throw (T 'Falta el contenido de {0}.' $name) }
        try { $bytes = [Convert]::FromBase64String($b64) } catch { throw (T 'El contenido de {0} no es valido.' $name) }
        $sha = [System.Security.Cryptography.SHA256]::Create()
        $hash = (($sha.ComputeHash($bytes) | ForEach-Object { $_.ToString('X2') }) -join '')
        $sha.Dispose()
        $expected = ([string]$f.sha256).ToUpperInvariant()
        if (-not $expected -or $hash -ne $expected) { throw (T 'El archivo {0} no coincide con la firma.' $name) }
        [void]$prepared.Add([pscustomobject]@{ Name = $name; Bytes = $bytes })
        if ($name -eq 'LarpCity Launcher.ps1') { $hasLauncher = $true }
    }
    if ($prepared.Count -eq 0 -or -not $hasLauncher) { throw (T 'La actualizacion no incluye el launcher.') }

    $notes = [string]$manifest.notes
    if (-not (Show-UpdateAvailable -Version $newVersion.ToString() -Notes $notes)) {
        Set-UpdateAvailableStatus -Version $newVersion.ToString()
        return
    }

    $temp = Join-Path ([System.IO.Path]::GetTempPath()) ('larpcity-update-' + [Guid]::NewGuid().ToString('N'))
    $backup = Join-Path $ScriptDir ('backups\launcher-update-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
    try {
        New-Item -ItemType Directory -Path $temp -Force | Out-Null
        foreach ($item in $prepared) {
            [System.IO.File]::WriteAllBytes((Join-Path $temp $item.Name), $item.Bytes)
        }

        # El launcher nuevo tiene que parsear antes de tocar el que esta en uso.
        $tokens = $null
        $parseErrors = $null
        $newLauncher = Join-Path $temp 'LarpCity Launcher.ps1'
        [void][System.Management.Automation.Language.Parser]::ParseFile($newLauncher, [ref]$tokens, [ref]$parseErrors)
        if ($parseErrors.Count -gt 0) { throw (T 'El launcher nuevo tiene errores de sintaxis; no se instalo.') }

        # La version del archivo tiene que coincidir con la del manifiesto; si no,
        # el launcher se actualizaria en bucle en cada arranque.
        $newText = [System.IO.File]::ReadAllText($newLauncher, [System.Text.Encoding]::UTF8)
        $versionMatch = [regex]::Match($newText, '(?m)^\s*\$script:LauncherVersion\s*=\s*''([0-9][0-9.]*)''')
        if (-not $versionMatch.Success) { throw (T 'El launcher nuevo no declara su version.') }
        try { $fileVersion = [version]$versionMatch.Groups[1].Value } catch { throw (T 'La version del launcher nuevo no es valida.') }
        if ($fileVersion -ne $newVersion) { throw ((T 'El launcher nuevo es v{0}, pero la actualizacion dice v{1}.' ([string]$fileVersion) ([string]$newVersion))) }

        New-Item -ItemType Directory -Path $backup -Force | Out-Null
        foreach ($item in $prepared) {
            $dest = Join-Path $ScriptDir $item.Name
            if (Test-Path -LiteralPath $dest) { Copy-Item -LiteralPath $dest -Destination (Join-Path $backup $item.Name) -Force }
        }
        foreach ($item in $prepared) {
            Copy-Item -LiteralPath (Join-Path $temp $item.Name) -Destination (Join-Path $ScriptDir $item.Name) -Force
        }
    } catch {
        foreach ($item in $prepared) {
            $bak = Join-Path $backup $item.Name
            if (Test-Path -LiteralPath $bak) {
                try { Copy-Item -LiteralPath $bak -Destination (Join-Path $ScriptDir $item.Name) -Force } catch {}
            }
        }
        throw
    } finally {
        Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue
    }

    $script:UpdateReadyVersion = $newVersion.ToString()
    $script:UpdateAvailableVersion = $null
    if ($script:lblVersion) {
        $script:lblVersion.Text = (T 'v{0} lista · clic para reiniciar' $newVersion)
        $script:lblVersion.ForeColor = [System.Drawing.ColorTranslator]::FromHtml('#3DDC97')
    }
    if (Show-UpdateInstalled -Version $newVersion.ToString() -Backup $backup) {
        Restart-Launcher
        return
    }
}

function Start-LauncherUpdateCheck {
    param([bool]$Manual = $false)

    if ($script:updateChecking) { return }
    $rawUrl = Get-LauncherUpdateUrl
    if (-not $rawUrl) {
        if ($Manual) {
            [System.Windows.Forms.MessageBox]::Show($form, (T "No hay un enlace de actualizaciones configurado.`n`nCrea update-source.txt junto al launcher con el enlace, o define LARPCITY_UPDATE_URL."), 'LarpCity') | Out-Null
        }
        return
    }
    $url = ConvertTo-DirectUpdateUrl $rawUrl
    try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

    $script:updateChecking = $true
    $script:updateManual = $Manual
    if ($Manual) { Set-UpdateStatus (T 'Buscando actualizacion...') }

    try {
        $handler = New-Object System.Net.Http.HttpClientHandler
        try { $handler.AutomaticDecompression = [System.Net.DecompressionMethods]::GZip -bor [System.Net.DecompressionMethods]::Deflate } catch {}
        $client = New-Object System.Net.Http.HttpClient($handler)
        $client.Timeout = [TimeSpan]::FromSeconds(12)
        try { $client.DefaultRequestHeaders.UserAgent.ParseAdd(('LarpCityLauncher/' + [string]$script:LauncherVersion)) } catch {}
        try {
            $client.DefaultRequestHeaders.CacheControl = New-Object System.Net.Http.Headers.CacheControlHeaderValue
            $client.DefaultRequestHeaders.CacheControl.NoCache = $true
        } catch {}
        $script:updateClient = $client
        $script:updateTask = $client.GetStringAsync($url)
    } catch {
        $script:updateChecking = $false
        if ($Manual) {
            [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo iniciar la busqueda de actualizacion.`n`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
            Set-UpdateStatus $null
        }
        return
    }

    $script:updateTimer = New-Object System.Windows.Forms.Timer
    $script:updateTimer.Interval = 250
    $script:updateTimer.Add_Tick({
        if ($form.IsDisposed) {
            try { $script:updateTimer.Stop(); $script:updateTimer.Dispose() } catch {}
            $script:updateTimer = $null
            return
        }
        if (-not $script:updateTask -or -not $script:updateTask.IsCompleted) { return }
        try { $script:updateTimer.Stop(); $script:updateTimer.Dispose() } catch {}
        $script:updateTimer = $null
        $manual = $script:updateManual
        $client = $script:updateClient
        $task = $script:updateTask
        $script:updateClient = $null
        $script:updateTask = $null
        $script:updateChecking = $false
        try {
            $json = $task.GetAwaiter().GetResult()
            Complete-LauncherUpdate -Json $json -Manual $manual
        } catch {
            $msg = $_.Exception.Message
            if ($task -and $task.Exception -and $task.Exception.InnerException) { $msg = $task.Exception.InnerException.Message }
            if ($manual) {
                [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo comprobar la actualizacion.`n`n{0}' $msg), 'LarpCity') | Out-Null
                Set-UpdateStatus $null
            }
        } finally {
            try { $client.Dispose() } catch {}
        }
    })
    $script:updateTimer.Start()
}

function Restart-Launcher {
    param([switch]$SkipIntro)
    try {
        $ps = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
        if (-not (Test-Path -LiteralPath $ps)) { $ps = 'powershell.exe' }
        $scriptPath = Join-Path $ScriptDir 'LarpCity Launcher.ps1'
        $argList = @('-NoProfile', '-STA', '-ExecutionPolicy', 'Bypass', '-File', "`"$scriptPath`"")
        if ($SkipIntro) { $argList += '-SinIntro' }
        Start-Process -FilePath $ps -ArgumentList $argList -WorkingDirectory $ScriptDir | Out-Null
        $form.Close()
    } catch {
        [System.Windows.Forms.MessageBox]::Show($form, (T "No se pudo reiniciar el launcher.`n`n{0}" $_.Exception.Message), 'LarpCity') | Out-Null
    }
}

# ---------------------------------------------------------------- events

$script:playBtn.Add_Click({
    if (-not (Require-LarpCity)) { return }
    $g = Get-GameProcess
    if ($g) { Show-GameWindow -Game $g; return }
    if ($script:launching) { return }
    try {
        $script:launching = $true
        $script:lastExit = $null
        $script:launcherProc = Start-Process -FilePath 'powershell.exe' `
            -ArgumentList "-NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$LaunchPs1`" -SeriesS" `
            -WorkingDirectory $LarpDir -WindowStyle Hidden -PassThru
    } catch {
        $script:launching = $false
        [System.Windows.Forms.MessageBox]::Show((T 'No se pudo iniciar el juego:`n{0}' $_.Exception.Message), 'LarpCity') | Out-Null
    }
    Update-All
})

$script:playBtnPage.Add_Click({ $script:playBtn.PerformClick() })
$btnReview.Add_Click({ $script:nvHeapCache = $null; Update-All })
$btnReviewSystem.Add_Click({ $script:nvHeapCache = $null; Update-All })
$btnBrowseSettings.Add_Click({ Select-GameFolder })
$btnBrowseSettingsLarp.Add_Click({ Select-LarpCityFolder })
$script:btnGraphics.Add_Click({ Show-GraphicsSafe })
$script:lblNvPill.Add_Click({ Invoke-NvNoticeAction })
$script:btnBrowse.Add_Click({ Select-GameFolder })
$btnSaves.Add_Click({ Open-Folder -Path $SavesDir })
$btnImportSaves.Add_Click({ Invoke-ImportSaves })
$btnBackups.Add_Click({ Open-Folder -Path $Backups })
$btnHistory.Add_Click({ Show-HistorySafe })
$btnLogs.Add_Click({ Open-Folder -Path (Join-Path $LarpDir 'logs') })
$btnLeeme.Add_Click({ Start-Process -FilePath 'notepad.exe' -ArgumentList "`"$Leeme`"" })
$script:btnMods.Add_Click({ Open-Folder -Path $ModsDir })
$btnModsPage.Add_Click({ Open-Folder -Path $ModsDir })
$script:btnSideUpdate.Add_Click({ Start-LauncherUpdateCheck -Manual $true })
$btnUpdateSystem.Add_Click({ Start-LauncherUpdateCheck -Manual $true })
$btnNewsSystem.Add_Click({
    try { Show-LauncherWhatsNew -Version $script:LauncherVersion -Manual } catch {
        try { [System.IO.File]::WriteAllText((Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-novedades-error.txt'), ($_ | Out-String), (New-Object System.Text.UTF8Encoding($false))) } catch {}
    }
})
$script:btnLangEs.Add_Click({ try { Select-UiLanguage -Lang 'es' } catch {} })
$script:btnLangEn.Add_Click({ try { Select-UiLanguage -Lang 'en' } catch {} })
$btnHistorySystem.Add_Click({ Show-HistorySafe })
$btnDiag.Add_Click({
    try {
        New-Item -ItemType Directory -Force -Path $Diagnostics | Out-Null
        Open-Folder -Path $Diagnostics
    } catch {}
})
$script:lblVersion.Add_Click({
    if ($script:UpdateReadyVersion) { Restart-Launcher; return }
    Start-LauncherUpdateCheck -Manual $true
})
$btnBackupAll.Add_Click({ Invoke-Backup })
$btnSettings.Add_Click({ Open-SettingsFile })
$script:btnVodkaPlay.Add_Click({
    try { Start-VodkaGame } catch {
        try { [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo iniciar GTA 6 con VODKA:`n{0}' $_.Exception.Message), 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null } catch {}
    }
})
$script:btnVodkaCheck.Add_Click({ try { Start-VodkaCheck } catch {} })
$script:btnVodkaUpdate.Add_Click({ try { Start-VodkaUpdateAction } catch {} })
$script:btnVodkaFolder.Add_Click({ try { Select-VodkaFolder } catch {} })
$script:btnVodkaMods.Add_Click({ try { Copy-LarpModsToVodka } catch {
    try { [System.Windows.Forms.MessageBox]::Show($form, (T 'No se pudo copiar los mods a VODKA:`n{0}' $_.Exception.Message), 'LarpCity - VODKA', [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning) | Out-Null } catch {}
} })
$script:btnVodkaOpenRoot.Add_Click({
    try {
        $s = Get-VodkaState
        if ($s.Root) { Open-Folder -Path $s.Root }
        else { [System.Windows.Forms.MessageBox]::Show($form, (T 'No hay carpeta VODKA configurada.'), 'LarpCity - VODKA') | Out-Null }
    } catch {}
})
$script:btnVodkaOpenLauncher.Add_Click({ try { Start-VodkaLauncher } catch {} })
$script:btnVodkaOpenConfig.Add_Click({ try { Open-VodkaConfigFile } catch {} })

$script:darkTimer = New-Object System.Windows.Forms.Timer
$script:darkTimer.Interval = 500
$script:darkTimer.Add_Tick({
    $script:darkTimer.Stop()
    Set-DarkTitleBar
})

$script:timer = New-Object System.Windows.Forms.Timer
$script:timer.Interval = 3000
$script:timer.Add_Tick({
    if ($script:launcherProc) {
        try {
            if ($script:launcherProc.HasExited) {
                $script:lastExit = $script:launcherProc.ExitCode
                $script:launcherProc = $null
                $script:launching = $false
            }
        } catch {
            $script:launcherProc = $null
            $script:launching = $false
        }
    }
    Update-All
})

$script:sessionTimer = New-Object System.Windows.Forms.Timer
$script:sessionTimer.Interval = 1000
$script:sessionTimer.Add_Tick({
    try { Update-PlayClock } catch {}
})

$form.Add_Shown({
    # Primero dejamos que el formulario pinte su tema oscuro; luego actualizamos
    # datos. Si Update-All se ejecuta aqui mismo, Windows puede mostrar los
    # paneles en blanco durante la deteccion de hardware.
    $form.BeginInvoke([System.Windows.Forms.MethodInvoker]{
        try { $form.Refresh() } catch {}
        try { Update-All } catch {}
        try { Invoke-LauncherNewsCheck } catch {
            try { [System.IO.File]::WriteAllText((Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-novedades-error.txt'), ($_ | Out-String), (New-Object System.Text.UTF8Encoding($false))) } catch {}
        }
        try { $script:timer.Start() } catch {}
        try { $script:sessionTimer.Start() } catch {}
        try { $script:darkTimer.Start() } catch {}
        try { Start-LauncherUpdateCheck -Manual $false } catch {}
    }) | Out-Null
})
$form.Add_Activated({ Set-DarkTitleBar })
$form.Add_FormClosing({
    if ($script:pageMotionTimer) {
        $script:pageMotionTimer.Stop()
        $script:pageMotionTimer.Dispose()
        $script:pageMotionTimer = $null
    }
    try {
        if ($script:VodkaAutoRecoveryTimer) { $script:VodkaAutoRecoveryTimer.Stop(); $script:VodkaAutoRecoveryTimer.Dispose() }
    } catch {}
    $script:VodkaAutoRecoveryTimer = $null
    if ($script:pageMotionClock) { $script:pageMotionClock.Stop() }
    try { $script:timer.Stop() } catch {}
    try { $script:sessionTimer.Stop(); $script:sessionTimer.Dispose() } catch {}
    $script:sessionTimer = $null
    try {
        if ($script:updateTimer) { $script:updateTimer.Stop(); $script:updateTimer.Dispose() }
    } catch {}
    $script:updateTimer = $null
    try {
        if ($script:updateClient) { $script:updateClient.Dispose() }
    } catch {}
    $script:updateClient = $null
    $script:updateTask = $null
    try { Stop-VodkaJob } catch {}
})

# Intro de arranque. Se salta con -SinIntro, -Graficos, -Historial o SHIFT.
$showIntro = -not ($SinIntro -or $Historial -or $Graficos)
if ($showIntro) {
    try {
        if (([int][System.Windows.Forms.Control]::ModifierKeys -band [int][System.Windows.Forms.Keys]::Shift) -ne 0) { $showIntro = $false }
    } catch {}
}
if ($showIntro) {
    try { Show-LauncherIntro } catch {
        try { [System.IO.File]::WriteAllText((Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-intro-error.txt'), ($_ | Out-String)) } catch {}
    }
}

# Se muestra explicitamente: si el acceso directo arranca PowerShell minimizado,
# la primera llamada a ShowWindow puede heredar ese estado; la forzamos despues.
$null = $form.Handle
Set-DarkTitleBar
$form.Show()
try {
    [void][LarpWin]::ShowWindow($form.Handle, 5)
    [void][LarpWin]::SetForegroundWindow($form.Handle)
} catch {}
Set-DarkTitleBar

if ($Historial) {
    try {
        Show-History
    } catch {
        try {
            $errFile = Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-historial-error.txt'
            [System.IO.File]::WriteAllText($errFile, ($_ | Out-String), (New-Object System.Text.UTF8Encoding($false)))
        } catch {}
    }
}

if ($Graficos) {
    try {
        Show-Graphics
    } catch {
        try {
            $errFile = Join-Path ([System.IO.Path]::GetTempPath()) 'larpcity-graficos-error.txt'
            [System.IO.File]::WriteAllText($errFile, ($_ | Out-String), (New-Object System.Text.UTF8Encoding($false)))
        } catch {}
    }
}

[void][System.Windows.Forms.Application]::Run($form)
