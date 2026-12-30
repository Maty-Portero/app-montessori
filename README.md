# Registro individual · Comunidad Infantil y Casa de Niños

La app es el archivo `index.html`. Con Supabase, todo lo que se carga (alumnos, registros y subáreas) queda guardado en la base.

## Puesta en marcha (una sola vez)

**1. Base de datos (Supabase → SQL Editor → New query → pegar → Run).** En este orden:
1. `supabase/schema.sql` (si todavía no lo corriste).
2. `supabase/update_1_archivado.sql`.
3. `supabase/seed_1_comunidad_infantil.sql`.
4. `supabase/seed_2_casa_de_ninos.sql`.

**2. Usuarios.** En Supabase → **Authentication → Users → Add user**: creá una cuenta (email y contraseña) por cada docente. Si aparece la opción de confirmar el usuario automáticamente, tildala.
Importante: en la configuración de acceso de Authentication (Sign In / Providers), **desactivá el registro abierto de usuarios nuevos** ("Allow new users to sign up"). Si no, cualquiera podría crearse una cuenta y ver los datos.

**3. Conexión.** Abrí `config.js` y pegá la URL del proyecto y la clave pública (Supabase → botón **Connect**). No uses la clave secreta.

**4. Probar.** Abrí `index.html` con doble clic, entrá con un usuario y cargá un alumno. Tiene que aparecer en Supabase → Table Editor → `students`.

**5. Pasar tus datos de antes.** En la versión anterior: Formato → Copia de seguridad → Generar copia. En esta: Formato → Importar copia (.json).

## Para usarlo desde varios dispositivos
Subí la carpeta a un hosting estático (por ejemplo Netlify o Cloudflare Pages). La clave pública es pensada para estar en la página: lo que protege los datos es el inicio de sesión y los permisos de la base.

## Archivos
- `index.html`: la app.
- `config.js`: URL y clave pública de Supabase.
- `supabase/`: tablas, actualización y carga de la plantilla.
- `CLAUDE.md`: contexto del proyecto, por si más adelante se quiere seguir con Claude Code.
