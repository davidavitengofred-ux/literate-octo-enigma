# Protocolo de tarea

> Se aplica a **toda** tarea sobre un proyecto o sobre el propio método, con cualquier IA.
> Regla de oro: **consultar antes de tocar, aprobar antes de cambiar, verificar antes de decir
> «hecho».**

## Antes de empezar (arranque de sesión)

Comprobaciones rápidas, antes de proponer nada:

- [ ] **Git activo:** `git --version` responde y `METODO/VERIFICAR_GIT.ps1` pasa (o se explica el aviso).
- [ ] `git status -sb` limpio o cambios identificados; rama `main`; `git remote -v` con remoto y sin
      divergencia. Si no hay remoto o hay commits sin subir, se dice.
- [ ] Plugins y skills: están solo los acordados (ni faltan ni sobran); si no, se avisa.
- [ ] Si toca la revisión semanal, leídas las charlas de `C:\Users\David\.pi\piwork\charlas`.
- [ ] Leídos `00_DOCUMENTO_MAESTRO.md` y `01_ESTADO_ACTUAL.md` del proyecto.
- [ ] Fase y gate pendiente confirmados.
- [ ] Decisiones e incidencias abiertas revisadas.
- [ ] Dicho en una línea: fase, gate y siguiente tarea.

Si algo no cuadra (por ejemplo, el estado no coincide con los archivos), se para y se registra.

## Los siete pasos

### 1. Consultar

Lee, en este orden:

- `00_DOCUMENTO_MAESTRO.md` del proyecto (objetivo y alcance).
- `01_ESTADO_ACTUAL.md` (dónde estamos de verdad).
- La ficha de la fase en curso, en `FASES/`.
- Decisiones e incidencias abiertas relacionadas con la tarea.
- `02_PLAN_DE_FASES.md` si la tarea afecta a la planificación.

Si falta algún documento, dilo y propone crearlo; no improvises su contenido.

**Queda dicho en la respuesta:** qué has leído y qué restricciones aplican.

### 2. Proponer

Antes de ejecutar, explica:

- Qué vas a hacer y por qué.
- Qué archivos vas a crear, modificar o borrar.
- Qué **no** vas a tocar.
- Cómo vas a comprobar que ha salido bien.
- Qué riesgos hay y si algún cambio afecta a lo aprobado.

