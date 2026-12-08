# AGENTS.md — Sobre mí y sobre la configuración de las sesiones

> Archivo de instrucciones que leen los agentes de DSH al iniciar una sesión en esta carpeta.
> Copia global (todas las sesiones, cualquier carpeta): `C:\Users\David\.dsh\AGENTS.md`.
> Si cambias datos de identidad, actualiza **los dos** archivos.

## 1. Sobre mí

- **Nombre:** David (usuario de Windows: `David`).
- **Idioma:** español. Escríbeme y respóndeme siempre en **español** (tuteo).
- **Zona horaria:** `Europe/Madrid` (UTC+1 en invierno, UTC+2 en verano).
- **Sistema:** Windows 11 (`10.0.26300`), PowerShell 7 como shell.
- **Git:** `davidavitengofred-ux <davidavitengofred+zed@gmail.com>`.
- **Preferencias de trabajo:**
  - Respuestas directas y ordenadas; nada de relleno.
  - Antes de acciones destructivas (borrar, mover, reescribir historial, `push`) pídeme confirmación.
  - Cuando termines cambios relevantes, propón un commit con mensaje en español.

<!-- Añade aquí lo que quieras que recuerde de ti: proyectos, stack, estudios, rutinas, gustos… -->

## 2. Entorno de DSH

- **DSH:** `0.2.2-rc.5` instalado en `C:\Users\David\AppData\Roaming\npm\node_modules\@deepseek-ai\dsh`.
- **Perfil:** `web` (`C:\Users\David\.dsh\profiles\web`), bundles: `dsh-base`, `dsh-web-app`, `dsh-experimental-auto-review`.
- **GUI Web:** <http://127.0.0.1:3080>.
- **Carpeta de trabajo:** `C:\Users\David\.dsh\dshworkplace`.
- **Sandbox:** según la política de la sesión (hoy `danger-full-access`, sin aprobaciones).
- **Git:** `2.56.1.windows.2`, en `C:\Program Files\Git\cmd\git.exe`.

## 3. Configuración git de las sesiones

- Esta carpeta es **su propio repositorio git** desde el 2026-12-07:
  - `git init -b main` en `C:\Users\David\.dsh\dshworkplace`.
  - `user.name` / `user.email` configurados a nivel **local** del repo (los de arriba).
  - `core.autocrlf=true` (Windows).
  - `.gitignore` con dependencias, builds, secretos, logs y basura del sistema.
- **Por qué:** DSH resume los cambios de cada turno a partir del árbol de trabajo git. Con el repo aquí, las sesiones de esta carpeta ven exactamente los cambios de la carpeta, sin escanear todo el perfil de usuario.
- **Antes de esto** la carpeta heredaba un repositorio en `C:\Users\David\.git` (raíz = carpeta personal, sin commits). Ese repo **no se usa** para trabajar aquí: no hagas `git add`/`commit` sobre él y no lo borres sin pedírmelo.

- **Remoto:** `https://github.com/davidavitengofred-ux/literate-octo-enigma.git`. La rama `main`
  sigue a `origin/main`. El repositorio unifica los tres entornos (DSH, OpenCode y Pi).
- **Repo compartido:** los tres entornos publican aquí. No borres ni muevas archivos de otra zona:
  ordena con [`MAPA_REPOSITORIO.md`](MAPA_REPOSITORIO.md). Antes de escribir, `git pull`; después,
  commit y push.
- **Push automático:** tras cada commit, se sube a `origin main` sin pedir permiso. Nunca `--force`,
  nunca reescribir historia, nunca otras ramas.

### Reglas git para el agente

1. Trabaja solo dentro de `C:\Users\David\.dsh\dshworkplace`; comprueba con `git rev-parse --show-toplevel` que la raíz es la carpeta de trabajo.
2. No toques `C:\Users\David\.git` ni configuraciones globales salvo que te lo pida.
3. Commits pequeños y temáticos, en español, en imperativo (`añade`, `corrige`, `actualiza`).
4. El `push` es automático tras cada commit; prohibido `--force`, reescribir historia o tocar otras
   ramas.
5. Antes de commitear, revisa `git status` y `git diff --stat`.
6. En Windows, `git` falla si el sandbox intenta capturar su salida por tubería: ejecuta los comandos sin `|` (usa `git -C <ruta> …` y lee la salida directa).

## 4. Convenciones de trabajo

- Comandos con **PowerShell** (`pwsh`), no bash.
- Rutas absolutas `C:\...` en las órdenes cuando la carpeta no sea la de trabajo.
- Entrega archivos finales con ruta enlazada; usa `present` solo para entregables (documentos, imágenes, hojas de cálculo).
- Si una operación falla por el sandbox, no la reintentes por otra vía: pide la aprobación o propón una alternativa.

## 5. Método de trabajo (obligatorio)

