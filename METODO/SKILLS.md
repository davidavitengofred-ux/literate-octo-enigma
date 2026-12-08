# Skills: procedimientos en dos niveles

> Una skill es **un procedimiento probado**, no una idea interesante. Primero se escribe como
> documento general; solo después se adapta a cada plataforma.

## Nivel 1 · Procedimientos generales (independientes del proveedor)

Viven en `METODO/SKILLS/` como Markdown y no dependen de ninguna IA concreta. Se crean **la primera
vez que se usan**, no de golpe.

| Procedimiento | Para qué | Entrada | Salida |
|---|---|---|---|
| `SKILL_INVESTIGACION.md` | Buscar, comparar y citar fuentes. | Pregunta y criterios. | Nota con fuentes y alternativas. |
| `SKILL_VERIFICACION.md` | Comprobar que algo cumple su criterio. | Entregable y criterio. | Prueba `P-###` y veredicto. |
| `SKILL_DESARROLLO.md` | Construir sin sobreingeniería. | Tarea autorizada. | Cambio mínimo + prueba. |
| `SKILL_DIAGNOSTICO.md` | Encontrar la causa de un fallo. | Síntoma y evidencia. | Incidencia `I-###` con causa. |
| `SKILL_DOCUMENTACION.md` | Actualizar la memoria sin ruido. | Hechos comprobados. | Estado y registros al día. |

## Nivel 2 · Adaptación a cada plataforma

Cuando un procedimiento general esté **probado dos veces**, se adapta:

| Plataforma | Formato |
|---|---|
| DSH | Skill del catálogo o instrucciones en `AGENTS.md`. |
| OpenCode / Pi | Skill o comando del entorno. |
| Otras IA | Instrucciones del proyecto o archivo equivalente. |

La adaptación **no reescribe el procedimiento**: lo envuelve. El documento general sigue siendo la
fuente; si cambia, las adaptaciones se actualizan.

## Ciclo de vida

```
necesidad real → documento general → se usa dos veces → se prueba → adaptación por plataforma
```

Si no se repite, no se convierte en skill: se queda como nota o se descarta.

## Reglas

1. **No se instala una skill porque parezca interesante.** Debe resolver una necesidad real.
2. Antes de crear una, se comprueba si ya existe (regla «skill-first»).
3. El documento general manda: la versión de plataforma no puede contradecirlo.
4. Toda skill declara su **criterio de éxito** y un ejemplo de uso.
5. En la revisión de sincronización se comprueba si sigue aportando; si no, se retira.
