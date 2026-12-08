# Charlas: ideas y prompts del proyecto

> Carpeta de origen: `C:\Users\David\.pi\piwork\charlas`
> Ahí viven las ideas y el **porqué y el cómo** del proyecto, en archivos `.txt`.
> DSH la lee **una vez por semana** y guarda ahí los prompts que David le dicte como charla.

## 1. Qué es una charla

Una charla es el texto donde David explica una idea, una decisión o el rumbo del proyecto. No es
documentación formal: es el material en bruto del que salen objetivos, tareas y decisiones.

Las charlas se leen para entender **por qué** se hace algo, no solo qué.

## 2. Lectura semanal

- Se leen **una vez por semana**, junto con la revisión de sincronización (ventana domingo–jueves).
- Se leen **en orden** y se resumen: idea principal, acuerdos, pendientes y notas del usuario.
- Lo importante que salga de ellas se convierte en `[PROPUESTA]` para el proyecto; nada se da por
  aprobado por estar escrito en una charla.
- Si una charla contradice el objetivo aprobado, se señala y decide David.

## 3. Guardar un prompt como charla

Cuando David diga **«vamos a hacer un prompt de una charla»**, **«vamos a charlar»** o similar, el
enunciado que escriba se guarda como archivo `.txt` en esa carpeta.

**Nombre:** `charla_AAAAMMDD_HHMM.txt` (hora local de Madrid), siempre empezando por `charla`.
Si ya existe uno con ese nombre, se añade `-2`, `-3`…

**Contenido:**

```
CHARLA DSH — AAAAMMDD HH:MM
===========================
Fecha y hora: AAAA-MM-DD HH:MM (Europe/Madrid)
Entorno: DSH — C:\Users\David\.dsh\dshworkplace
Proyecto: (el que corresponda)
Origen: prompt del usuario

PROMPT
------
(texto literal de David, sin reescribir)

NOTAS
-----
(interpretación, decisiones o preguntas abiertas; opcional)
```

**Reglas:**

- El prompt se guarda **literal**; el agente no lo corrige ni lo resume en el archivo.
- No se sobrescribe ni se borra una charla existente: es memoria histórica.
- La carpeta está **fuera** de la carpeta de trabajo: escribir allí requiere aprobación del sandbox.
- No se guardan contraseñas, tokens ni datos personales de clientes.

## 4. Relación con la memoria

| Pieza | Función |
|---|---|
| **Charla** | Idea en bruto, el porqué. |
| `00_DOCUMENTO_MAESTRO` | Objetivo formal aprobado. |
| `01_ESTADO_ACTUAL` | Dónde estamos. |
| `03_REGISTRO_DECISIONES` | Lo que David aprobó. |

La charla **no** sustituye a los documentos: alimenta y explica.
