# Registro individual del desarrollo (Comunidad Infantil y Casa de Niños)

## Quién usa esto
Docentes de un colegio Montessori (Argentina). La persona que trabaja conmigo no es desarrolladora:
explicá en español, con pasos simples, y avisá antes de borrar o sobrescribir algo. Son datos de niños.

## Qué es
App web de una sola página (`index.html`, sin build) parecida a Transparent Classroom.
- **Registrar**: por alumno, dos desplegables (Comunidad Infantil / Casa de Niños) con subáreas plegables y tablas de actividades.
  Cada actividad tiene Edad, P (presentado), R (repetido, varias fechas), L (logrado) y comentario.
- **Resumen**: dos desplegables por programa, con la lista de alumnos y, al abrir, lo logrado / en proceso / por presentar. Filtro por edad.
- **Formato**: edita la plantilla (áreas, subáreas, actividades, edades), carga las plantillas completas y hace copias de seguridad (JSON).

## Modelo de datos (en memoria, objeto `S`)
- `S.tpl.subareas[]` = `{area, name, note?, items:[{id, name, detail, age}]}`.
  Programa: es Casa de Niños si `area` empieza con `CASA DE NIÑOS`; si no, Comunidad Infantil (`pgOf`).
- `S.students[]` = `{id, name, birth, rec:{[itemId]:{p:'YYYY-MM-DD', r:['YYYY-MM-DD',...], l:'YYYY-MM-DD', c:'comentario'}}}`.
- Plantillas completas embebidas: `DEF` (Comunidad Infantil) y `CN` (Casa de Niños).
- `ageNum()` saca el número de textos como `1,2-1,4 a`; "Al entrar" no filtra.

## Guardado
- Si `config.js` tiene la URL y la clave pública de Supabase, la app pide login (Supabase Auth) y guarda en las tablas `sections`, `items`, `students` y `records` (ver `supabase/`).
  Si no, funciona en modo local (`localStorage`).
- Funciones clave en `index.html`: `loadAll`, `syncTpl` (plantilla; lo que se quita se **archiva**, no se borra), `saveStudent` (guarda solo los registros modificados, marcados en `dirty`), `onSession`, `boot`.
- Los registros se guardan por alumno y actividad (`records`, clave `student_id + item_id`).

## Pendiente / ideas
1. Publicar en un hosting estático (Netlify o Cloudflare Pages) y probar desde el celular.
2. Afinar permisos (hoy cualquier docente con sesión ve a todos los alumnos): por sala o por rol.
3. Asignar cada alumno a un programa (Comunidad Infantil o Casa de Niños) para mostrarlo solo donde corresponde.
4. Actualización en tiempo real entre docentes (hoy hay botón “Actualizar”).
5. Exportar el resumen de un alumno a PDF.

## Reglas
- Nunca poner claves secretas (`service_role`) en el código ni en el repositorio. Solo la clave pública (publishable/anon).
- No borrar datos de alumnos sin confirmación explícita.
- Mantener el estilo: paleta natural (lino, salvia, marrón madera), tipografía Century Gothic con Questrial de respaldo, tema claro, responsive.
- Textos de la interfaz en español rioplatense. Usar ’ y “ ” como comillas tipográficas en textos visibles.