Usa la [plantilla de propuesta](#plantilla-de-propuesta).

### 3. Autorizar

- Si la tarea entra dentro de un plan y una fase ya aprobados, puedes ejecutarla con la propuesta
  como aviso.
- Si cambia objetivo, alcance, diseño, presupuesto, estructura documental o implica una acción
  destructiva o de coste, **detente y pide aprobación explícita**.
- El silencio no aprueba; la aprobación se registra con fecha, decisión y la frase de David.
  la frase de David.

### 4. Ejecutar

- Solo lo autorizado, en pasos pequeños y reversibles.
- No aproveches para hacer «mejoras» no pedidas.
- Si durante la ejecución aparece algo nuevo (un límite, un fallo, una oportunidad), **para** y
  vuelve al paso 2.
- Nada fuera de la carpeta del proyecto salvo que el método o David lo permitan.

### 5. Verificar

- Comprueba el resultado con una prueba real o una fuente, no con una impresión.
- Cada comprobación relevante se anota en `05_REGISTRO_PRUEBAS.md` con su resultado.
- En validaciones críticas, el auditor trabaja con contexto fresco (otra sesión o subagente).
- Busca activamente lo que puede fallar: no te limites a confirmar lo que ya crees.

### 6. Documentar

Actualiza, en la misma tarea:

- `01_ESTADO_ACTUAL.md`: qué está hecho y comprobado, y qué falta.
- `03_REGISTRO_DECISIONES.md`: si tomaste o propusiste una decisión.
- `04_REGISTRO_INCIDENCIAS.md`: si algo falló.
- `05_REGISTRO_PRUEBAS.md`: si comprobaste algo.
- La ficha de fase y el plan, si cambió el estado de la fase.

Documenta hechos, no intenciones. Fechas absolutas. Nada de reescribir entradas antiguas.

### 7. Entregar

Toda sesión termina con el **informe de continuidad** (seis preguntas), que deja la siguiente sesión
en el punto exacto. Se escribe en el chat y se refleja en `01_ESTADO_ACTUAL.md`.

---

## Plantilla de propuesta

```markdown
**Tarea:** (una frase)
**Rol que ejerzo:** Coordinador / Investigador / Desarrollador / Auditor / Documentalista
**Contexto leído:** (documentos y hallazgos relevantes)

**Qué voy a hacer**
1. …
2. …

**Archivos que toco:** (crear / modificar / borrar)
**Qué NO voy a tocar:** …
**Cómo lo verificaré:** (prueba, fuente o comprobación concreta)
**Riesgos:** …
**¿Necesito aprobación?** Sí / No — porque …
```

## Informe de continuidad

Obligatorio al cerrar cada sesión. Responde a seis preguntas:

```markdown
**Proyecto:** …

**1. ¿En qué fase estamos?**
- …

**2. ¿Qué hemos conseguido hoy?**
- …

**3. ¿Qué hemos comprobado realmente?**
- … (prueba P-###, fuente o comprobación)

**4. ¿Qué problemas siguen abiertos?**
- …

**5. ¿Qué decisiones necesitan tu aprobación?**
- …

**6. ¿Cuál es la siguiente tarea concreta?**
- …
```

*La siguiente sesión empieza exactamente aquí.*

## Checklist de puerta de fase (cualquier gate)

- [ ] El entregable existe, está completo y en la ubicación prevista.
- [ ] La evidencia está registrada y es reproducible.
- [ ] `01_ESTADO_ACTUAL.md` refleja el estado real.
- [ ] No hay incidencias críticas abiertas.
- [ ] Lo pendiente está documentado como pendiente, con su impacto.
- [ ] El siguiente paso está propuesto y no ejecutado.
- [ ] David ha dicho «aprobado» y la aprobación está registrada.

## Revisión del auditor (mínima)

El auditor busca fallos de verdad; no confirma por cortesía. Antes de dar algo por bueno:

1. **Alcance real del cambio:** qué llama a lo tocado, qué pruebas, configuración o exportaciones
   dependen de ello, y qué usuario podría romperse.
2. **¿Se puede resolver con menos?** Reutilizar lo que ya existe en el proyecto, la biblioteca
   estándar o una dependencia instalada. Nada de abstracciones, opciones ni código «para luego».
3. **El diff más corto que funciona**, una vez conocido todo lo que debe tocar.
4. **Lógica no trivial** (decisión, bucle, parseo, dinero o seguridad) deja una prueba pequeña o una
   autocomprobación. Lo trivial no necesita.
5. **Nunca se recorta:** validación en los límites del sistema, manejo de errores que evita pérdida
   de datos, seguridad, accesibilidad ni nada de lo que se pidió.
6. **Cierre honesto:** qué se omitió y qué riesgo queda.

## Cuándo hay que parar obligatoriamente

- El trabajo exige cambiar el objetivo, el alcance o el diseño aprobado.
- Aparece un fallo crítico que no estaba previsto.
- Se necesita instalar, contratar o gastar algo.
- Hay que borrar o sobrescribir algo existente.
- La documentación no cuadra con lo que se está haciendo.
- No hay forma de verificar el resultado con evidencia.

Parar no es fracasar: es abrir una incidencia y pedir una decisión.

## Errores típicos del propio agente

- Dar por aprobado lo que solo se propuso.
- Decir «terminado» sin prueba.
- Actualizar el plan y llamarlo estado real.
- Arreglar un fallo cambiando el requisito.
- Hacer trabajo extra «ya que estaba».
- Resumir una fuente sin citarla.
