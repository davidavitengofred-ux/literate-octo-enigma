# 03 · Registro de decisiones — WEB_SERVICIOS

> **Creado:** 2026-12-08 · **Titular:** David
> Append-only. Solo David aprueba. Una entrada nueva sustituye a la anterior si algo cambia.

## Registro

| ID | Fecha | Fase | Decisión | Alternativas | Motivo | Estado | Aprobado por | Evidencia |
|---|---|---|---|---|---|---|---|---|
| D-001 | 2026-12-08 | 0 | Adoptar el método por fases y la arquitectura de cuatro capas para este proyecto. | Método informal sin fases | Trazabilidad y control humano | Aprobada | David | `../../METODO/METODO_DE_TRABAJO.md` |
| D-002 | 2026-12-08 | 0 | Crear el proyecto `WEB_SERVICIOS` y copiar el brief desde la carpeta de Pi (sin mover ni modificar el original). | Seguir solo en Pi | Centralizar en una sola memoria | Aprobada | David («todo») | `FUENTES_Y_DOCUMENTACION/IDEAS_Y_BRIEF.md` |
| D-003 | 2026-12-08 | 0 | Objetivo propuesto: página rápida y sencilla que lleve al cliente a contactar por WhatsApp o teléfono. | Página más completa con reservas | Empezar por lo que capta clientes | Aprobada | David («aprueba») | `00_DOCUMENTO_MAESTRO.md` §3 |
| D-004 | 2026-12-08 | 0 | La web de servicios es el **producto a monetizar** con una plantilla replicable; la tienda online es fase posterior, **no aparcada**. | Vender solo el servicio de reparación; aplazar la tienda sin plan | Es el modelo de negocio de David | Aprobada | David | `00_DOCUMENTO_MAESTRO.md` §13 |
| D-005 | 2026-12-08 | 0 | Nombre comercial: **Ebrozar**. | Otro nombre | Ya estaba en el dominio `ebrozar.es` | Aprobada | David | Charla `charla_20261208_2245.txt` |

## Decisiones pendientes

| Tema | Cuándo | Quién decide |
|---|---|---|
| Objetivo y resultado verificable (G0) | Ahora | David |
| Nombre comercial | Fase 2 | David |
| Hosting definitivo | Fase 1 | David, a propuesta del investigador |

## Detalle

### D-002 · Crear el proyecto a partir del brief existente

- **Qué se decide:** abrir `PROYECTOS/WEB_SERVICIOS` con el método común y copiar allí el brief.
- **Por qué:** el brief y el HTML ya existían en `piwork`, pero sin memoria de fases ni gates.
- **Límite:** la carpeta de origen no se modifica; solo se lee.

### D-003 · Objetivo propuesto

- **Qué se propone:** una página de una sola pantalla, rápida, con ubicación, servicios y contacto
  directo; el calendario, como enlace sencillo.
- **Pendiente:** aprobación explícita de David para fijarlo como objetivo (G0).
