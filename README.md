# Archivo genealógico

**Un árbol familiar privado, hecho para que participe toda la familia.** Corre en tu propia página, es gratis, no tiene publicidad y los datos quedan en tu base.

[**▶ Ver la demo**](https://vicentebohlealveal.github.io/archivo-genealogico/demo.html) · [Instalar](docs/INSTALAR.md) · [Metodología](docs/METODOLOGIA.md) · [Formato de los datos](docs/DATOS.md)

![Recorrido por el árbol, la ficha de una persona, el abanico, un viaje en barco animado y la cronología](imagenes/recorrido.gif)

> **Todas las personas de la demo son inventadas.** Este repositorio no contiene datos de ninguna familia real.

*A private, self-hosted family tree web app in Spanish, with an evidence-based research method. Demo data is fictional.*

## Por qué existe
Los servicios de genealogía cobran por mes y guardan los datos de tu familia en sus servidores. Además, suelen mostrar igual de seguro un dato probado que una suposición. Aquí el árbol es tuyo, solo entra quien tú invitas y **cada dato dice cuánto se sabe de él**.

## Qué trae

### Cada persona, con sus fuentes
Fechas, familia, notas, fotos y un nivel de evidencia, desde el acta original (**A**) hasta la hipótesis (**H**).

![Ficha de una persona junto a su familia en el árbol](imagenes/ficha.png)

### Los viajes de la familia
Un mapa animado muestra desde dónde salieron, en qué barco, cuánto tardaron y dónde llegaron.

![Mapa con la ruta de un viaje de Alemania a Chile](imagenes/migraciones.png)

### Varias formas de mirar el árbol
Por familia, ancestros, abanico, descendientes y grafo de parentescos. Todo se ordena desde la persona que está mirando.

| Abanico de ancestros | Cronología |
|---|---|
| ![Abanico de ancestros de cuatro generaciones](imagenes/abanico.png) | ![Cronología de nacimientos y matrimonios](imagenes/cronologia.png) |

### Seis temas
![El mismo árbol en seis temas de color](imagenes/temas.png)

### También en el celular
<img src="imagenes/celular.png" alt="El árbol y el mapa en un teléfono" width="480">

### Y además
- **Ingreso por invitación.** Quien no tiene acceso puede pedirlo; tú apruebas.
- **La familia propone, tú decides.** Nada entra al árbol sin revisión.
- **Vista simple** para quien no usa mucho el computador, y vista completa.
- **Escudos** con su fuente y con el aviso de si el parentesco está probado.
- **Cuaderno de investigación** con lo que falta por buscar.
- **Respaldo y copia sin conexión**, para no depender de nadie.

## Cómo funciona

```mermaid
flowchart LR
  F[Familiar] -->|propone datos o fotos| P[Pendientes]
  P --> A{Administrador}
  A -->|aprueba| T[Árbol]
  A -->|rechaza| X[Queda registrado]
  T -->|cada cambio| H[Historial]
  T --> F
```

La página es un solo archivo HTML, sin datos adentro. Los datos están en Supabase, protegidos con permisos por fila: sin invitación no se ve nada.

## Probarlo en tu computador
Descarga el repositorio (**Code → Download ZIP**), descomprímelo y abre `demo.html`. No hay que instalar nada.

## Usarlo con tu familia
1. Crea una base en Supabase y corre `base-de-datos/esquema.sql`.
2. Pega la dirección y la clave **pública** en `config.js`.
3. Sube `index.html` y `config.js` a Netlify o al hosting que uses.

El detalle está en [docs/INSTALAR.md](docs/INSTALAR.md).

## La metodología
| Nivel | Qué significa |
|---|---|
| **A** | Documento original leído |
| **B** | Dos fuentes independientes que coinciden |
| **C** | Genealogía publicada o índice |
| **D** | Tradición familiar |
| **H** | Hipótesis: falta la prueba |
| **X** | Las fuentes se contradicen |

Un apellido igual no prueba parentesco, las hipótesis se marcan y de las personas vivas se guarda lo mínimo. Las reglas completas están en [docs/METODOLOGIA.md](docs/METODOLOGIA.md).

## Qué hay en cada carpeta
| Archivo | Para qué sirve |
|---|---|
| `index.html` | La aplicación |
| `demo.html` | La misma aplicación con la familia inventada |
| `config.js` | La conexión a tu base |
| `ejemplo/` | Los datos de la familia inventada |
| `base-de-datos/` | Tablas, permisos, primeros datos e invitaciones |
| `docs/` | Instalación, metodología y formato de los datos |

## Limitaciones
- Está en español y pensado para Chile. Los pueblos del mapa y las fuentes se cambian en los datos.
- Todavía no importa ni exporta GEDCOM.
- Lo mantiene una persona: conviene guardar respaldos propios.

## Participar
Si encuentras un error o tienes una idea, abre un *issue*. **No publiques datos ni capturas de personas reales:** usa la familia de ejemplo.

## Créditos
Hecho por [Vicente Bohle Alveal](https://github.com/vicentebohlealveal). Mapa: Natural Earth (dominio público), por medio de world-atlas. Letras: Google Fonts. Base e ingreso: supabase-js.

## Licencia
[PolyForm Noncommercial 1.0.0](LICENSE). Puedes usarlo, cambiarlo y compartirlo gratis **para fines no comerciales**: tu familia, estudio, investigación u organizaciones sin fines de lucro. Al compartirlo, incluye la licencia y el aviso de autoría.

Para un uso comercial, abre un *issue* y lo conversamos. El código está a la vista, pero esta no es una licencia de código abierto según la definición de la OSI.
