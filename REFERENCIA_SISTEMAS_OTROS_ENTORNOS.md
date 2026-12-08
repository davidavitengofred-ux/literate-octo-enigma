# REFERENCIA — Sistemas de trabajo en otros entornos

**Fecha:** 09 dic 2026  
**Propietario:** davidavitengofred-ux  
**Versión:** 1.0  
**Nota:** Este archivo es de solo lectura. No se modifican los originales.

---

## Entorno 1: Pi (`C:\Users\David\.pi\piwork`)

### Estructura de memoria

| Archivo | Función |
|---------|---------|
| `memoria/INDICE_MEMORIA.txt` | Resumen consolidado: ideas, pendientes, estado, proyectos activos |
| `memoria/README_MEMORIA.txt` | Instrucciones del sistema de memoria persistente |
| `charlas/charla_YYYYMMDD.txt` | Una por cada sesión/conversación |
| `AGENTS.md` | Normas de trabajo (v1, con 8 secciones) |

### Sistema de memoria Pi
- Cada conversación se guarda como `.txt` en `charlas/`.
- Al iniciar sesión, Pi lee todos los `.txt` para recuperar contexto.
- `INDICE_MEMORIA.txt` se actualiza al cerrar sesión.
- Flujo: leer índice → leer brief → comprobar entorno → revisar skills → trabajar.

### Proyecto web de servicios (YA EXISTE)

**Brief:** `pagina web servicios/IDEAS_Y_BRIEF.md`

| Campo | Valor |
|-------|-------|
| **Negocio** | Reparación y mantenimiento de mini máquinas 2 tiempos |
| **Máquinas** | Motosierras, desbrozadores, motocultores, maquinaria de limpieza de campos, tala de árboles, recogida de leña |
| **Ubicación** | Morata de Jalón (20 min de Calatayud, 50 min de Zaragoza) |
| **Radio de acción** | ~100 km a la redonda |
| **Oportunidad** | Dueño de "Motos Juan" (Calatayud) se jubila en 1 mes; cartera de clientes huérfanos |
| **Funcionalidades** | Página sencilla, ubicación, foto del comercio, WhatsApp, calendario citas, lista servicios |
| **Estado** | Punto 1 completado: `index.html`, `styles.css`, `README.md` creados |

**Pendientes del proyecto Pi:**
1. Añadir foto real del comercio en `fotos/comercio-morata.jpg`
2. Reemplazar teléfonos y enlace WhatsApp con datos reales
3. Definir nombre comercial final
4. Configurar calendario de citas
5. Conectar dominio comprado

### Skills de Pi (16 instaladas)

| Skill | Plugin | Para qué sirve |
|-------|--------|----------------|
| `brand-landingpage` | brand-landingpage | Landing page desde cero con identidad de marca |
| `responsive-design` | ui-design | Móvil (clave en zona rural) |
| `visual-design-foundations` | ui-design | Colores, tipografía, espaciado |
| `design-system-patterns` | ui-design | Sistema de diseño escalable |
| `web-component-design` | ui-design | Componentes reutilizables (WhatsApp, formulario, calendario) |
| `interaction-design` | ui-design | Microinteracciones, feedback visual |
| `accessibility-compliance` | ui-design | WCAG 2.2, lectores de pantalla |
| `github-actions-templates` | cicd-automation | CI/CD para pruebas y despliegue |
| `deployment-pipeline-design` | cicd-automation | Pipeline de despliegue |
| `gitlab-ci-patterns` | cicd-automation | Alternativa GitLab CI |
| `secrets-management` | cicd-automation | Gestión segura de claves |
| `social-evidence-research` | content-marketing | Testimonios, pruebas sociales |
| `git-advanced-workflows` | developer-essentials | Git avanzado |
| `code-review-excellence` | developer-essentials | Revisión de código |
| `debugging-strategies` | developer-essentials | Depuración sistemática |
| `error-handling-patterns` | developer-essentials | Manejo de errores |

### Reglas de oro Pi
1. Antes de crear skill nueva, buscar en `C:/Users/David/agents/plugins/` si ya existe.
2. Guardar progreso en `IDEAS_Y_BRIEF.md` y en `charla_YYYYMMDD.txt`.
3. Al iniciar sesión: leer memoria → leer brief → comprobar entorno → revisar skills.

---

## Entorno 2: DSH (`C:\Users\David\.dsh\dshworkplace`)

### Estructura de trabajo

