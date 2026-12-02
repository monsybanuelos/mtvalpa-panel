# mtvalpa-panel

Panel principal en `index.html`.

## Tablero de unidades (Valpa / Zacatecas)

Micrositio nuevo en [`tablero/`](tablero/): arrastra las 5 unidades entre zonas. El estado se guarda en el servidor.

```bash
cd tablero && node server.js
```

Luego abre http://localhost:3847

## Recursos Humanos / Registro telefónico (Supabase)

En `index.html` (Admin > Recursos Humanos):

- **Tabla RH**: se guarda en Supabase (fila especial de `clientes`, teléfono `0000000010`) y en `localStorage`. Botón **Editar** (arriba y al final de cada fila) desbloquea las filas; **Terminar edición** / **Listo** guarda.
- **Registro telefónico**: tabla `public.rh_telefonos`. Crear la tabla ejecutando en el SQL Editor de Supabase el archivo [`supabase/migrations/20261202000000_rh_telefonos.sql`](supabase/migrations/20261202000000_rh_telefonos.sql). Mientras la tabla no exista, el panel guarda en modo respaldo en una fila de `clientes` (teléfono `0000000011`) y migra solo a la tabla cuando exista.
