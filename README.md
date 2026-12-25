# VODKA/LARP Launcher

Launcher personalizado para LarpCity v1.3.x y GTA 6 con VODKA.

## Publicación

- Versión publicada: **v1.10.0**.
- `update.json` es el manifiesto que usa el autoactualizador.
- `LarpCity Launcher.ps1`, `.cmd` y `.vbs` son los archivos del launcher.
- El modo VODKA consulta el release público de `emilianochiny/lumen-runtime-local`.
- Las descargas de VODKA requieren `vodka-win64.zip` y `SHA256SUMS.txt`, con verificación SHA-256 y backup antes de reemplazar archivos.
- En **Partidas → Traer partidas** podés seleccionar una instalación anterior
  o una carpeta `saves`; el launcher respalda primero los saves actuales y
  copia los nuevos sin borrar el origen.
- El launcher usa FSR en Radeon y DLSS en NVIDIA únicamente si las DLLs
  compatibles están presentes en la instalación de LarpCity. El repositorio
  no redistribuye DLLs de terceros.
- En **Sistema** muestra el estado real de FSR, FSR Frame Generation, DLSS y
  DLSS Frame Generation para esa instalación.
- La intro acepta una canción local opcional mediante `intro-audio.txt` o
  `LARPCITY_INTRO_AUDIO` y dura 20 segundos cuando encuentra ese archivo.
  El repositorio no incluye música protegida por copyright.
- La intro también acepta un video local mediante `intro-video.txt` o
  `LARPCITY_INTRO_VIDEO`. Muestra barra de progreso, porcentaje y tips
  rotativos. Si no hay un video local, v1.9.9 descarga el MP4 público
  autorizado y verifica su SHA-256 antes de usarlo.
- El MP4 de intro publicado contiene la música autorizada; no se distribuye
  el MP3 separado.
- Si VODKA se cierra con una firma conocida, el launcher analiza los logs,
  guarda un informe y reintenta una sola vez en modo seguro. Si falla otra
  vez, se detiene sin bucles y sin tocar saves.

Este repositorio no contiene LarpCity, GTA 6, saves, caché, mods, configuraciones personales ni DLLs de terceros.

## Verificación

Antes de publicar una actualización, podés comprobar el launcher, el manifiesto
firmado y todos los hashes con:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-publication.ps1
```

GitHub Actions ejecuta esta misma comprobación en cada cambio de `main`.