| Archivo | Función |
|---------|---------|
| `AGENTS.md` | Identidad, entorno, reglas git, método de trabajo (104 líneas) |
| `METODO/METODO_DE_TRABAJO.md` | Método maestro (v1.3, 15 secciones, 323 líneas) |
| `METODO/ARQUITECTURA.md` | Arquitectura 4 capas (v2.0, 10 secciones, 196 líneas) |
| `METODO/PROTOCOLO_DE_TAREA.md` | Protocolo 7 pasos + plantillas (152 líneas) |
| `METODO/README.md` | Índice del método + historial de versiones |
| `METODO/PLANTILLAS/` | Plantillas para proyectos nuevos |
| `METODO/NUEVO_PROYECTO.ps1` | Script para crear proyecto nuevo |
| `PROYECTOS/` | Carpeta de proyectos (vacía actualmente) |

### Plantillas de DSH (`METODO/PLANTILLAS/`)

| Plantilla | Tamaño |
|-----------|--------|
| `00_DOCUMENTO_MAESTRO.md` | 2.3 KB |
| `01_ESTADO_ACTUAL.md` | 1.5 KB |
| `02_PLAN_DE_FASES.md` | 2 KB |
| `03_REGISTRO_DECISIONES.md` | 1.2 KB |
| `04_REGISTRO_INCIDENCIAS.md` | 1.2 KB |
| `05_REGISTRO_PRUEBAS.md` | 1 KB |
| `AGENTS_PROYECTO.md` | 2.2 KB |
| `FASE_XX.md` | 1.3 KB |

### Método DSH (v1.3) — Resumen de las 15 secciones

1. **Qué es y qué no es** — Método, no proyecto; la IA es colaboradora, no directora.
2. **Cinco reglas fundamentales** — Objetivo único, fases con gate, documentación única, registros, control humano.
3. **Arquitectura y roles** — 4 capas, coordinador no aprueba, auditor con contexto fresco.
4. **Ciclo de vida y puertas** — 7 fases (G0-G6), 4 condiciones para aprobar gate, error no es fracaso.
5. **Estructura documental** — 00-05 + FASES/ + RESPALDOS/ + FUENTES_Y_DOCUMENTACION/.
6. **Cuatro estados** — [CONFIRMADO], [HIPÓTESIS], [PROPUESTA], [APROBADO]. Silencio no aprueba.
7. **Protocolo de tarea** — 7 pasos + regla de foco (1 principal + 2 secundarias) + informe de continuidad.
8. **Incidencias y cambios** — 4 niveles de severidad (crítica, mayor, menor, observación).
9. **Herramienta única** — DSH como única herramienta; si se añade otra, adaptador mínimo.
10. **Integración con DSH** — Tabla de necesidades vs herramientas DSH.
11. **Niveles de autonomía** — Verde/Ámbar/Rojo con ejemplos concretos.
12. **Cómo se empieza un proyecto** — Script → documento maestro → G0 → plan → fase 1.
13. **Entorno y restricciones** — Windows 11, 8 GB RAM, 0€ inicial, 10€/mes máximo.
14. **Lo que NO vamos a hacer** — 7 errores a evitar.
15. **Cambios en este método** — Se proponen como decisión, requieren aprobación.

### Arquitectura DSH (v2.0) — Resumen

**4 capas:**
- Capa 1: Cerebro coordinador (función, no producto)
- Capa 2: Especialistas (Investigador, Desarrollador, Auditor, Documentalista)
- Capa 3: Memoria central (3 tipos: permanente, proyecto, sesión)
- Capa 4: Control humano (aprobación explícita)

**7 principios:**
1. Cuatro capas, ni una más.
2. El cerebro es una función, no un producto.
3. La autoridad está en los documentos.
4. Proveedor independiente.
5. Gratis, sin programar, multiplataforma.
6. Progresivo.
7. Las herramientas son medios, no obligaciones.

**5 versiones:**
- V1: Sistema básico (documentación, normas, estado, fases, registros)
- V2: Colaboración entre IA (instrucciones por plataforma, coordinador, traspaso)
- V3: Skills y procedimientos (investigación, verificación, desarrollo, diagnóstico)
- V4: Automatización (traspasos, actualización documental, flujos, recordatorios)
- V5: Sistema avanzado (agentes especializados, herramientas conectadas)

### Protocolo de tarea DSH — 7 pasos

1. **Consultar** — Leer 00, 01, fase, decisiones, incidencias, plan.
2. **Proponer** — Qué, por qué, archivos, no tocar, verificar, riesgos, aprobación.
3. **Autorizar** — Si cambia objetivo/alcance/diseño → parar y pedir aprobación.
4. **Ejecutar** — Solo autorizado, pasos pequeños y reversibles.
5. **Verificar** — Prueba real, no impresión. Registrar en 05.
6. **Documentar** — Actualizar 01, 03, 04, 05, fase, plan.
7. **Entregar** — Informe de continuidad (6 preguntas).

### Plantilla de propuesta DSH

