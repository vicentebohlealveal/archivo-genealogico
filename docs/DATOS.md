# Formato de los datos

Todo el árbol es un solo JSON, guardado en la tabla `archive`. Mira `ejemplo/familia.json`.

| Parte | Contenido |
|---|---|
| `db.people` | Personas |
| `db.marr` | Uniones: `a`, `b`, fecha `d`, año `y`, lugar `pl`, `note` |
| `SOURCES` | Fuentes, con su nivel `lvl` |
| `ROUTES` | Viajes del mapa: `stops` (paradas), `steps` (relato), `sea` (puntos por mar), `people` |
| `LUGARES` | Lugares del mapa: `{"Nombre":{"g":[latitud, longitud]}}` |
| `ESCUDOS` | Escudos en SVG, con su fuente y si el parentesco está probado |
| `DEFAULT_TODOS` | Tareas: `[familia, tarea, 1 si es prioridad]` |
| `CORRECTIONS` | Errores corregidos: `[familia, explicación]` |

**Persona:** `id` (P001…), `given` (nombres), `sur` (apellidos), `sex`, `b`/`by`/`bp` (fecha, año y lugar de nacimiento), `d`/`dy`/`dp` (lo mismo de la muerte), `dead`, `f` y `m` (id del papá y la mamá), `occ` (oficio), `notes`, `warn` (advertencia), `ev` (nivel de evidencia), `src` (fuentes), `hypP` (papás por hipótesis).

Los `id` no se reutilizan, aunque se borre a la persona.
