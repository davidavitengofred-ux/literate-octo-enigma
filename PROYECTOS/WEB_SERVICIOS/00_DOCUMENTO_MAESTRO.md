# 00 · Documento maestro — WEB_SERVICIOS

> **Proyecto:** Web de servicios de reparación de maquinaria de 2 tiempos (Morata de Jalón)
> **Creado:** 2026-12-08 · **Titular:** David · **Versión del documento:** 1.0 (aprobado)
> Este documento define **qué** se construye y **qué significa terminar**. El brief original, copiado
> de la carpeta de Pi, está en `FUENTES_Y_DOCUMENTACION/IDEAS_Y_BRIEF.md`.

## 1. Identidad

| Campo | Valor |
|---|---|
| Nombre del proyecto | `WEB_SERVICIOS` |
| Nombre comercial | **Pendiente de definir** |
| Fecha de inicio | 2026-12-08 |
| Titular / quien aprueba | David |
| Estado | Aprobado (G0) |
| Dominio previsto | `ebrozar.es` (comprado; DNS pendiente) |
| Versión aprobada | 1.0 |

## 2. Problema y por qué

En Calatayud, la empresa **Motos Juan** repara y mantiene estas máquinas y su dueño se jubila en
aproximadamente un mes. Se queda una cartera de clientes de la zona rural sin servicio: mucha gente
busca en Internet, no encuentra quién haga mantenimiento real y acaba comprando piezas por su cuenta.

La oportunidad es captar a esos clientes con una presencia web sencilla, cercana y creíble, que
enseñe dónde está el taller y permita contactar en dos toques.

## 3. Objetivo principal `[APROBADO]`

Una página web rápida y sencilla que consiga que un cliente de la zona encuentre el taller de
reparación de maquinaria de 2 tiempos en Morata de Jalón y contacte por WhatsApp o teléfono.

## 4. Resultado final verificable `[APROBADO]`

- **Qué es:** sitio de una sola página (HTML + CSS), con servicios, ubicación, foto del local,
  contacto directo y calendario de citas.
- **Dónde estará:** `PROYECTOS/WEB_SERVICIOS/sitio/` y publicada en `ebrozar.es`.
- **Cómo se prueba:** abrir en móvil y escritorio, medir peso y tiempo de carga, probar cada enlace
  de contacto, revisar accesibilidad básica y comprobar la ficha en una búsqueda local.
- **Definición de terminado:**
  - [ ] Publicada en el dominio con HTTPS.
  - [ ] Carga inferior a 2 s en conexión lenta simulada y menos de 500 KB.
  - [ ] WhatsApp y teléfono funcionan desde móvil.
  - [ ] Ubicación y foto reales visibles.
  - [ ] Sin errores críticos de accesibilidad.
  - [ ] Aprobada por David (G5) y cerrada con copia de seguridad (G6).

## 5. Alcance

**Dentro:** una página principal, lista de servicios, ubicación con mapa, foto del local, botón de
WhatsApp, teléfono y correo, formulario o enlace de contacto, calendario de citas, SEO local básico
y publicación en el dominio.

**Fuera de la V1, pero previsto (no aparcado):** tienda online en una fase posterior del proyecto.
Pagos, blog, multiidioma, panel de administración, reservas complejas y app móvil quedan como extras
opcionales.

## 6. Usuarios

Dueños de motosierras, desbrozadores, motocultores y maquinaria de limpieza de montes en Morata de
Jalón, Calatayud y alrededores (radio de unos 100 km). Perfil rural, muchos con móvil y conexión
lenta; valoran cercanía y confianza.

## 7. Requisitos

