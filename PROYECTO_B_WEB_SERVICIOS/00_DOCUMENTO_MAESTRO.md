# 00_DOCUMENTO_MAESTRO — Proyecto B

## Identidad

Nombre: Web de servicios de reparación de máquinas agrícolas  
Propietario: davidavitengofred-ux  
Carpeta: `C:\Users\David\.opencode\opencodeworkplace\PROYECTO_B_WEB_SERVICIOS`  
Repositorio: `https://github.com/davidavitengofred-ux/literate-octo-enigma.git` (rama `main`)

## Fuentes de información

| Fuente | Ruta | Estado |
|--------|------|--------|
| **Brief de Pi** | `.pi\piwork\pagina web servicios\IDEAS_Y_BRIEF.md` | Activo, coherente |
| **Resumen sesión anterior** | `D:\IA\proyectos con IA\ecommerce-kit\resumenes\resumen-pagina-servicios-ebrozar.md` | Abandonado (proyecto Astro ya no existe), pero aporta datos útiles |
| **Código Pi** | `.pi\piwork\pagina web servicios\proyecto\` | Versión HTML+CSS de Pi |
| **Código oficial** | `PROYECTO_B_WEB_SERVICIOS/` (aquí) | Por crear |

**Nota:** Pi y OpenCode NO están sincronizados. Cada uno guarda lo suyo en su carpeta. El código oficial vive aquí.

## Objetivo principal

Crear una web sencilla, rápida y directa para un negocio de reparación de máquinas agrícolas en Morata de Jalón, que funcione como tarjeta de presentación digital + canal de contacto (WhatsApp, teléfono, citas).

## Problema de negocio

- Empresa "Motos Juan" (Calatayud) se jubila → cartera de clientes huérfanos.
- No hay quien haga mantenimiento real de máquinas 2 tiempos en la zona.
- Los clientes buscan en Internet pero no encuentran servicio cercano de confianza.
- Zona rural: boca a boca, proximidad física, Internet a cuentagotas.

## Alcance

### Incluido (web base)
- Página única, carga rápida, sin frameworks pesados.
- Ubicación física: Morata de Jalón.
- Foto del comercio (local del anterior dueño).
- Botón de WhatsApp y enlace a chat.
- Lista de servicios (reparación, mantenimiento, piezas).
- Datos de contacto: teléfono, email, dirección, horarios.
- Calendario de citas.

### Futuro (extras, cuando la web base funcione)
- Tienda online.
- SEO local y contenidos.
- Plantilla reutilizable para otros negocios de la zona.
- Monetización.

### Fuera de alcance (por ahora)
- Bases de datos complejas.
- Sistemas de pago.
- Plataformas de agentes pesadas.
- Programación avanzada.

## Contenido disponible

- Foto del comercio/local del anterior dueño (en el ordenador del usuario).
- Conocimiento del negocio, precios aproximados y tipos de reparación.
- Ubicación exacta en Morata de Jalón.
- Dominio comprado: `ebrozar.es` (DonDominio, 5 años, 34,75 €).

## Datos del negocio

| Campo | Valor |
|-------|-------|
| **Tipo** | Reparación y mantenimiento de máquinas 2 tiempos |
| **Máquinas** | Motosierras, desbrozadores, motocultores, maquinaria de limpieza de campos, tala de árboles, recogida de leña |
| **Ubicación** | Morata de Jalón |
| **Radio de acción** | ~100 km a la redonda |
| **Distancias** | 20 min de Calatayud, 50 min de Zaragoza |
| **Oportunidad** | Cartera de "Motos Juan" huérfana (dueño se jubila) |
| **NO hace** | Motos, venta online, pagos web, carrito |
| **Venta presencial** | Consumibles (cadena, hilo, filtro, bujía) solo si traen máquina a reparar |
| **Nombre comercial** | **Ebrozar** (confirmado) |

## Presupuesto (del resumen anterior)

| Concepto | Año 1 | Año 2+ |
|----------|-------|--------|
| Dominio .es (5 años DonDominio) | 34,75 € | 6,95 €/año |
| Alojamiento (Netlify/Vercel) | 0 € | 0 € |
| Correo electrónico (Zoho Mail gratuito) | 0 € | 0 € |
| Formularios (Formspree gratis) | 0 € | 0 € |
| **Total** | **~35 €** | **~7 €/año** |

## Legal (del resumen anterior)

- Checkbox "Acepto política de privacidad" obligatorio en formulario.
- `/politica-privacidad` (RGPD/LOPD-GDD), `/aviso-legal` (LSSI-CE Art. 10), `/cookies` (solo técnicas).
- Sin Aviso Legal completo (no hay actividad económica online ni anuncios).

## Modelo de negocio

**Lead gen:** web → Tel/WhatsApp/Formulario → traer máquina al taller.

## Nota del propietario

> *"Web que parece taller de verdad, no plantilla. Contacto real primero. Tienda después."*

## Criterios de éxito

1. La web carga en menos de 3 segundos en conexión lenta.
2. Un desconocido puede encontrar el negocio, ver dónde está y contactar por WhatsApp en menos de 30 segundos.
3. La web está publicada en `ebrozar.es` y funciona en móvil y escritorio.
4. El calendario de citas permite reservar hora sin llamar.
5. Cualquier IA puede retomar el proyecto sin explicación previa.

## Arquitectura (referencia al sistema principal)

Este proyecto usa el sistema de trabajo del Proyecto A:
- Protocolo: `PROTOCOLO_MAESTRO_DE_TRABAJO_IA.md`
- Metodología: 7 fases con stage gates
- Autonomía: verde/ámbar/rojo
- Cierre de sesión: informe de 6 preguntas
