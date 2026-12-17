# Mis finanzas

App personal (PWA) para anotar ingresos, gastos y ahorro en pesos. Se instala en el iPhone desde Safari con "Agregar a pantalla de inicio".

- `index.html`: la app.
- `config.js`: URL y clave pública (publishable) de Supabase. Los datos están protegidos por RLS: cada usuario solo ve los suyos.
- `supabase.sql`: crea la tabla `docs` con su regla de seguridad.
- `sw.js` y `manifest.json`: para instalarla y que abra sin internet.