```
**Tarea:** (una frase)
**Rol que ejerzo:** Coordinador / Investigador / Desarrollador / Auditor / Documentalista
**Contexto leído:** (documentos y hallazgos)

**Qué voy a hacer**
1. …
2. …

**Archivos que toco:** (crear / modificar / borrar)
**Qué NO voy a tocar:** …
**Cómo lo verificaré:** (prueba, fuente o comprobación)
**Riesgos:** …
**¿Necesito aprobación?** Sí / No — porque …
```

### Informe de continuidad DSH (6 preguntas)

1. ¿En qué fase estamos?
2. ¿Qué hemos conseguido hoy?
3. ¿Qué hemos comprobado realmente?
4. ¿Qué problemas siguen abiertos?
5. ¿Qué decisiones necesitan tu aprobación?
6. ¿Cuál es la siguiente tarea concreta?

### Checklist de gate DSH

- [ ] El entregable existe, está completo y en la ubicación prevista.
- [ ] La evidencia está registrada y es reproducible.
- [ ] `01_ESTADO_ACTUAL.md` refleja el estado real.
- [ ] No hay incidencias críticas abiertas.
- [ ] Lo pendiente está documentado como pendiente, con su impacto.
- [ ] El siguiente paso está propuesto y no ejecutado.
- [ ] David ha dicho «aprobado» y la aprobación está registrada.

### Errores típicos del agente DSH

- Dar por aprobado lo que solo se propuso.
- Decir «terminado» sin prueba.
- Actualizar el plan y llamarlo estado real.
- Arreglar un fallo cambiando el requisito.
- Hacer trabajo extra «ya que estaba».
- Resumir una fuente sin citarla.

---

## Comparativa entre los tres entornos

| Aspecto | OpenCode (este) | Pi | DSH |
|---------|-----------------|-----|-----|
| **Memoria** | Archivos `.md` + Git | Archivos `.txt` + índice | Archivos `.md` + Git |
| **Método** | `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md` (14 secciones) | `AGENTS.md` (8 secciones) | `METODO_DE_TRABAJO.md` (15 secciones) |
| **Arquitectura** | 4 capas (integrada) | No definida explícitamente | 4 capas (`ARQUITECTURA.md`) |
| **Protocolo** | 7 pasos (en protocolo maestro) | 5 pasos (implícito) | 7 pasos (`PROTOCOLO_DE_TAREA.md`) |
| **Estados** | 4 (Confirmado/Hipótesis/Propuesta/Aprobado) | No definidos | 4 con etiquetas `[CONFIRMADO]` etc. |
| **Autonomía** | 3 niveles (verde/ámbar/rojo) | No definidos | 3 niveles con ejemplos |
| **Cierre sesión** | Informe 6 preguntas | `PARA_CONTINUAR_MAÑANA.md` | Informe 6 preguntas |
| **Skills** | Ponytail (plugin) | 16 skills instaladas | Skills del catálogo DSH |
| **Proyecto web** | Pendiente de definición | **¡Brief completo!** | No iniciado |
| **Git** | ✅ Repo propio | No visible | ✅ Repo propio |
| **Script proyectos** | No | No | `NUEVO_PROYECTO.ps1` |

---

## Insights clave para nuestro sistema

### De Pi:
1. **El brief del proyecto web ya existe** — No hay que empezar de cero; hay que integrarlo.
2. **Skills de diseño frontend** — Directamente aplicables a la web de servicios.
3. **Sistema de memoria por sesiones** — `charla_YYYYMMDD.txt` es simple y efectivo.
4. **Regla de oro:** buscar skills existentes antes de crear nuevas.

### De DSH:
1. **Método más maduro** — 15 secciones, muy detallado.
2. **Plantillas reutilizables** — Se pueden usar como referencia para nuestras.
3. **Script `NUEVO_PROYECTO.ps1`** — Automatiza la creación de proyectos.
4. **Checklist de gate** — Muy útil para controlar la calidad.
5. **Errores típicos del agente** — Lista de verificación para evitarlos.

### De nuestro sistema (OpenCode):
1. **Protocolo maestro con 14 apartados** — El más completo en estructura.
2. **Sincronización multi-entorno** — Único que tiene protocolo para trabajar con otros entornos.
3. **Ponytail integrado** — Modo lazy senior dev activo.

---

## Próximos pasos sugeridos

1. **Integrar el brief de Pi** en nuestro `00_DOCUMENTO_MAESTRO.md` como Proyecto B.
2. **Revisar las plantillas de DSH** para mejorar nuestras si es necesario.
3. **Definir roles** de cada entorno (coordinador, diseñador, auditor).
4. **Decidir modo de trabajo:** serie, paralelo o híbrido.
5. **Crear el proyecto web de servicios** usando las 5 fases y el protocolo.
