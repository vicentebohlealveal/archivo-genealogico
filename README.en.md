# Archivo genealógico

[Español](README.md) · **English**

**A private family tree the whole family can build together.** It runs on your own site, it's free for noncommercial use, it has no ads, and the data stays in your own database.

[**▶ Live demo**](https://vicentebohlealveal.github.io/archivo-genealogico/demo.html) · [Research method](docs/METHODOLOGY.md) · [Setup guide (Spanish)](docs/INSTALAR.md) · [Data format (Spanish)](docs/DATOS.md)

![Tour of the tree, a person's profile, the fan chart, an animated sea voyage and the timeline](imagenes/recorrido.gif)

> **Everyone in the demo is fictional.** This repository contains no data from any real family.
>
> **The app interface is in Spanish.** It was built with Chilean families in mind.

## Why it exists
Most genealogy services charge a monthly fee and keep your family's data on their servers. They also tend to show a proven fact and a guess with the same confidence. Here the tree is yours, only the people you invite can get in, and **every fact says how well it is known**.

## Features

### People, with their sources
Dates, relatives, notes, photos and an evidence level, from an original record (**A**) to a hypothesis (**H**).

![A person's profile next to their family in the tree](imagenes/ficha.png)

### The family's journeys
An animated map shows where they left from, which ship they took, how long it took and where they landed.

![Map showing a voyage from Germany to Chile](imagenes/migraciones.png)

### Several ways to view the tree
By family, ancestors, fan chart, descendants and relationship graph. Everything is arranged around the person who is viewing it.

| Fan chart | Timeline |
|---|---|
| ![Fan chart with four generations of ancestors](imagenes/abanico.png) | ![Timeline of births and marriages](imagenes/cronologia.png) |

### Coats of arms and surnames
Every coat of arms opens with its meaning, and a guide teaches how to read them. Another section says what each surname means and how certain that is.

![Invented coats of arms for four sample families](imagenes/escudos.png)

### How solid each line is
A line is worth as much as its weakest link. Each ancestor's profile shows one colour per link and what is left to prove.

![A profile showing how solid the line is, with one link to prove](imagenes/seguridad.png)

### A study that calculates itself
Surnames, repeated names, how long a generation lasted, who holds the families together, the oldest person in each one and where each line stops.

![Surname chart of the sample family](imagenes/estudio.png)

### Six themes
![The same tree in six color themes](imagenes/temas.png)

### Works on phones
<img src="imagenes/celular.png" alt="The tree and the map on a phone" width="480">

### Also included
- **Invitation-only access.** Anyone without access can request it, and you approve.
- **Relatives propose, you decide.** Nothing enters the tree without review.
- **Simple view** for less technical relatives, plus a full view.
- **"Everyone" view**: one dot per person, to look at thousands without getting lost.
- **Research notebook** listing what is still missing.
- **Backups and an offline copy**, so you don't depend on anyone.

## How it works

```mermaid
flowchart LR
  F[Relative] -->|proposes facts or photos| P[Pending]
  P --> A{Administrator}
  A -->|approves| T[Tree]
  A -->|rejects| X[Kept on record]
  T -->|every change| H[History]
  T --> F
```

The page is a single HTML file with no family data inside. The data lives in Supabase, protected by row-level security: without an invitation, nothing is visible.

## Try it on your computer
Download the repository (**Code → Download ZIP**), unzip it and open `demo.html`. There is nothing to install.

## Use it with your family
1. Create a Supabase project and run `base-de-datos/esquema.sql`.
2. Put the project URL and the **public** key in `config.js`. Never use the `secret` or `service_role` key.
3. Upload `index.html` and `config.js` to Netlify or any static host.

The full steps are in [docs/INSTALAR.md](docs/INSTALAR.md) (Spanish).

## The research method
How to search, how to decide whether two records are the same person, how to add new people and how to start a family from scratch: [**docs/METHODOLOGY.md**](docs/METHODOLOGY.md). It also includes a ready-made text for asking an AI assistant for help.

| Level | Meaning |
|---|---|
| **A** | Original record, read directly |
| **B** | Two independent sources that agree |
| **C** | Published genealogy or an index |
| **D** | Family tradition |
| **H** | Hypothesis: proof is missing |
| **X** | The sources contradict each other |

A shared surname does not prove kinship, hypotheses are labeled, and as little as possible is stored about living people. See the full rules in [docs/METHODOLOGY.md](docs/METHODOLOGY.md).

## What's in the repository
| Path | Purpose |
|---|---|
| `index.html` | The app |
| `demo.html` | The same app with the fictional family |
| `config.js` | Connection to your database |
| `ejemplo/` | Data for the fictional family |
| `base-de-datos/` | Tables, permissions, first record and invitations |
| `docs/` | Setup, research method and data format |

## Limitations
- The interface is in Spanish and designed for Chile. Map places and sources can be changed in the data.
- It does not import or export GEDCOM yet.
- It is maintained by one person, so keep your own backups.

## Contributing
Found a bug or have an idea? Open an issue, in English or Spanish. **Please don't post data or screenshots of real people:** use the example family.

## Credits
Made by [Vicente Bohle Alveal](https://github.com/vicentebohlealveal). Map: Natural Earth (public domain), via world-atlas. Fonts: Google Fonts. Coat of arms figures: [game-icons.net](https://game-icons.net) (CC BY 3.0). Database and sign-in: supabase-js.

## License
[PolyForm Noncommercial 1.0.0](LICENSE). You may use, change and share it for free **for noncommercial purposes**, such as your family, study, research or nonprofit organizations. When you share it, include the license and the copyright notice.

For commercial use, open an issue and we can talk. The source is available, but this is not an open source license as defined by the OSI.
