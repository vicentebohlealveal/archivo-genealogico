-- Crea el árbol con una sola persona: tú. Cambia nombre, apellidos y sexo (M o F).
-- El identificador P001 debe ser el mismo que pusiste en «members».
insert into public.archive(id, stamp, data) values (1, 'v1', $datos$
{
 "db": {
  "people": [
   {
    "id": "P001",
    "given": "TU NOMBRE",
    "sur": "TUS APELLIDOS",
    "sex": "M",
    "ev": "D",
    "src": [
     "E1"
    ]
   }
  ],
  "marr": [],
  "links": []
 },
 "DOCS": {},
 "stamp": "v1",
 "LUGARES": {},
 "ROUTES": [],
 "ESCUDOS": [],
 "SOURCES": {
  "E1": {
   "t": "Conocimiento familiar",
   "lvl": "D",
   "d": "Lo que cuenta la familia."
  }
 },
 "UNDATED": [],
 "ARCHIVES": [],
 "FOUND_DOCS": [],
 "CORRECTIONS": [],
 "EXTRA_EVENTS": [],
 "DEFAULT_TODOS": []
}
$datos$::jsonb);
