-- Actualización 1: permite "archivar" subáreas y actividades en lugar de borrarlas,
-- así nunca se pierden los registros de los alumnos. Ejecutar una vez en el SQL Editor.
-- Se puede ejecutar más de una vez sin problema.
alter table public.sections add column if not exists archived boolean not null default false;
alter table public.items    add column if not exists archived boolean not null default false;
