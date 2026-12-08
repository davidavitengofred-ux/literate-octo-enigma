# SINCRONIZACIÓN MULTI-ENTORNO

**Fecha:** 09 dic 2026  
**Propietario:** davidavitengofred-ux  
**Versión:** 1.0

---

## 1. Los tres entornos de trabajo

| Entorno | Carpeta | Herramienta | Rol actual |
|---------|---------|-------------|------------|
| **OpenCode** | `C:\Users\David\.opencode\opencodeworkplace` | OpenCode (este) | Cerebro coordinador (función) |
| **Pi** | `C:\Users\David\.pi\piwork` | Pi (pi.dev) | Especialista en diseño/frontend |
| **DSH** | `C:\Users\David\.dsh\dshworkplace` | DeepSeek Harness | Especialista en método/organización |

**Nota:** Los roles exactos de cada entorno aún no están decididos. Se definirán cuando el usuario lo apruebe.

---

## 2. Herramientas de apoyo externas

| Herramienta | Función | Uso |
|-------------|---------|-----|
| **Gemini** | Chat en navegador | Consulta, contraste, brainstorming |
| **DeepSeek** | Chat en navegador | Consulta, contraste, código |
| **GPT** | Chat en navegador | Consulta, contraste, redacción |
| **LLM Studio** | Local (en el PC) | Crecimiento de conocimiento, modelos locales |
| **Perplexity** | Chat en navegador | Búsqueda con fuentes, verificación |

**Regla:** las herramientas externas son de apoyo. La memoria y el estado del proyecto viven en los tres entornos locales.

---

## 3. Protocolo de sincronización

### Frecuencia
- **Sincronización semanal:** una vez por semana, OpenCode, Pi y DSH se sincronizan entre sí.
- **Bajo demanda:** cuando el usuario solicite sincronización explícitamente.

### Qué se sincroniza
1. **Memoria:** decisiones, incidencias, pruebas, estado actual.
2. **Procesos:** cambios en el método, protocolo o plantillas.
3. **Proyectos:** avances en proyectos activos (ej: web de servicios).
4. **Skills y herramientas:** nuevas incorporaciones o retiradas.
5. **Charlas:** ideas guardadas en `.pi\piwork\charlas\` (leer una vez por semana).

### Cómo se sincroniza
1. Leer los archivos maestros de los tres entornos.
2. Leer todos los `.txt` de `.pi\piwork\charlas\` (ideas del usuario).
3. Comparar: ¿hay cambios en uno que deban reflejarse en los otros?
4. Detectar conflictos: si dos entornos tienen decisiones distintas, escalar al usuario.
5. Actualizar los archivos maestros correspondientes.
6. Registrar la sincronización en `HISTORIAL_SESIONES.md`.

### Reglas de sincronización
- **No se borra información:** si hay conflicto, se registra y se pide decisión al usuario.
- **Los archivos maestros son la fuente de verdad:** si discrepan, manda el estado comprobado.
- **Cada entorno mantiene su propio repo Git:** los cambios se versionan localmente.
- **La sincronización es de lectura y escritura controlada:** no se modifican los otros entornos sin necesidad.

---

## 4. Flujo de trabajo propuesto (a decidir)

### Opción A: Trabajo en serie
1. OpenCode define el objetivo y las fases.
2. Pi diseña y desarrolla el frontend.
3. DSH audita y documenta.
4. Se sincroniza el estado después de cada paso.

### Opción B: Trabajo en paralelo
1. Los tres entornos trabajan simultáneamente en roles distintos.
2. Se sincroniza periódicamente (cada 5 días o bajo demanda).
3. El usuario coordina las decisiones.

### Opción C: Híbrida
1. OpenCode coordina (cerebro).
2. Pi y DSH trabajan en paralelo en sus especialidades.
3. Se sincroniza después de cada hito.

**Estado:** Pendiente de decisión del usuario.

---

## 5. Sistema de charlas (ideas del usuario)

### Dónde
`C:\Users\David\.pi\piwork\charlas\`

### Qué es
Carpeta donde el usuario guarda todas sus ideas en formato `.txt`. Es el "por qué y cómo" del proyecto y de los futuros.

### Cómo funciona
1. **Cuando el usuario diga:** "vamos a hacer un pront de una charla" o "vamos a charlar [idea]"
2. **La IA interpreta** todo lo que venga después como un prompt/idea.
3. **Lo guarda** como archivo `.txt` en `.pi\piwork\charlas\`
4. **Formato de nombre:** `charla_YYYYMMDD_HHMM.txt` (fecha y hora del momento)
5. **Todos los archivos** empiezan por la instrucción "charla"

### Sincronización semanal
- **Una vez por semana**, OpenCode lee todos los `.txt` de la carpeta `charlas/`
- Extrae: ideas principales, pendientes, decisiones, cambios de dirección
- Integra lo relevante en la memoria del proyecto
- Registra la lectura en `HISTORIAL_SESIONES.md`

### Ejemplo de uso
```
Usuario: "vamos a charlar sobre cómo monetizar las webs de la zona"
IA: guarda charla_20261209_1430.txt con esa idea
```

---

## 6. Registro de sincronizaciones

| # | Fecha | Entornos revisados | Cambios detectados | Acciones tomadas |
|---|-------|-------------------|--------------------|-----------------|
| 1 | 2026-12-09 | OpenCode, Pi, DSH | Primer registro: se creó este protocolo | Protocolo creado y sincronizado |

---

## 6. Preguntas abiertas para el usuario

1. ¿Qué rol tiene cada entorno? (coordinador, diseñador, auditor, etc.)
2. ¿Trabajamos en serie, paralelo o híbrido?
3. ¿Cada cuánto tiempo exacto se sincroniza? (¿siempre de domingo a jueves?)
4. ¿Qué herramientas externas son prioritarias? (Gemini, DeepSeek, GPT, LLM Studio, Perplexity)
5. ¿Cómo se resuelven conflictos entre entornos?

---

*Este protocolo puede evolucionar. Los cambios deben registrarse en `03_REGISTRO_DECISIONES.md` y aprobados por el usuario.*