Todo proyecto de esta carpeta se trabaja con el método de [`METODO/METODO_DE_TRABAJO.md`](METODO/METODO_DE_TRABAJO.md)
y el protocolo de [`METODO/PROTOCOLO_DE_TAREA.md`](METODO/PROTOCOLO_DE_TAREA.md). No son
sugerencias: son las reglas de la casa.

1. **Un proyecto, un objetivo principal** y un resultado final verificable.
2. **Fases con puerta (stage gate):** no se pasa a la siguiente sin cerrar, documentar y que David
   apruebe. Gates: G0 objetivo, G1 viabilidad, G2 diseño, G3 entregables, G4 sin fallos críticos,
   G5 aceptación, G6 cierre.
3. **Una sola documentación de referencia**, leída por DSH; no se mantienen copias de la verdad en
   otros sitios.
4. **Todo queda registrado:** decisiones, incidencias, pruebas y cambios.
5. **David conserva el control:** la IA investiga, propone, ejecuta y comprueba; no cambia el
   objetivo, el alcance, el diseño ni el presupuesto por su cuenta.

La organización tiene **cuatro capas**: cerebro coordinador (la IA de la sesión, entendida como
función y no como producto), equipo de especialistas (investigador, desarrollador, auditor y
documentalista), memoria central (estos documentos) y control humano (David). El coordinador no
aprueba: reparte, comprueba y pide permiso. Los detalles están en
[`METODO/ARQUITECTURA.md`](METODO/ARQUITECTURA.md).

En cada tarea, sigue los siete pasos: **consultar → proponer → autorizar → ejecutar → verificar →
documentar → entregar**. Antes de actuar sobre un proyecto, lee su `00_DOCUMENTO_MAESTRO.md`, su
`01_ESTADO_ACTUAL.md`, la ficha de la fase en curso y las decisiones abiertas.

Estados de la información: `[CONFIRMADO]`, `[HIPÓTESIS]`, `[PROPUESTA]`, `[APROBADO]`. Solo David
aprueba. **El silencio no aprueba** y una propuesta no se implementa.

Reglas prácticas:

- No marques nada como terminado sin evidencia registrada en `05_REGISTRO_PRUEBAS.md`.
- El estado de cada tarea vive en [`TAREAS.md`](TAREAS.md); `DONE` exige criterio cumplido y
  evidencia.
- Un error sigue [`METODO/PROTOCOLO_INCIDENCIAS.md`](METODO/PROTOCOLO_INCIDENCIAS.md); una decisión
  equivocada no se reescribe: se marca como sustituida y se propone la corrección.
- Seguridad documental: no apruebes tus propios cambios, muestra antes/después en cada propuesta y
  no compartas datos sensibles sin permiso ([`METODO/SEGURIDAD_DOCUMENTOS.md`](METODO/SEGURIDAD_DOCUMENTOS.md)).
- `01_ESTADO_ACTUAL.md` dice lo hecho y comprobado; el plan no es la realidad.
- No crees proyectos ni rehagas su documentación sin que David lo pida.
- Cada sesión termina con el **informe de continuidad** de seis preguntas
  ([protocolo](METODO/PROTOCOLO_DE_TAREA.md)); la siguiente empieza exactamente ahí.
- Permisos: **verde** (actuar), **ámbar** (consultar antes), **rojo** (prohibido sin autorización
  expresa); detalle en el [método §11](METODO/METODO_DE_TRABAJO.md).
- Al empezar la sesión ejecuta `METODO/VERIFICAR_GIT.ps1` (git activo, remoto, rama y divergencia) y
  comprueba que los plugins y skills son los acordados; si algo falla, dilo antes de trabajar.
- Si David dice **«sincronízate»**: pull de GitHub, lee lo nuevo de `.opencode\opencodeworkplace` y
  `.pi\piwork` con [`METODO/SINCRONIZAR_ENTORNOS.ps1`](METODO/SINCRONIZAR_ENTORNOS.ps1), intégralo y
  registra el resultado ([protocolo](METODO/SINCRONIZACION_ENTORNOS.md)).
- Lee las **charlas** de `C:\Users\David\.pi\piwork\charlas` una vez por semana. Si David dice «vamos a
  charlar» o «un prompt de una charla», guarda su texto literal como `charla_AAAAMMDD_HHMM.txt`
  ([`METODO/CHARLAS.md`](METODO/CHARLAS.md)).
- Al cerrar una tarea, actualiza estado y registros, y propón un commit en español.

## 6. Estructura de la carpeta de trabajo

```
AGENTS.md                  Este archivo: identidad, entorno y método.
TAREAS.md                  Tablero común de tareas de todos los proyectos.
METODO/                    Método, protocolo, plantillas y script de proyecto nuevo.
PROYECTOS/                 Un proyecto por carpeta, con su documentación maestra.
```

Cualquier cambio en el método o en sus plantillas requiere aprobación de David.
