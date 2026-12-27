# VODKA/LARP Launcher

Launcher personalizado para LarpCity v1.3.x y GTA 6 con VODKA.

## Descarga y uso

- **Descarga alternativa sin instalador:** [`VODKA-LARP-Launcher-codigo.zip`](https://github.com/emilianochiny/larpcity-launcher/raw/refs/heads/main/VODKA-LARP-Launcher-codigo.zip).
  Incluye el launcher, los scripts de inicio, la guía y `LICENSE`; no contiene
  un `.exe`. Descomprimí el ZIP y ejecutá `LarpCity Launcher.cmd` o `.vbs`.
  No requiere LarpCity para abrir la página **GTA 6 · VODKA**.
- **Descarga directa:** [`Instalar LarpCity Launcher.exe`](https://github.com/emilianochiny/larpcity-launcher/raw/refs/heads/main/Instalar%20LarpCity%20Launcher.exe).
  Es un instalador nativo de Windows para el usuario actual (no pide
  permisos de administrador). **Defender ha detectado esta versión como
  `Trojan:Win32/Wacatac.H!ml` al descargarla**; no la ejecutes ni desactives
  la protección para permitirla. Está pendiente de revisión.
- Al ejecutarlo instala el launcher en `%LOCALAPPDATA%\LarpCityLauncher\app`,
  crea accesos directos en el Escritorio y en el menú Inicio, y lo abre al
  terminar.
- Si LarpCity está instalado, lo detecta junto al launcher o desde
  `game-root.txt`. Si no está instalado, el launcher abre igual y permite
  usar la página **GTA 6 · VODKA**; no pide copiar ni elegir una carpeta
  `Larp`.
- **No instala GTA 6 solo:** entrá a **GTA 6 · VODKA** y tocá
  **Instalar VODKA**; si ya lo tenés, usá **Actualizar / reparar VODKA**.
  Actualizar o reparar conserva mods y saves, y hace backup antes de copiar.
- El instalador no incluye el juego, saves, mods, caché, logs ni DLLs de
  terceros, y no toca los archivos del juego. El desinstalador (menú Inicio)
  quita solo los archivos del launcher y conserva `game-root.txt` y los
  backups.
- También se mantienen `LarpCity Launcher.cmd` y `LarpCity Launcher.vbs` para
  el paquete completo sin instalador (`LarpCity Launcher.ps1`, `.cmd`, `.vbs`,
  `update-source.txt` y esta guía).
- Una licencia de código abierto y el SHA-256 no equivalen a una firma digital
  de confianza ni descartan una detección antivirus. La licencia MIT de `LICENSE`
  cubre únicamente el código y la documentación originales, **no** el video,
  su audio, marcas, juegos ni componentes de terceros.
- Para compilar el instalador de nuevo desde el código público (requiere
  NSIS 3.x):
  `powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build-launcher-installer.ps1`

## Publicación

- Versión publicada: **v1.12.0**.
- `update.json` es el manifiesto que usa el autoactualizador.
- `LarpCity Launcher.ps1`, `.cmd` y `.vbs` son los archivos del launcher;
  `Instalar LarpCity Launcher.exe` es el instalador que los copia.
- El modo VODKA consulta el release público de `emilianochiny/lumen-runtime-local`.
- Las descargas de VODKA requieren `vodka-win64.zip` y `SHA256SUMS.txt`, con verificación SHA-256 y backup antes de reemplazar archivos.
- LarpCity no es necesario para abrir el launcher ni para instalar/actualizar
  VODKA. Para jugar GTA 6, VODKA necesita que configures la carpeta que
  contiene `game_scarlett_master.exe`; para jugar LarpCity sí necesitás
  instalar LarpCity aparte.
- En **Partidas → Traer partidas** podés seleccionar una instalación anterior
  o una carpeta `saves`; el launcher respalda primero los saves actuales y
  copia los nuevos sin borrar el origen.
- El launcher usa FSR en Radeon y DLSS en NVIDIA únicamente si las DLLs
  compatibles están presentes en la instalación de LarpCity. El repositorio
  no redistribuye DLLs de terceros.
- En **Sistema** muestra el estado real de FSR, FSR Frame Generation, DLSS y
  DLSS Frame Generation para esa instalación.
- Al abrir, la intro reproduce el video autorizado de 20 segundos con su
  música, barra de progreso, porcentaje y tips rotativos. Si no hay video
  local, descarga una vez el MP4 público y verifica su SHA-256 antes de
  usarlo; si falla, usa la intro animada.
- La intro acepta un video local opcional mediante `intro-video.txt` o
  `LARPCITY_INTRO_VIDEO` (junto al launcher o en la carpeta del juego).
  El video debe ser propio o tener permiso de uso.
- La intro animada acepta una canción local opcional mediante
  `intro-audio.txt` o `LARPCITY_INTRO_AUDIO` y dura 20 segundos cuando
  encuentra ese archivo. El repositorio no incluye música protegida por
  copyright.
- El MP4 de intro publicado contiene la música autorizada; no se distribuye
  el MP3 separado.
- Si VODKA se cierra con una firma conocida, el launcher analiza los logs,
  guarda un informe y reintenta una sola vez en modo seguro. Si falla otra
  vez, se detiene sin bucles y sin tocar saves.

Este repositorio no contiene LarpCity, GTA 6, saves, caché, mods, configuraciones personales ni DLLs de terceros.

## Verificación

Antes de publicar una actualización, podés comprobar el launcher, el
instalador, el manifiesto firmado y todos los hashes con:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-publication.ps1
```

GitHub Actions ejecuta esta misma comprobación en cada cambio de `main`.
