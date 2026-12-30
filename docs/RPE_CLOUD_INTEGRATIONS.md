# RPE CLOUD — Integración de herramientas (fase 2)

Este documento registra el alcance real de las cuatro herramientas revisadas y evita confundir una comprobación de código con una instalación o servicio activo.

## Matriz de integración

| Proyecto | Función | Ejecución viable en runner temporal | Límite |
|---|---|---:|---|
| Agent-Reach | Lectura/búsqueda de fuentes web y comunidades | Inspección y validación del repositorio | La versión local requiere un agente con shell y algunas fuentes requieren login/credenciales. La nube oficial es de pago por uso; no se activa. |
| Ponytail | Reglas y flujos para agentes de programación | Inspección y validación de archivos | Es una extensión para agentes compatibles; GitHub Actions no es una sesión persistente de Codex/Claude/Copilot. |
| Lemo-Opuscar | Películas generadas programáticamente mediante código | Inspección y validación de dependencias | Requiere agente de programación, Node 20+, Python 3.11+ y FFmpeg 7+. No es un generador de video diffusion ni un render cloud persistente; el trabajo consume tiempo/tokens del agente. |
| FreeLLMAPI | Router local de APIs/modelos | Inspección y validación del código | Requiere host persistente para servir una API. Los proveedores pueden requerir claves y sus cuotas gratuitas cambian. No se publicará una instancia abierta ni se guardarán claves en el repo. |

## Reglas de seguridad

- No guardar tokens, claves, cookies, sesiones ni contraseñas en GitHub.
- No desplegar servicios públicos sin autenticación, límites y revisión de red.
- No ejecutar scripts de instalación de terceros automáticamente en un runner con permisos de escritura.
- No habilitar servicios cloud de pago ni usar pruebas que requieran tarjeta.
- Los workflows de inspección usan permisos mínimos y runners temporales.
- Una validación de repositorio no significa que el producto esté instalado o funcionando.

## Siguiente paso

Revisar manualmente los resultados de CI y, después, crear adaptadores específicos para el entorno donde realmente se ejecutará RPE (Windows local o un host persistente autorizado). No se puede convertir un runner temporal de GitHub Actions en un servidor 24/7.
