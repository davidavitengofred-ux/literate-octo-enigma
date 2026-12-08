# PROYECTOS

Aquí vive cada proyecto, en su propia carpeta:

```
PROYECTOS/
  NOMBRE_DEL_PROYECTO/
    00_DOCUMENTO_MAESTRO.md
    01_ESTADO_ACTUAL.md
    02_PLAN_DE_FASES.md
    ...
```

## Proyectos

| Proyecto | Fase | Gate | Estado |
|---|---|---|---|
| [`WEB_SERVICIOS`](WEB_SERVICIOS/00_DOCUMENTO_MAESTRO.md) | 0 · Definición | G0 | En revisión |

## Crear un proyecto

```powershell
pwsh -File "C:\Users\David\.dsh\dshworkplace\METODO\NUEVO_PROYECTO.ps1" -Nombre "MI_PROYECTO"
```

El script crea la carpeta con los documentos imprescindibles. Añade `-Registros` si quieres los
registros de decisiones, incidencias y pruebas desde el principio, y `-TodasLasFases` si quieres las
siete fichas de fase de golpe.

## Reglas

- Un proyecto, un objetivo principal. Si aparece otro objetivo, se abre otro proyecto.
- Nada se considera terminado sin evidencia registrada.
- Ningún proyecto se da por cerrado sin el gate G6 aprobado por David.

El método completo: [`../METODO/METODO_DE_TRABAJO.md`](../METODO/METODO_DE_TRABAJO.md).
