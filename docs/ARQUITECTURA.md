# Arquitectura y límites actuales

## Etapa 1 — Instalación local

- Instalar la CLI oficial `nanolize`.
- Descargar/consultar la skill oficial `nano-code2video/skill/`.
- Ejecutar el servidor MCP local con `nanolize serve` para un cliente MCP compatible.

## Etapa 2 — Producción local

La skill ayuda a un agente a escribir código para escenas, cámaras, animación y audio. El render local depende de que el equipo tenga Blender y FFmpeg instalados y de la capacidad de CPU/GPU disponible.

## Etapa 3 — Harness completo

El harness oficial coordina agentes y workers Blender mediante Slurm. Requiere entorno Linux, Slurm, almacenamiento compartido, bubblewrap, Blender 4.5 LTS, FFmpeg y nodos GPU NVIDIA compatibles con CUDA. La documentación oficial indica que incluso el smoke test CPU requiere una asignación Slurm.

## Etapa 4 — Integración con ChatGPT

Un proceso MCP local no equivale a un endpoint cloud accesible desde ChatGPT. Para una integración hospedada se necesita un servidor MCP remoto accesible por HTTPS y controles de autenticación. No se crea aquí un endpoint público ni se publica ningún secreto.

## Política de costos

No iniciar instancias, GPU, runners de pago ni servicios que soliciten tarjeta. Los runners gratuitos de GitHub Actions son efímeros y no sustituyen un servidor persistente.
