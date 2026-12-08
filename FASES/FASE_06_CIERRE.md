# Fase 6 · Cierre y mantenimiento

> **Objetivo:** Documentación final, copias de seguridad, instrucciones de uso y mantenimiento.
> **Gate:** G6 · Proyecto terminado
> **Entrada:** G5 aceptado + entregable validado en producción
> **Salida:** Paquete final versionado + `MANTENIMIENTO.md` + backup verificado

---

## 1. Qué se hace

- Publicación final en entorno definitivo (dominio, servidor, store, etc.).
- Verificación post-publicación (humo: URL responde, HTTPS, funcionalidades clave).
- Generar **copia de seguridad completa** (código, docs, assets, BD si aplica) → ZIP + commit tag.
- Redactar `MANTENIMIENTO.md`: cómo actualizar, contactos, credenciales (referenciadas, no expuestas), calendario de revisiones.
- Archivar proyecto: mover a `RESPALDOS/` o repositorio de archivo.
- Cerrar incidencias pendientes (WONTFIX o migrar a backlog de mantenimiento).
- Retrospectiva breve: qué funcionó, qué mejorar para próximo proyecto.

---

## 2. Entregables

| Archivo | Estado |
|---------|--------|
| `MANTENIMIENTO.md` | Aprobado |
| Backup verificado (ZIP + tag git `v1.0-<proyecto>`) | Confirmado restaurable |
| `01_ESTADO_ACTUAL.md` | Proyecto cerrado |
| `03_REGISTRO_DECISIONES.md` | D-XXX finales |
| `04_REGISTRO_INCIDENCIAS.md` | Todas cerradas o migradas |
| `05_REGISTRO_PRUEBAS.md` | Cerrado |
| `HISTORIAL_SESIONES.md` | Completado |

---

## 3. Criterios de aprobación (G6)

- [ ] Publicado y verificado en entorno real (humo PASS).
- [ ] Backup generado, verificado (restauración de prueba) y guardado en 2 ubicaciones.
- [ ] `MANTENIMIENTO.md` completo y claro para terceros.
- [ ] Incidencias: 0 abiertas sin decisión (todas RESUELTA / WONTFIX / MIGRADA).
- [ ] Retrospectiva registrada.
- [ ] David dice **"proyecto terminado"** → G6 registrada.

---

## 4. Tareas típicas

| ID | Tarea | Rol |
|----|-------|-----|
| T-601 | Publicación final + verificación humo | Desarrollador |
| T-602 | Backup completo + verificación de restauración | Documentalista |
| T-603 | Redacción `MANTENIMIENTO.md` | Documentalista |
| T-604 | Cierre/migración de incidencias | Documentalista + Coordinador |
| T-605 | Retrospectiva + lecciones aprendidas | Coordinador + David |
| T-606 | Archivado y solicitud G6 | Coordinador |

---

## 5. Estructura `MANTENIMIENTO.md` (mínima)

```markdown
# Mantenimiento — [PROYECTO]

## 1. Qué hay que vigilar
- [Renovación dominio / hosting / certificados]
- [Actualizaciones de seguridad / dependencias]
- [Revisiones de contenido / SEO]

## 2. Cómo actualizar
- [Pasos para cambiar textos, imágenes, servicios]
- [Cómo hacer deploy]
- [Rollback si algo falla]

## 3. Credenciales y accesos (referencias)
- Dominio: [Registrador / Panel]
- Hosting: [Proveedor / Panel]
- Repositorio: [GitHub URL]
- Claves: [Ubicación segura / Gestor de contraseñas]

## 4. Contactos
- Técnico: [Nombre / Canal]
- Titular: David

## 5. Calendario
- [Mensual / Trimestral / Anual] — [Qué revisar]
```

---

## 6. Registro

| Fecha | Evento | Detalle |
|-------|--------|---------|
| [YYYY-MM-DD] | Fase iniciada | G5 aceptado |
| [YYYY-MM-DD] | Backup verificado | Restauración OK |
| [YYYY-MM-DD] | G6 solicitado | Todo listo |
| [YYYY-MM-DD] | G6 aprobado | **Proyecto terminado** |