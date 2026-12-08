# Protocolo de incidencias y cambios de rumbo

> Un error no se improvisa ni se tapa: se registra, se analiza y se corrige con evidencia.
> Severidad y efecto sobre los gates: [`METODO_DE_TRABAJO.md` §8](METODO_DE_TRABAJO.md#8-incidencias-cambios-y-retorno-a-fases).

## 1. Los ocho pasos

1. **Detectar y registrar** qué ha ocurrido, con evidencia (mensaje, captura, resultado).
2. **Clasificar** el tipo de error:
   | Tipo | Qué es | Ejemplo |
   |---|---|---|
   | **Información** | Dato falso, fuente mal leída o desactualizada. | Un precio o una versión equivocada. |
   | **Diseño** | El enfoque aprobado no resuelve el problema. | Estructura que no cabe en la conexión rural. |
   | **Ejecución** | El trabajo se hizo mal. | Enlace roto, CSS que rompe en móvil. |
   | **Herramienta** | Falla el entorno o una dependencia. | El navegador no resuelve DNS. |
3. **Investigar causas posibles** antes de tocar nada.
4. **Proponer una o varias soluciones**, con su coste y su efecto.
5. **Definir cómo se comprobará** que la solución funciona (prueba `P-###`).
6. **Pedir autorización** si afecta al diseño, a una decisión aprobada o al alcance.
7. **Ejecutar y verificar** la corrección.
8. **Documentar**: `04_REGISTRO_INCIDENCIAS.md`, estado y tablero.

## 2. Regla de la decisión equivocada

Si una IA descubre que **una decisión anterior era incorrecta**:

- **No la oculta** ni la cambia por su cuenta.
- **No la modifica retroactivamente**: el historial se conserva tal cual.
- Abre una incidencia, explica por qué era incorrecta y propone la corrección.
- Registra una decisión nueva `D-###` que **sustituye** a la anterior (la antigua pasa a
  `Sustituida por D-###`).
- Si la corrección cambia el diseño o el alcance, se detiene y pide aprobación al gate afectado.

Esto es crítico en proyectos técnicos: un error no corregido se propaga a las fases siguientes.

## 3. Cuándo un incidente es un cambio de rumbo

Deja de ser un simple error y pasa a ser un **cambio de rumbo** si:

- Cambia el objetivo o el alcance.
- Invalida un diseño aprobado.
- Afecta a presupuesto, plazos de forma relevante o a una decisión de David.
- Obliga a repetir trabajo de una fase cerrada.

En ese caso: incidencia + decisión + gate. Nunca se «arregla» en silencio.

## 4. Señales de alarma

- La solución propuesta cambia el requisito para que la prueba pase.
- El error se descubre tarde y se minimiza.
- Se borra o reescribe una entrada del registro para que cuadre.
- Se corrige sin poder explicar cómo se comprueba.
