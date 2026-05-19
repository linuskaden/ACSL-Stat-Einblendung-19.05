# ACSL Stats Hub 🏈

Vollständiges Stats-Tracking-System für die Austrian Collegiate Sports League.

## Features

- **🏈 Live Tracker** — Zwei-Team-Ansicht, Stats live eintragen während des Spiels
- **📺 Overlay / VMix** — Spieler anklicken → direkt in VMix-Stream einblenden
- **📊 Career Stats** — Karrierestatistiken aller Spieler, filterbar nach Team/Position
- **👥 Roster** — Spieler hinzufügen, bearbeiten, löschen
- **🗓️ Spiele** — Spiele anlegen und verwalten

## Setup (5 Minuten)

### 1. Supabase Datenbank einrichten

1. Gehe zu [supabase.com](https://supabase.com) → dein Projekt
2. Klicke auf **SQL Editor** → **New Query**
3. Kopiere den Inhalt von `supabase-setup.sql` und führe ihn aus

### 2. Supabase API Key eintragen

1. Öffne `config.js`
2. Gehe zu Supabase → **Settings** → **API**
3. Trage ein:
   - `SUPABASE_URL` → deine Projekt-URL (schon eingetragen: `https://aquqdmyttcsakxavwjvz.supabase.co`)
   - `SUPABASE_ANON_KEY` → **anon public** Key

```js
const SUPABASE_URL = 'https://aquqdmyttcsakxavwjvz.supabase.co';
const SUPABASE_ANON_KEY = 'eyJ...dein_key_hier...';
```

### 3. Team-Logos hinzufügen

Lege Logos in den `logos/` Ordner:
- `meduni_serpents.png`
- `tu_robots.png`
- `boku_beez.jpg`
- `wu_tigers.png`
- `emperors.png` ← noch hinzufügen
- `astros.png` ← noch hinzufügen

### 4. GitHub Pages aktivieren

1. Repository auf GitHub pushen
2. **Settings** → **Pages** → Source: **Deploy from branch** → `main` / `/(root)`
3. Website ist live unter: `https://DEIN-USERNAME.github.io/REPO-NAME/`

### 5. VMix Overlay

- In VMix: **Add Input** → **Web Browser** → URL: `https://DEIN-USERNAME.github.io/REPO-NAME/overlay.html`
- Breite: `1920`, Höhe: `1080`
- Chroma Key nicht nötig — Background ist transparent

## Teams

| Team | Primärfarbe | Sekundärfarbe |
|------|------------|---------------|
| MedUni Serpents | #04a550 | #FFC200 |
| TU Robots | #722899 | #000000 |
| BOKU Beez | #FFC200 | #000000 |
| WU Tigers | #3e00ff | #ff0c00 |
| Uni Wien Emperors | #4CB9FC | #c1c1c1 |
| JKU Astros | #18162F | #A287BD |

## Dateistruktur

```
acsl/
├── index.html          ← Haupt-App (alle Tabs)
├── overlay.html        ← VMix Overlay (1920×1080, transparent)
├── config.js           ← Supabase Keys & Team-Farben
├── supabase-setup.sql  ← Datenbank einmalig ausführen
├── README.md
└── logos/
    ├── meduni_serpents.png
    ├── tu_robots.png
    ├── boku_beez.jpg
    ├── wu_tigers.png
    ├── emperors.png
    └── astros.png
```