| ID | Requisito | Tipo | Prioridad | Criterio de aceptación |
|---|---|---|---|---|
| R-01 | Página única, sin frameworks pesados | No funcional | Alta | HTML + CSS propios; sin JS innecesario |
| R-02 | Carga rápida en conexión rural | No funcional | Alta | < 2 s en 3G simulada; < 500 KB |
| R-03 | Ubicación visible (dirección y mapa) | Funcional | Alta | Se ve sin hacer scroll en móvil |
| R-04 | WhatsApp y teléfono clicables | Funcional | Alta | Abren la app o el marcador en móvil |
| R-05 | Lista de servicios y precios orientativos | Funcional | Alta | Revisión anual, bujía, cadena, cilindro |
| R-06 | Foto real del local | Funcional | Media | Visible y optimizada |
| R-07 | Calendario de citas | Funcional | Media | Enlace o integración sencilla |
| R-08 | SEO local básico | Funcional | Media | Título, meta y textos con la zona |
| R-09 | Accesibilidad básica | No funcional | Media | Contraste, tamaños y teclado |
| R-10 | Adaptación a móvil | No funcional | Alta | Sin scroll horizontal; legible |

## 8. Restricciones

| Restricción | Valor |
|---|---|
| Equipo | Windows 11, Intel i5, 8 GB RAM |
| Sin servidores propios ni modelos locales | Sí |
| Presupuesto | 0 € inicial (dominio ya comprado); hosting gratuito si es posible |
| Conexión del cliente | Rural y lenta: poco peso y cero dependencias externas |
| Idiomas | Español |
| Legal | Aviso legal y privacidad si hay formulario (RGPD) |

## 9. Criterios de éxito medibles

| Criterio | Cómo se mide | Umbral |
|---|---|---|
| Publicación | URL responde con HTTPS | 200 OK |
| Velocidad | Lighthouse móvil / peso total | ≥ 90 y < 500 KB |
| Contacto | Prueba real de WhatsApp y llamada | Ambos abren |
| Accesibilidad | Revisión WCAG básica | Sin fallos críticos |
| Visibilidad local | Búsqueda del servicio + pueblo | Aparece en resultados |

## 10. Riesgos iniciales

| ID | Riesgo | Probabilidad | Impacto | Mitigación |
|---|---|---|---|---|
| R1 | DNS del dominio sin configurar | Alta | Alto | Fase 1: documentar el acceso a DonDominio |
| R2 | Nombre comercial y foto sin definir | Alta | Medio | Decidirlo antes de la fase 2 |
| R3 | Datos de contacto provisionales | Media | Alto | Sustituirlos antes de validar (G5) |
| R4 | Internet lento del visitante | Media | Medio | Optimizar imágenes y CSS |

## 11. Fuentes y documentación de referencia

- Brief original (copiado): `FUENTES_Y_DOCUMENTACION/IDEAS_Y_BRIEF.md`.
- Origen: `C:\Users\David\.pi\piwork\pagina web servicios\` (solo lectura; no se modifica).
- Método: `../../METODO/METODO_DE_TRABAJO.md`.

## 12. Historial de aprobación

| Fecha | Qué se aprobó | Decisión | Notas |
|---|---|---|---|
| 2026-12-08 | Objetivo y resultado verificable | **G0 aprobado** (D-003) | Aprobado por David |

## 13. Visión y productización

- **V1:** la web de servicios de este proyecto, sencilla y rápida, en `ebrozar.es`.
- **Producto:** la web de servicios es lo que se quiere **monetizar**. Al cerrar y validar la V1 se
  extrae una **plantilla replicable** (estructura, textos, checklist de publicación y costes) para
  vender webs a otros negocios de la zona.
- **Tienda online:** **no está aparcada**. Es una fase posterior del mismo proyecto: se implementa
  cuando la V1 esté estable y el entorno sea el adecuado. Al principio, `ebrozar.es` será la web de
  servicios con tienda online futura.
- **Monetización:** venta de la web de servicios como producto y su mantenimiento; la tienda llega
  después.
- **Condición:** la plantilla se extrae tras el cierre (G6); la tienda no retrasa ni sustituye la V1.
