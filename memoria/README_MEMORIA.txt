SISTEMA DE MEMORIA PERSISTENTE - PI
====================================

Ubicación: C:\Users\David\.pi\piwork\charlas

PROPÓSITO
---------
Guardar todas las conversaciones y acuerdos de trabajo para que, al iniciar
una nueva sesión con Pi, pueda leerse todo el historial y retomar donde se
quedó.

ESTRUCTURA DE ARCHIVOS
----------------------
- INDICE_MEMORIA.txt   : Resumen consolidado de ideas principales, pendientes
                         y estado actual del entorno de trabajo.
- charla_YYYYMMDD.txt  : Una por cada sesión/conversación (formato texto plano).
- notas_*.txt          : Notas sueltas, recordatorios, tareas a medias.

FLUJO DE TRABAJO PROPUESTO
--------------------------
1. Al iniciar sesión: Pi lee todos los archivos .txt en esta carpeta.
2. Extrae: idea principal, tareas pendientes, recordatorios diferidos
   (ej. "revisar en 15 días"), proyectos en curso y acuerdos tomados.
3. Durante la conversación: se va anotando lo importante.
4. Al cerrar sesión: se guarda un nuevo archivo charla_YYYYMMDD.txt con el
   resumen de lo hablado y se actualiza INDICE_MEMORIA.txt.

EJEMPLO DE ENTRADA EN ÍNDICE
----------------------------
[2024-12-03] Entorno de trabajo base: C:\Users\David\.pi\piwork
           Carpeta de charlas creada.
           Objetivo: memoria persistente entre sesiones de Pi.
           Pendiente: evaluar skill de memoria tipo Hermes para pi.dev.

NOTA
----
Este es un sistema manual basado en archivos de texto. Pi no puede modificar
su propio comportamiento de arranque ni instalar skills automáticamente; la
consistencia depende de guardar y leer estos archivos en cada sesión.
