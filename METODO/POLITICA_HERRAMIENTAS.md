# Política de herramientas y automatizaciones

> Prioridad: **reducir complejidad y coste**. Se incorpora una herramienta cuando resuelve un
> problema real, no cuando parece útil.

## 1. Cuándo se incorpora cada cosa

| Elemento | Cuándo incorporarlo |
|---|---|
| Plugin de archivos | Cuando haga falta trabajar con almacenamiento externo. |
| Correo (Gmail y similares) | Cuando el proyecto requiera gestionar comunicaciones. |
| Automatizaciones | Cuando una tarea se repita de forma estable. |
| Agentes especializados | Cuando una función requiera trabajo independiente. |
| Skills | Cuando exista un procedimiento repetitivo probado. |
| Git | Cuando haga falta versionado técnico avanzado. |

## 2. Ficha obligatoria antes de incorporar

Toda herramienta nueva se propone con esta ficha, en `03_REGISTRO_DECISIONES.md` o en una nota:

- **Nombre.**
- **Problema que resuelve.**
- **Coste** (dinero y mantenimiento).
- **Alternativa gratuita.**
- **Datos a los que accede.**
- **Permisos necesarios.**
- **Riesgos.**
- **Motivo para mantenerla o eliminarla.**

Sin ficha no se instala. La decisión de incorporar es de nivel **ámbar**.

## 3. Inventario actual

| Herramienta | Para qué | Coste | Acceso | Estado |
|---|---|---|---|---|
| DSH | Trabajo diario, agentes y documentos. | 0 € | Carpeta de trabajo y terminal. | En uso |
| Git | Versionado y recuperación. | 0 € | Historial local. | En uso |
| Playwright MCP | Navegador Chrome desde DSH. | 0 € | Pestañas del navegador. | En pruebas (DNS pendiente) |
| NotebookLM | Estudiar documentación. | 0 € | Documentos que se suban. | Disponible |
| LM Studio | Conocimiento local. | 0 € | Modelos en disco. | **Aparcado**: no se instala inicialmente (8 GB) |
| Gemini / DeepSeek / GPT / Perplexity | Contraste y búsqueda. | 0 € | Texto que se les envíe. | Disponible |

Nota: el PC es centro documental y de ejecución ligera; la inteligencia se ejecuta en servicios
externos. No se instalan modelos locales, servidores, bases de datos complejas ni automatizaciones
permanentes al principio ([método §13](METODO_DE_TRABAJO.md)).

## 4. Revisión

- En cada **revisión de sincronización** se comprueba si lo instalado sigue aportando.
- Lo que no aporta se retira **sin tocar la arquitectura**.
- Nunca se instala por acumulación ni para «probar cosas».
- Los datos privados no salen del equipo sin permiso explícito.
