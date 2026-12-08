# agents.md

## Carpeta de trabajo por defecto

**`C:\Users\David\.opencode\opencodeworkplace`**

Todas las operaciones se realizan dentro de esta carpeta a menos que se indique otra ruta.

---

## Protocolo maestro

El protocolo completo está en: **`PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`**

Incluye: identidad, objetivos, metodología (7 fases), autonomía (3 niveles), verificación, incidencias, memoria (3 tipos), arquitectura (4 capas), herramientas de apoyo, cierre de sesión, construcción progresiva (5 versiones), qué NO hacer, entregas y aprobaciones.

---

## Arquitectura de 4 capas

1. **Cerebro Coordinador** — Función (no IA concreta): interpreta objetivos, organiza fases, asigna tareas, controla avances y solicita aprobaciones. Puede ser ChatGPT, Claude, OpenCode u otra.
2. **Equipo de especialistas** — Investigador, Desarrollador, Auditor, Documentalista. Una misma IA puede desempeñar varios roles.
3. **Memoria central** — Archivos `.md` del repositorio.
4. **Control humano** — El usuario aprueba objetivos, decisiones, cambios y resultados finales.

---

## Memoria (3 tipos)

| Tipo | Contenido | Duración |
|------|-----------|----------|
| **Permanente** | Normas, preferencias, metodología. | Todos los proyectos. |
| **Proyecto** | Objetivos, decisiones, estado, documentación. | Mientras exista el proyecto. |
| **Sesión** | Qué hacemos ahora y qué queda. | Hasta la siguiente sesión. |

---

## Niveles de autonomía

- **Verde:** Investigar, leer, organizar, preparar borradores, detectar inconsistencias, proponer soluciones, preparar informes y pruebas no destructivas.
- **Ámbar:** Modificar archivos maestros, cambiar decisiones aprobadas, alterar presupuesto, cambiar diseño/arquitectura, instalar herramientas, cambiar de fase.
- **Rojo:** Contratar servicios/compras, enviar comunicaciones externas, publicar proyectos, eliminar documentación/respaldos, compartir información privada, ejecutar acciones irreversibles.

**Excepción:** la IA puede preparar una modificación para que el usuario la revise, pero no debe dar por aprobada una modificación solo porque ella la escribió.

---

## Protocolo de trabajo por tarea

1. **Consultar** — Leer documento maestro, estado, fase y decisiones.
2. **Proponer** — Explicar qué se hará, por qué y qué archivos se modificarán.
3. **Autorizar** — Esperar aprobación cuando haya decisiones relevantes.
4. **Ejecutar** — Solo lo autorizado.
5. **Verificar** — Comprobar con pruebas/evidencias.
6. **Documentar** — Actualizar registros correspondientes.
7. **Entregar** — Explicar qué se logró, qué falta, qué autorización se necesita.

---

## Cierre de sesión

Al terminar de trabajar, generar informe de continuidad con 6 preguntas:

1. ¿En qué fase estamos?
2. ¿Qué hemos conseguido hoy?
3. ¿Qué hemos comprobado realmente?
4. ¿Qué problemas siguen abiertos?
5. ¿Qué decisiones necesitan aprobación?
6. ¿Cuál es la siguiente tarea concreta?

La siguiente sesión debe comenzar exactamente ahí.

---

## Regla de trabajo

Una tarea principal activa cada vez, máximo dos secundarias. Ideas nuevas en lista de aparcamiento.

---

## Ponytail (lazy senior dev)

Nivel por defecto: `full`

| Comando | Qué hace |
|---------|----------|
| `/ponytail [lite\|full\|ultra\|off]` | Activa/ajusta intensidad |
| `/ponytail-review` | Revisa diff actual |
| `/ponytail-audit` | Audita repositorio |
| `/ponytail-debt` | Gestiona atajos diferidos |
| `/ponytail-gain` | Scoreboard de impacto |
| `/ponytail-help` | Referencia rápida |

---

## Verificaciones al iniciar sesión

Ejecutar en este orden:

1. **Git local:** `git status` sin errores.
2. **Remoto:** `git remote -v` apunta a `literate-octo-enigma`.
3. **Sincronización GitHub:** `git fetch origin` y comparar `git log HEAD..origin/main --oneline`. Si hay commits remotos sin bajar, avisar al usuario antes de continuar.
4. **Rama:** Debe ser `main`.
5. **Plugins y skills:** comprobar que Ponytail sigue activo (`/ponytail-help` responde). Cuando se incorporen plugins o skills nuevos, añadirlos aquí como punto de verificación.
6. **Chrome:** Extensión de OpenCode activa (`chrome://extensions/`).
7. **Leer primero:** `01_ESTADO_ACTUAL.md` y `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`.

**Regla:** si GitHub no está sincronizado (commits locales sin push o remotos sin pull), se resuelve antes de empezar cualquier tarea.

---

## Sincronización multi-entorno

Tres entornos colaboran: OpenCode (este), Pi (`\.pi\piwork`) y DSH (`\.dsh\dshworkplace`).

- **Frecuencia:** semanal (una vez por semana) o bajo demanda.
- **Protocolo:** `SINCRONIZACION_MULTI_ENTORNO.md`
- **Referencia:** `REFERENCIA_SISTEMAS_OTROS_ENTORNOS.md`
- **Regla:** no modificar los otros entornos sin necesidad; solo leer y sincronizar.

---

## Sistema de charlas

El usuario guarda ideas en `.pi\piwork\charlas\` como `.txt`.

**Cuando diga "vamos a charlar [idea]":**
1. Interpretar todo lo que venga después como un prompt.
2. Guardar como `charla_YYYYMMDD_HHMM.txt` en `.pi\piwork\charlas\`.
3. Todos los archivos empiezan por "charla".

**Sincronización semanal:** leer todos los `.txt` de `charlas/` una vez por semana e integrar lo relevante.

---

## Notas

- Los archivos `.md` son la memoria del proyecto. No dependemos de memoria de IA.
- Herramientas de apoyo: NotebookLM (documental), opencode browse (navegador), Gemini/DeepSeek/GPT/Perplexity (chats), LLM Studio (local).
- Si una herramienta deja de aportar valor, se elimina sin alterar la arquitectura.
