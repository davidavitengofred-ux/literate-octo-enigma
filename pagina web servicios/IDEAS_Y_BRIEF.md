# 📋 Brief y notas del proyecto: Página web de servicios de reparación

> Sesión creada en: `C:/Users/David/.pi/piwork/pagina web servicios`
> Flujo de trabajo: revisar siempre `C:/Users/David/agents/plugins/` antes de crear nada nuevo.

---

## 1. Resumen del negocio

**Tipo de negocio:** Reparación y mantenimiento de mini máquinas con motor de gasolina de 2 tiempos.

**Máquinas que se reparan:**
- Motosierras
- Desbrozadores
- Motocultores
- Maquinaria de limpieza de campos
- Maquinaria para tala de árboles y recogida de leña
- Cualquier máquina relacionada con tener en orden los montes

**Ubicación física:** Morata de Jalón
- 20 minutos en coche de Calatayud por la autovía
- 50 minutos de Zaragoza (excluyendo Zaragoza ciudad)
- Radio de acción: hasta unos 100 km a la redonda

---

## 2. Problema de negocio (por qué hacemos esto)

Hay una empresa en Calatayud llamada **Motos Juan** que hace reparaciones y mantenimiento de estas máquinas. El dueño se jubila en **un mes** y ya no trabajará más.

**Resultado:** se queda una cartera de clientes sin servicio en la zona rural.

**Situación actual de los clientes:**
- Muchos buscan en Internet "reparaciones venta máquinas"
- Cuando llegan al sitio, solo venden piezas o te dicen que las compres en Amazon y te las cambies tú
- No hay quien haga el mantenimiento de verdad

**Modelo del anterior dueño (Motos Juan):**
- Revisión anual muy barata (dinero rápido, poco margen por máquina, unos 15 minutos de trabajo)
- Piezas económicas: bujía unos 8 €, cadena unos 15 €, en el peor caso (cilindro, despiece) puede llegar a 50 €
- La máquina rara vez supera ese gasto

**Oportunidad:** captar esa cartera de clientes que se va a quedar huérfana y que no quiere ir a Zaragoza ni depender de Internet apenas.

---

## 3. Contexto local (zona rural)

- Es una zona rural de pueblo.
- Internet ha llegado a cuentagotas.
- El boca a boca funciona muy bien.
- La gente se conoce y confía en la proximidad física.
- Necesitamos una presencia web que transmita confianza, cercanía y ubicación real.

---

## 4. Objetivo de la página web

Una **página sencilla, rápida y directa** a los interesados. Que cuando alguien se desespere porque no encuentra quién le mantenga la máquina, encuentre esta web, vea una ubicación cercana y se ponga en contacto.

No buscamos algo complejo ni lento. Queremos algo que funcione como tarjeta de presentación digital + canal de contacto.

---

## 5. Funcionalidades requeridas

| Funcionalidad | Descripción |
|---------------|-------------|
| **Página principal sencilla** | Carga rápida, información directa, sin florituras. |
| **Ubicación física** | Dirección de Morata de Jalón para que la gente sepa dónde estamos. |
| **Foto del comercio / anterior dueño** | Tenemos una foto del local del hombre jubilado para que la gente reconozca el sitio ("este era el lugar"). |
| **Botón de WhatsApp** | Contacto directo por WhatsApp. |
| **Enlace directo a chat** | Chat web o redirección a mensajería. |
| **Calendario de citas** | Para que el cliente reserve hora y traiga la máquina. |
| **Formulario o datos de contacto** | Teléfono, email, dirección, horarios. |
| **Lista de servicios** | Reparación de motosierras, desbrozadores, motocultores, mantenimiento anual, cambio de bujías, cadenas, cilindros, despiece. |

---

## 6. Contenido ya disponible

- Foto del comercio/local del anterior dueño (en el ordenador del usuario).
- Conocimiento del negocio, precios aproximados y tipos de reparación.
- Ubicación exacta en Morata de Jalón.

---

## 7. Estado actual (Punto 1 completado)

Se ha creado la estructura base de la página sencilla en:
`C:/Users/David/.pi/piwork/pagina web servicios/proyecto/`

Archivos creados:
- `index.html` — Página única, directa, con ubicación, servicios, foto del comercio, WhatsApp y contacto.
- `styles.css` — Estilos simples y rápidos, sin frameworks pesados (carga rápida en zona rural).
- `README.md` — Documentación del proyecto y pendientes.
- `fotos/` — Carpeta vacía para la foto del comercio.

Skills integradas de `C:/Users/David/agents/plugins/`:
- `brand-landingpage__brand-landingpage`
- `ui-design__responsive-design`
- `ui-design__visual-design-foundations`
- `ui-design__interaction-design`
- `accessibility-compliance__wcag-audit-patterns`
- `developer-essentials__git-advanced-workflows`
- `developer-essentials__code-review-excellence`

Pendientes inmediatos:
1. Añadir la foto real del comercio en `fotos/comercio-morata.jpg`
2. Reemplazar teléfonos y enlace WhatsApp con datos reales
3. Definir nombre comercial final
4. Configurar calendario de citas
5. Conectar dominio comprado

Punto 2: SEO local y contenidos (pendiente).

---

## 8. Reglas de trabajo acordadas

- Nada se inicia solo al arrancar Windows.
- Al iniciar sesión de Pi: revisar Git, ssh-agent, skills activas en Pi, y la carpeta `agents/plugins/`.
- Antes de crear cualquier cosa, buscar si ya existe una skill en `agents/plugins/` que sirva.
- Si no existe, crear nueva skill bajo `plugins/` y luego instalar en Pi.
- Guardar ideas y progreso en este archivo (`IDEAS_Y_BRIEF.md`) para continuar en futuras sesiones.
