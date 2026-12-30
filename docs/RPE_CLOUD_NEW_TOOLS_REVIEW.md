# RPE CLOUD — Catálogo de nuevas herramientas

Revisión de los seis repositorios propuestos. Estado: análisis de README/SKILL y definición de una integración segura. **Ninguna herramienta de esta lista se considera instalada o ejecutándose todavía.**

| # | Herramienta | Función documentada | Decisión RPE | Dependencias / límites |
|---:|---|---|---|---|
| 1 | [watermarks-remover](https://github.com/guillaumemeyer/watermarks-remover) | Servicio y skill que elimina marcas Unicode, marcas estadísticas de texto y datos de procedencia C2PA/EXIF/XMP; cubre documentos, imágenes y multimedia. | **No integrar la eliminación de marcas de procedencia de IA ni funciones anti-detección.** Se puede estudiar únicamente un módulo separado de inspección de metadatos y privacidad, que preserve Content Credentials y etiquetas de origen. | Servicio HTTP propio; puede requerir herramientas opcionales. No desplegar públicamente ni instalar el eliminador. |
| 2 | [competitive-ads-extractor](https://github.com/ComposioHQ/awesome-claude-skills/tree/master/competitive-ads-extractor) | Skill que propone extraer anuncios públicos de bibliotecas de anuncios y analizar mensajes, formatos y patrones. | **Integración condicionada** como investigación de anuncios públicos: análisis agregado, citas/enlaces y creación original. No copiar creatividades ni automatizar evasión de controles. | El SKILL describe scraping/capturas, pero no aporta por sí solo garantía de acceso, rendimiento ni compatibilidad de plataformas. |
| 3 | [hand-raisers](https://github.com/ToolMonsters/hand-raisers) | Busca publicaciones recientes de personas que preguntan por productos y prepara respuestas útiles sin publicarlas. | **No usar su integración original de pago.** Diseñar alternativa con fuentes públicas accesibles y enlaces, sin recopilar ni guardar datos de contacto. | Requiere Bright Data MCP discover y web_data_reddit_posts; el README indica que el endpoint necesario es Pro. No cumple el presupuesto de $0. |
| 4 | [identity-eraser](https://github.com/AKCodez/identity-eraser) | Automatiza búsqueda y solicitudes de exclusión en sitios de datos personales, usando navegador autenticado del titular. | **Apto solo como flujo de privacidad propio**, guiado por el usuario. No almacenar nombres legales, domicilios, fechas de nacimiento, familiares, teléfonos, correos, cookies o resultados personales en GitHub. No ejecutar trámites por cuenta del usuario desde CI. | Requiere Claude Code + Claude-in-Chrome, navegador y presencia humana para verificaciones. Orientado a brokers de EE. UU.; no asumir cobertura mexicana. |
| 5 | [geo-sleuth](https://github.com/Oldcircle/geo-sleuth) | Intenta localizar el punto y orientación de toma de una foto mediante terreno, mapas, elevación y geometría visual. | **No integrar geolocalización precisa de terceros.** Posible variante limitada a inspección EXIF y análisis de fotos propias o de lugares públicos con permiso, sin publicar coordenadas sensibles. | Python 3.10+ y acceso a fuentes geográficas; los ejemplos muestran precisión de pocos metros, lo que eleva el riesgo de privacidad. |
| 6 | [replica-skill](https://github.com/Jakeschincariol/replica-skill) | Conjunto de skills para analizar flujos de una app y construir una alternativa original, con pruebas y marca propia. | **Apto con enfoque clean-room**: reproducir funcionalidad general, no código, marcas, textos, contenido, APIs privadas, ni activos propietarios. | Requiere un agente de programación y ejecución local; no es un despliegue automático. Las funciones de backend/deploy pueden necesitar proveedores externos. |

## Orden de trabajo recomendado

1. **Replica Skill** — útil para diseñar módulos originales de RPE Video Studio.
2. **Competitive Ads Extractor** — añadir análisis de anuncios públicos y reportes de estrategia.
3. **Identity Eraser** — documentar un flujo de autoservicio de privacidad, sin datos personales persistentes.
4. **Watermark Inspector** — desarrollar únicamente inspección de metadatos y preservación de procedencia, no eliminación anti-detección.
5. **Hand-Raisers** — mantener en espera hasta tener una alternativa que no dependa de servicios Pro/pago.
6. **Geo-Sleuth** — mantener fuera del núcleo; solo evaluación de fotos propias o con consentimiento.

## Reglas de integración

- No instalar ni ejecutar automáticamente scripts de terceros antes de inspeccionar código, licencias, dependencias y permisos.
- No subir contenido privado, fotos originales, metadatos sensibles, cookies, credenciales ni datos de prospectos a Actions o al repositorio.
- Usar únicamente anuncios/publicaciones públicamente accesibles y respetar las condiciones de cada plataforma.
- No enviar mensajes, publicar respuestas, presentar formularios de terceros ni crear cuentas sin una autorización específica para esa acción.
- No eliminar ni falsificar etiquetas de autenticidad, procedencia o atribución de contenido.
- Cualquier geolocalización de imágenes debe limitarse a material propio o con consentimiento explícito; no localizar domicilios/personas privadas.
- Confirmar licencia y versión upstream antes de copiar o redistribuir código. Preferir documentación de integración y adaptadores originales.

## Fuente de revisión

Se revisaron los README y/o SKILL.md disponibles en los seis repositorios enlazados en esta tabla. La descripción de capacidades es la declarada por los propios proyectos, no una verificación independiente de que sus herramientas funcionen actualmente.
