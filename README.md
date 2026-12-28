# Archivo genealógico

Un árbol familiar privado, en una página web, que toda la familia puede completar. Es gratis, sin publicidad, y los datos quedan en tu propia base.

*A private, self-hosted family tree web app (in Spanish) with an evidence-based research method. Demo data is fictional.*

> **Todas las personas de `ejemplo/` son inventadas.** Este repositorio no contiene datos de ninguna familia real. Si lo copias, no subas aquí los tuyos.

## Probarlo
Descarga el repositorio (**Code → Download ZIP**), descomprímelo y abre `demo.html`. No hay que instalar nada.

## Qué trae
- Árbol por familia, ancestros, abanico, descendientes y grafo de parentescos.
- Cronología, mapa animado de migraciones, escudos, fotos y estadísticas.
- Vista simple, para quien no usa mucho el computador, y vista completa.
- Ingreso solo por invitación. La familia propone datos y fotos; el administrador los aprueba.
- Cada dato con su fuente y su nivel de evidencia, de documento original a hipótesis.
- Copia sin conexión y respaldo descargable.

## Usarlo con tu familia
Sigue [docs/INSTALAR.md](docs/INSTALAR.md). Usa Supabase para los datos y Netlify, o cualquier hosting de archivos, para la página.

Antes de empezar a investigar, lee [docs/METODOLOGIA.md](docs/METODOLOGIA.md): explica cómo separar lo probado de lo supuesto y cómo cuidar a las personas vivas.

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La aplicación. No lleva datos: los lee de tu base después de ingresar. |
| `demo.html` | La misma aplicación con la familia inventada. |
| `config.js` | La dirección y la clave pública de tu base. |
| `ejemplo/` | La familia inventada, para ver el formato de los datos. |
| `base-de-datos/` | Tablas, permisos, primeros datos y función de invitaciones. |
| `docs/` | Instalación, metodología y formato de los datos. |

## Limitaciones
- Está en español y pensado para Chile: los pueblos del mapa y los archivos sugeridos se cambian en los datos.
- Todavía no importa ni exporta GEDCOM.

## Créditos
Mapa: Natural Earth (dominio público), por medio de world-atlas. Letras: Google Fonts. Base e ingreso: supabase-js.

## Licencia
[MIT](LICENSE): puedes usarlo, cambiarlo y compartirlo, manteniendo el aviso de autoría.
