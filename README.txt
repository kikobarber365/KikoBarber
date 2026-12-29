# KikoBarber — web de reservas

## Archivos
- `index.html`: página web adaptable a móviles.
- `supabase.sql`: funciones para consultar horas ocupadas y guardar reservas.

## 1) Conectar Supabase
En Supabase abre **Project Settings → API** (o **Data API**):
- Copia `Project URL`.
- Copia la clave `anon` / `publishable` (NUNCA la `service_role`).
Abre `index.html` y sustituye:
- `PEGA_AQUI_TU_SUPABASE_URL`
- `PEGA_AQUI_TU_CLAVE_ANON`

## 2) Ejecutar SQL
En Supabase → SQL Editor, ejecuta `supabase.sql`.
El SQL presupone que ya existe `public.reservas` con columnas `nombre`, `telefono`, `fecha`, `hora`, como en la función que mostraste. Añade `servicio` y un índice único fecha/hora. Si la tabla existente tiene tipos distintos, detente y comparte el error antes de cambiarla.

## 3) Publicar gratis en Vercel
Sube `index.html` y `supabase.sql` al repositorio GitHub `KikoBarber` (Add file → Upload files → Commit changes). En Vercel: Add New → Project → Import Git Repository → KikoBarber → Deploy. No necesitas configurar framework; deja los valores detectados o elige Other.

## Correo
Esta primera versión guarda reservas en Supabase, pero NO envía correos todavía. Para enviar avisos automáticamente hace falta configurar una función segura (por ejemplo Supabase Edge Function + proveedor de correo) y sus claves; no se deben poner claves privadas en `index.html`. El correo de destino indicado es kikobarber365@gmail.com.

## Antes de publicarla
Haz una reserva de prueba y confirma que aparece en Supabase. Comprueba también que el calendario no deja reservar sábados, domingos ni horas ocupadas.
