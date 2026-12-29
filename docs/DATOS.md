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
| `APELLIDOS` | Significado de cada apellido: `s` (apellido), `o` (origen), `m` (explicación), `lv` (`f` con fuente, `s` sentido conocido, `d` en duda), `f` y `u` (fuente y enlace) |
| `LINEAS` | Ids de las personas para las que se calcula qué tan segura es su línea. Quien mira va siempre primero |
| `CARGAS` | Total de personas después de cada carga, para el gráfico del Estudio |
| `DEFAULT_TODOS` | Tareas: `[familia, tarea, 1 si es prioridad]` |
| `CORRECTIONS` | Errores corregidos: `[familia, explicación]` |

**Persona:** `id` (P001…), `given` (nombres), `sur` (apellidos), `sex`, `b`/`by`/`bp` (fecha, año y lugar de nacimiento), `d`/`dy`/`dp` (lo mismo de la muerte), `dead`, `f` y `m` (id del papá y la mamá), `occ` (oficio), `notes`, `warn` (advertencia), `ev` (nivel de evidencia), `src` (fuentes), `hypP` (papás por hipótesis).

Los `id` no se reutilizan, aunque se borre a la persona.

**Escudo:** `id`, `fam` (apellido), `st` (`apellido`, `lugar` o `creado`), `t` (título), `bl` (descripción heráldica), `n` (explicación), `f` y `u` (fuente y enlace), `pal` (tres esmaltes para los adornos, por ejemplo `azur,oro,plata`), `svg` (dibujo de 200 × 242) y, si quieres, `es`, que elige los adornos:

| En `es` | Opciones |
|---|---|
| `f`, forma | `h` alemana, `e` española, `f` francesa, `s` suiza, `t` de justa, `i` italiana, `o` ovalada, `n` inglesa |
| `y`, yelmo | `1` a `5`; `0` pone una corona |
| `m`, alrededor | `1` a `4` lambrequines, `5` manto, `l` laurel, `r` roble, `t` trigo, `o` olivo, `p` pino |
| `c`, cimera | `1` a `6`, `gorro`, `corona` o `mural` |
| `i`, `ic` | Una figura propia en SVG y su color: `a`, `b`, `c`, `v` o `s1` |

Mira los cuatro escudos de `ejemplo/familia.json`.
