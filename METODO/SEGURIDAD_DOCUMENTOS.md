# Seguridad y control de documentos

> Reglas desde el primer día. Detalle de permisos por acción; los niveles generales están en
> [`METODO_DE_TRABAJO.md` §11](METODO_DE_TRABAJO.md#11-niveles-de-autonomía).

## 1. Qué puede hacer la IA con los documentos

| Acción | Permiso |
|---|---|
| Leer documentación | Permitido |
| Investigar y consultar fuentes | Permitido |
| Preparar borradores | Permitido |
| Modificar archivos de trabajo | Permitido **dentro del encargo** |
| Proponer cambios oficiales | Permitido |
| Aprobar sus propios cambios | **Prohibido** |
| Borrar documentación oficial | Autorización expresa |
| Comprar, contratar o enviar comunicaciones | Autorización expresa |

La última fila y la de borrado son **rojo**: ni siquiera una propuesta las ejecuta.

## 2. Documentos oficiales con versiones recuperables

Son oficiales: `AGENTS.md`, `METODO/`, los `00`–`05` y los registros de cada proyecto.

- Todo cambio pasa por **git**: se puede recuperar cualquier versión.
- Antes de cada gate se guarda un **ZIP** en `RESPALDOS/`.
- Una modificación grande se propone primero; no se sobrescribe el documento y se reza.

## 3. Propuestas con antes y después

Toda propuesta que modifique un documento oficial muestra:

1. **Contenido anterior** (el fragmento exacto).
2. **Contenido nuevo**.
3. **Motivo** del cambio.
4. **Qué se pierde** o qué riesgo introduce.

Sin esas cuatro cosas no es una propuesta: es una intención.

## 4. Los registros no se reescriben

- `03_REGISTRO_DECISIONES.md` es append-only: una decisión equivocada **no se borra**; se marca
  `Sustituida por D-###`.
- Lo mismo con incidencias y pruebas.
- Corregir el historial para que cuadre es una falta grave: destruye la trazabilidad.

## 5. Archivos sensibles

Se consideran sensibles: datos personales de clientes, credenciales, accesos al dominio o al
hosting, precios internos y cualquier documento marcado como privado.

- No se suben a plataformas externas (chats, NotebookLM, LM Studio, etc.) sin autorización expresa.
- No se pegan en capturas ni en mensajes.
- Si hace falta trabajar con ellos, se usan localmente y se comparte solo lo imprescindible.

## 6. Nube y copias

- Sincronizar con la nube **no** sustituye a una copia independiente: un borrado se propaga.
- La red de seguridad son **git + ZIP versionados**, no la carpeta sincronizada.
- Las copias se verifican abriendo al menos una al mes.
