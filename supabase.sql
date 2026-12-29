-- KikoBarber: SQL de reservas. Ejecutar en Supabase > SQL Editor.
-- Compatible con una tabla public.reservas que ya tenga nombre, telefono, fecha y hora.
-- Añade servicio si no existe y garantiza una sola reserva por fecha/hora.

alter table public.reservas add column if not exists servicio text;

create unique index if not exists reservas_fecha_hora_unica
on public.reservas (fecha, hora);

create or replace function public.horas_ocupadas(p_fecha date)
returns table (hora time)
language sql
security definer
set search_path = public
as $$
  select r.hora::time
  from public.reservas r
  where r.fecha = p_fecha
  order by r.hora;
$$;

create or replace function public.crear_reserva(
  p_nombre text,
  p_telefono text,
  p_fecha date,
  p_hora time,
  p_servicio text
)
returns boolean
language plpgsql
security definer
set search_path = public
as $$
declare
  inserted_count integer;
begin
  if trim(coalesce(p_nombre,'')) = '' or trim(coalesce(p_telefono,'')) = '' then
    raise exception 'Nombre y teléfono son obligatorios';
  end if;
  if extract(isodow from p_fecha) not between 1 and 5
     or p_hora < time '15:30' or p_hora >= time '20:00'
     or (extract(minute from p_hora)::integer not in (0,30)) then
    raise exception 'Día u hora fuera del horario';
  end if;

  insert into public.reservas (nombre, telefono, fecha, hora, servicio)
  values (trim(p_nombre), trim(p_telefono), p_fecha, p_hora, trim(p_servicio))
  on conflict (fecha, hora) do nothing;

  get diagnostics inserted_count = row_count;
  return inserted_count = 1;
end;
$$;

revoke all on function public.horas_ocupadas(date) from public;
revoke all on function public.crear_reserva(text,text,date,time,text) from public;
grant execute on function public.horas_ocupadas(date) to anon, authenticated;
grant execute on function public.crear_reserva(text,text,date,time,text) to anon, authenticated;
