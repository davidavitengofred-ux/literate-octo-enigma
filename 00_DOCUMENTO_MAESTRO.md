# 00_DOCUMENTO_MAESTRO.md

## Identidad del proyecto

Nombre: Proyecto base de trabajo con OpenCode  
Propietario: davidavitengofred-ux  
Carpeta de trabajo: `C:\Users\David\.opencode\opencodeworkplace`  
Repositorio GitHub: `https://github.com/davidavitengofred-ux/literate-octo-enigma.git`

## Objetivo principal

Establecer un entorno de desarrollo estructurado con OpenCode donde:
- Exista una carpeta de trabajo por defecto clara y reproducible.
- Se utilice la metodología de trabajo por fases con puntos de control (stage gates).
- Toda la documentación viva en archivos Markdown del repositorio.
- Ponytail (modo lazy senior dev) esté integrado para minimizar código innecesario.
- Git y GitHub estén configurados y sincronizados.

## Alcance

- Configuración inicial de OpenCode y agentes.
- Estructura de documentos maestros (00 a 05).
- Integración de Ponytail.
- Verificación de Git, GitHub y extensión de Chrome.

## Fuera de alcance (por ahora)

- Desarrollo de software de producción específico.
- Integración de FreeLLMAPI u otros proxies de LLM (descartado).
- Despliegue en servidores externos.

## Resultado final verificable

- `agents.md` actualizado con la filosofía de 5 reglas y protocolo de trabajo.
- Archivos `00_DOCUMENTO_MAESTRO.md` a `05_REGISTRO_PRUEBAS.md` creados y commitados.
- Carpeta `FASES/` creada con al menos `FASE_00_DEFINICION.md`.
- Repositorio Git sincronizado con GitHub (`origin/master` al día).

## Criterios de éxito

- Al iniciar cualquier sesión, se pueden ejecutar las verificaciones de Git/GitHub/Chrome sin errores.
- Cualquier tarea nueva sigue el protocolo: Consultar → Proponer → Autorizar → Ejecutar → Verificar → Documentar → Entregar.
- Las decisiones y cambios quedan registrados en los archivos correspondientes.

## Arquitectura del sistema (4 capas)

El sistema se organiza en cuatro capas:

1. **Cerebro Coordinador** — Función (no IA concreta) que interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones. Puede ser ChatGPT, Claude, OpenCode u otra IA.
2. **Equipo de especialistas** — Investigador, Desarrollador, Auditor, Documentalista. Una misma IA puede desempeñar varios roles.
3. **Memoria central** — Archivos `.md` del repositorio: documentos maestros, registros de decisiones, incidencias y pruebas.
4. **Control humano** — Tú apruebas objetivos, decisiones importantes, cambios y resultados finales.

El protocolo completo está en: `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`
