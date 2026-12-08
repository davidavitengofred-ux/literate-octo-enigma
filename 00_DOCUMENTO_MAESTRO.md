# 00_DOCUMENTO_MAESTRO

## Identidad

Nombre: Sistema de trabajo con IA  
Propietario: davidavitengofred-ux  
Carpeta: `C:\Users\David\.opencode\opencodeworkplace`  
Repositorio: `https://github.com/davidavitengofred-ux/literate-octo-enigma.git` (rama `main`)

## Objetivo principal

Construir un sistema personal de colaboración con IA que sea híbrido, progresivo y multiplataforma, con una arquitectura de 4 capas: Cerebro Coordinador, Equipo de especialistas, Memoria central y Control humano.

## Alcance

- Protocolo maestro de trabajo con IA (`PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`).
- Documentación maestra en archivos Markdown.
- Integración de Ponytail (lazy senior dev, nivel `full`).
- Herramientas de apoyo: NotebookLM (documental), opencode browse (navegador).
- Sistema de 5 versiones de construcción progresiva.

## Fuera de alcance (por ahora)

- Desarrollo de software de producción específico.
- Integración de FreeLLMAPI u otros proxies de LLM.
- Despliegue en servidores externos.
- Configuración DNS de `ebrozar.es` (pendiente de definir el proyecto de web).

## Resultado final verificable

- Protocolo maestro completo con 14 apartados.
- Archivos `00_` a `05_` creados y sincronizados.
- Arquitectura de 4 capas documentada.
- Sistema de 5 versiones definido.
- Verificaciones de sesión funcionando.

## Criterios de éxito

- Cualquier IA que abra la carpeta puede retomar el trabajo sin explicación previa.
- El protocolo se sigue en cada tarea: Consultar → Proponer → Autorizar → Ejecutar → Verificar → Documentar → Entregar.
- Las decisiones y cambios quedan registrados.

## Arquitectura del sistema (4 capas)

1. **Cerebro Coordinador** — Función (no IA concreta): interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones.
2. **Equipo de especialistas** — Investigador, Desarrollador, Auditor, Documentalista.
3. **Memoria central** — Archivos `.md` del repositorio.
4. **Control humano** — El usuario aprueba objetivos, decisiones, cambios y resultados finales.

## Memoria — Tres tipos

| Tipo | Contenido | Duración |
|------|-----------|----------|
| **Permanente** | Normas, preferencias y metodología. | Todos los proyectos. |
| **Proyecto** | Objetivos, decisiones, estado y documentación. | Mientras exista el proyecto. |
| **Sesión** | Qué estamos haciendo ahora y qué queda pendiente. | Hasta la siguiente sesión. |

## Niveles de autonomía

- **Verde:** Investigar, leer, organizar, preparar borradores, detectar inconsistencias, proponer soluciones, preparar informes y pruebas no destructivas.
- **Ámbar:** Modificar archivos maestros, cambiar decisiones aprobadas, alterar presupuesto, cambiar diseño/arquitectura, instalar herramientas, cambiar de fase.
- **Rojo:** Contratar servicios/compras, enviar comunicaciones externas, publicar proyectos, eliminar documentación/respaldos, compartir información privada, ejecutar acciones irreversibles.

## Herramientas de apoyo

| Herramienta | Función | Rol |
|-------------|---------|-----|
| **NotebookLM** | Consultar manuales, estudiar documentación, contrastar fuentes, preparar resúmenes técnicos. | Apoyo documental. |
| **opencode browse** | Navegar en Chrome, acceder a web, Google Maps, GitHub. | Navegador. |

**Regla:** si una herramienta deja de aportar valor, se elimina sin alterar la arquitectura.

## Construcción progresiva — 5 versiones

| Versión | Contenido | Objetivo |
|---------|-----------|----------|
| **V1** | Documentación maestra, normas, estado, fases, registros. | Dos IA continúan el mismo proyecto sin perder contexto. |
| **V2** | Instrucciones por plataforma, coordinador y especialistas, traspaso de tareas, auditoría independiente. | Varias IA colaboran sin contradecirse. |
| **V3** | Skills: investigación, verificación, desarrollo, diagnóstico, documentación automática. | Convertir tareas repetitivas en procedimientos. |
| **V4** | Automatización: traspasos, actualización documental, flujos, recordatorios. | Reducir tareas administrativas. |
| **V5** | Agentes especializados, herramientas conectadas, supervisión cruzada. | Entorno reutilizable para proyectos diferentes. |

**Criterio de avance:** pasar cuando la versión anterior haya superado sus pruebas, no por calendario.

**Criterio de V1:** iniciar un proyecto en ChatGPT, continuarlo en Claude y recuperar el estado correcto sin reconstruir manualmente.

## Qué NO vamos a hacer al principio

- No instalar decenas de plugins.
- No crear agentes sin función definida.
- No utilizar automatizaciones que no entendemos.
- No depender de una memoria interna de pago.
- No permitir que una IA modifique el rumbo de un proyecto unilateralmente.

**Regla de incorporación:** plugins y skills solo cuando exista necesidad concreta. Cada incorporación justifica qué problema resuelve, cuánto cuesta y qué alternativa gratuita existe.
