# AGENTS.md — Proyecto {{PROYECTO}}

> Instrucciones para las IA que trabajen en **este** proyecto.
> Creado {{FECHA}}. Titular: {{AUTOR}}.
> El método general está en `../../METODO/METODO_DE_TRABAJO.md` y la arquitectura (cerebro,
> especialistas, memoria y control humano) en `../../METODO/ARQUITECTURA.md`; no los repitas aquí,
> remite a ellos.

## 1. Qué es este proyecto

{{PROYECTO}}. Objetivo y alcance: [`00_DOCUMENTO_MAESTRO.md`](00_DOCUMENTO_MAESTRO.md).

## 2. Documentación de referencia (la única válida)

| Documento | Para qué |
|---|---|
| `00_DOCUMENTO_MAESTRO.md` | Objetivo, alcance, requisitos y criterios de éxito. |
| `01_ESTADO_ACTUAL.md` | Dónde estamos de verdad. |
| `02_PLAN_DE_FASES.md` | Qué está previsto y qué gates hay. |
| `03_REGISTRO_DECISIONES.md` | Qué está decidido y aprobado. |
| `04_REGISTRO_INCIDENCIAS.md` | Qué falló y cómo se resolvió. |
| `05_REGISTRO_PRUEBAS.md` | Qué se comprobó y con qué resultado. |
| `FASES/` | Detalle de la fase en curso. |

## 3. Reglas de trabajo

1. **Antes de actuar, lee** `00`, `01`, la fase en curso y las decisiones abiertas.
2. Sigue el protocolo de 7 pasos (`../../METODO/PROTOCOLO_DE_TAREA.md`): consultar, proponer,
   autorizar, ejecutar, verificar, documentar, entregar.
3. No cambies el objetivo, el alcance, el diseño ni el presupuesto sin decisión registrada y
   aprobación de {{AUTOR}}.
4. No marques nada como terminado sin evidencia registrada en `05_REGISTRO_PRUEBAS.md`.
5. Una propuesta no es una decisión.
6. Trabaja solo dentro de la carpeta del proyecto salvo autorización expresa.
7. Commits pequeños, en español y en imperativo; sin `push` sin permiso.

## 4. Estado de partida

| Campo | Valor |
|---|---|
| Fase actual | Fase 0 · Definición |
| Gate pendiente | G0 · Aprobación del objetivo |
| Última actualización | {{FECHA}} |

## 5. Entorno y comandos

- Windows 11, PowerShell 7 (`pwsh`), rutas `C:\...`.
- (Añade aquí comandos propios del proyecto: compilar, probar, desplegar…)

## 6. Una sola herramienta

DSH es la herramienta de trabajo; lee `AGENTS.md` al iniciar sesión en esta carpeta. No hay
adaptadores para otras IA porque no se usan. Si algún día se añade otra, se le da un adaptador
mínimo que remita a esta misma documentación.
