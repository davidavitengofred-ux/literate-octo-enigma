# 02 · Plan de fases — WEB_SERVICIOS

> **Creado:** 2026-12-08 · **Titular:** David
> El plan dice lo **previsto**. El estado real está en `01_ESTADO_ACTUAL.md`.
> Las tareas se definen aquí; su estado se sigue en [`../../TAREAS.md`](../../TAREAS.md).

## 1. Fases

| # | Fase | Objetivo | Entregable | Gate | Estado | Aprobado el |
|---|---|---|---|---|---|---|
| 0 | Definición | Objetivo, alcance y criterio de terminado | `00_DOCUMENTO_MAESTRO.md` | G0 | Aprobada | 2026-12-08 |
| 1 | Investigación y viabilidad | Competencia, hosting, dominio y SEO local | Informe de viabilidad | G1 | Pendiente | — |
| 2 | Diseño y planificación | Nombre, identidad, estructura y contenidos | Diseño + este plan | G2 | Pendiente | — |
| 3 | Desarrollo | Página HTML/CSS, servicios, contacto, calendario | Sitio en `sitio/` | G3 | Pendiente | — |
| 4 | Pruebas y corrección | Móvil, carga, enlaces, accesibilidad, SEO | `05_REGISTRO_PRUEBAS.md` | G4 | Pendiente | — |
| 5 | Validación | Cumple requisitos y funciona | Informe de validación | G5 | Pendiente | — |
| 6 | Cierre y mantenimiento | Publicación, HTTPS, copia e instrucciones | Paquete final | G6 | Pendiente | — |

## 2. Dependencias

- Fase 2 necesita el nombre comercial y la foto (bloqueos actuales).
- Fase 3 necesita el diseño aprobado (G2).
- Fase 6 necesita acceso al DNS y al hosting.

## 3. Tareas por fase

### Fase 1 · Investigación y viabilidad

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-101 | Analizar la competencia local (Motos Juan y talleres cercanos) | Investigador | Nota con fuentes |
| T-102 | Comparar hosting gratuito (GitHub Pages, Netlify, similar) | Investigador | Tabla de opciones y coste |
| T-103 | Documentar el acceso y estado del DNS de `ebrozar.es` | Investigador | Nota de configuración |
| T-104 | Buscar términos locales de búsqueda | Investigador | Lista de palabras clave |

### Fase 2 · Diseño y planificación

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-201 | Definir nombre comercial | Coordinador + David | Decisión `D-###` |
| T-202 | Elegir paleta, tipografía y tono | Desarrollador | `DISENO.md` |
| T-203 | Estructura de la página y textos | Desarrollador | Guion de secciones |
| T-204 | Revisar requisitos legales (aviso legal y privacidad) | Auditor | Nota legal |

### Fase 3 · Desarrollo

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-301 | Maquetar `index.html` y `styles.css` | Desarrollador | Sitio base |
| T-302 | Integrar foto, servicios y ubicación | Desarrollador | Contenido real |
| T-303 | Añadir WhatsApp, teléfono y correo | Desarrollador | Contacto operativo |
| T-304 | Añadir calendario de citas | Desarrollador | Enlace o widget |
| T-305 | Optimizar peso e imágenes | Desarrollador | < 500 KB |

### Fase 4 · Pruebas y corrección

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-401 | Probar en móvil y escritorio | Auditor | `P-###` |
| T-402 | Medir carga y peso | Auditor | `P-###` |
| T-403 | Probar enlaces de contacto | Auditor | `P-###` |
| T-404 | Revisar accesibilidad básica | Auditor | `P-###` |
| T-405 | Revisar SEO local | Auditor | `P-###` |

### Fase 5 · Validación

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-501 | Contraste con requisitos originales | Auditor | Informe de validación |
| T-502 | Aceptación de David | David | G5 registrado |

### Fase 6 · Cierre

| ID | Tarea | Rol | Entregable |
|---|---|---|---|
| T-601 | Publicar en el dominio con HTTPS | Desarrollador | URL activa |
| T-602 | Copia de seguridad y versiones | Documentalista | ZIP + commit |
| T-603 | Instrucciones de uso y mantenimiento | Documentalista | `MANTENIMIENTO.md` |

## 4. Presupuesto y materiales

| Concepto | Coste estimado | Real | Notas |
|---|---|---|---|
| Dominio | 0 € | — | Ya comprado |
| Hosting | 0 € | — | Opción gratuita a elegir en fase 1 |
| Total | 0 € | — | |

## 5. Calendario orientativo

| Fase | Inicio previsto | Fin previsto | Real |
|---|---|---|---|
| 0 | 2026-12-08 | — | — |
| 1 | — | — | — |

## 6. Registro de aprobaciones de fase

| Gate | Fecha | Decisión | Observaciones |
|---|---|---|---|
| G0 | 2026-12-08 | Aprobada (D-003) | Objetivo y resultado verificable aprobados |

## 7. Roadmap posterior (previsto, no aparcado)

| Etapa | Qué | Cuándo |
|---|---|---|
| 1 | Cierre de la V1 (`ebrozar.es` con la web de servicios) | G6 |
| 2 | Extraer la **plantilla replicable** y convertirla en producto vendible | Tras G6 |
| 3 | **Tienda online** de `ebrozar.es` | Fase posterior, cuando la V1 esté estable y el entorno sea adecuado |
| 4 | Replicar la plantilla en otros negocios de la zona | Con la plantilla probada |
