# RPE Video Studio

Base de instalación de RPE Producciones para experimentar con NVIDIA Nano Code2Video y Blender.

> **Estado:** scaffold inicial. Este repositorio prepara la instalación local en Windows; no contiene el harness completo ni proporciona una GPU o servidor en la nube.

## Requisitos

- Windows 10/11 de 64 bits.
- Python 3.12 (o 3.11+), Git y conexión a Internet durante la instalación.
- Espacio libre para descargar el proyecto oficial y sus dependencias.

## Instalación en Windows

1. Instala Python 3.12 desde https://www.python.org/downloads/ y activa **Add Python to PATH**.
2. Instala Git desde https://git-scm.com/download/win.
3. Descarga este repositorio y abre la carpeta.
4. Haz doble clic en `install_windows.bat`.
5. Cierra y vuelve a abrir la terminal si Windows indica que debes actualizar PATH.
6. Comprueba la instalación con `nanolize --help`.

El instalador coloca la CLI oficial de NVIDIA/NVLabs mediante uv. El código oficial queda en https://github.com/NVlabs/nanolize.

## Skill de Nano Code2Video

La skill oficial se encuentra dentro del checkout de NVLabs en `nano-code2video/skill/`. Para usarla con un agente compatible, copia **todo el contenido** de esa carpeta (incluyendo `references/` y `assets/`) a la carpeta de skills que utilice ese agente.

## Qué funciona y qué no

- La CLI y el servidor MCP local de nanolize se pueden instalar en un equipo compatible con Python y Git.
- Puedes usar la skill como guía para generar código de escenas y animaciones.
- El harness completo de Code2Video no es un renderizador cloud gratuito. La configuración oficial de producción requiere Linux, Slurm, almacenamiento compartido, Blender 4.5 LTS, FFmpeg, bubblewrap y nodos GPU NVIDIA CUDA.
- Incluso la prueba CPU del harness necesita una asignación Slurm y recursos importantes.
- Este repositorio **no** crea un endpoint MCP público para ChatGPT ni reserva GPU gratuita.

## Comandos útiles

```powershell
nanolize --help
nanolize doctor .
nanolize serve
```

`nanolize serve` inicia un servidor MCP local para clientes MCP compatibles. No lo expongas a Internet sin autenticación y una configuración segura.

## Costos

El objetivo de este proyecto es mantener el gasto en **$0 MXN**. No se deben activar servicios de pago, introducir tarjetas ni iniciar trabajos cloud facturables. GitHub Actions público puede servir para automatizaciones ligeras, pero sus runners son temporales y no sustituyen una máquina GPU persistente.

## Referencias oficiales

- https://github.com/NVlabs/nanolize
- https://github.com/NVlabs/nanolize/blob/main/nano-code2video/harness/docs/QUICKSTART.md
- https://github.com/NVlabs/nanolize/blob/main/nano-code2video/harness/docs/LIMITATIONS.md
