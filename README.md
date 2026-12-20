# Pokeble

A daily Pokémon trivia game inspired by Krillion. Five prompts a day, 20 seconds each. The rarer your answer, the higher you climb, from Meadow (10 pts) up to Sky (100 pts).

Planned live link: **https://git-ganesh123.github.io/Pokeble/** (GitHub Pages paths are case-sensitive, so the capital P matters)

## Folder

| File | What it is |
| --- | --- |
| `index.html` | The whole game: HTML, CSS, JS and the bundled Pokémon data |
| `supabase/schema.sql` | Tables and functions for live rarity and the score graph |
| `.nojekyll` | Tells GitHub Pages to serve the files as they are |
| `.vscode/extensions.json` | Suggests the Live Server extension |

## Run it locally

Open the folder in VS Code, then either right-click `index.html` and pick **Open with Live Server**, or in the terminal:

```
python3 -m http.server 8000
```

and go to http://localhost:8000. Opening the file straight from Finder (`file://`) gives a Chrome warning, so use one of these.

## How it works

- No build step. Everything is in `index.html`.
- Pokémon data (all 1,025 species, types, stats, sizes and more) comes from [PokéAPI](https://pokeapi.co/) and is bundled into the page.
- Rarity starts from a popularity estimate and blends in real players' picks from Supabase.
- The score graph uses real scores from that day once players come in.

## Backend (optional)

The game works fully without a backend: rarity comes from the built-in popularity estimate and the score graph is an estimate too. Your progress and streak are kept in the browser.

To count real players' picks, create a Supabase project, run `supabase/schema.sql` once in its SQL editor, then put the project URL and its publishable key into `CONFIG` at the top of the script in `index.html`. Players can only read the `picks` and `scores` tables and add to them through `record_pick` and `record_score`, and the publishable key is designed to be public. If the backend can't be reached, the game turns live counts off for that visit and carries on.

## Daily set

Everyone gets the same five prompts for the day, and the set changes at midnight UTC. Progress is saved after every answer, so reloading the page picks up where you left off instead of letting you re-roll a prompt.

## Disclaimer

Pokeble is an unofficial, non-commercial fan game. Pokémon and Pokémon names are trademarks of Nintendo, Creatures and GAME FREAK. All artwork in this game is original. If you are a rights holder and want something changed or removed, use the contact link in the game's footer.
