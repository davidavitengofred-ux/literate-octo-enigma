# 📌 Continuar mañana - Página web de servicios

## Dónde estamos (Punto 1 completado)
Se creó la estructura base de la página sencilla en:
`C:\Users\David\.pi\piwork\pagina web servicios\proyecto\`

Archivos listos:
- `index.html` — Página única con ubicación, servicios, foto del comercio, WhatsApp y contacto
- `styles.css` — Estilos ligeros para carga rápida en zona rural
- `README.md` — Documentación del proyecto
- `fotos/` — Carpeta vacía (pendiente: tu foto del comercio)

## Qué hacer mañana al abrir Pi

### Paso 1: Leer memoria
```
C:\Users\David\.pi\piwork\memoria\INDICE_MEMORIA.txt
C:\Users\David\.pi\piwork\memoria\README_MEMORIA.txt
```

### Paso 2: Leer el brief del proyecto
```
C:\Users\David\.pi\piwork\pagina web servicios\IDEAS_Y_BRIEF.md
```

### Paso 3: Comprobar entorno (Git y ssh-agent)
Desde Git Bash:
```bash
git --version
ssh-add -l
```
Si no hay claves cargadas:
```bash
eval $(ssh-agent -s)
ssh-add ~/.ssh/id_ed25519
```

### Paso 4: Revisar skills activas en Pi antes de crear nada
Lista las skills disponibles y busca primero en:
```
C:\Users\David\agents\plugins\
```

### Paso 5: Siguientes tareas pendientes (orden sugerido)
1. Añadir tu foto real en `proyecto/fotos/comercio-morata.jpg`
2. Reemplazar teléfonos y enlace WhatsApp por los tuyos en `index.html`
3. Definir nombre comercial final
4. Integrar skill de SEO local (`seo-technical-optimization`) para "Morata de Jalón reparación motosierras"
5. Configurar calendario de citas
6. Conectar el dominio comprado

## Regla de oro
Antes de crear cualquier skill, agente o código nuevo, buscar primero si ya existe en `C:\Users\David\agents\plugins/`. Solo si no existe, se crea nuevo.

---
Entorno listo. Nada se inicia solo al arrancar Windows; todo se activa cuando tú abres Pi y ejecutas la comprobación de sesión.