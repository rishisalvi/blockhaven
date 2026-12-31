# Blockhaven

A Minecraft-style voxel survival game that runs in your browser, with single-player worlds and shared multiplayer. There is nothing to install and no build step.

Created by [@rishisalvi](https://github.com/rishisalvi).

## Features

- **A large world to explore:** 10,000 × 10,000 blocks, with biomes from cherry groves and mangrove swamps to badlands and ice spikes.
- **Three dimensions:** the Overworld, fiery Avernus, and the Void, home of the dragon Orcus.
- **Survival and creative modes:** mine, craft, smelt, enchant, brew and trade, or fly and build freely. There are four difficulty levels.
- **Multiplayer:** shared building, chests, signs and chat, with optional PvP.
- **Custom characters:** eight preset skins, plus your own colors, hair, hats and outfits.
- **Desktop and touch controls:** keys can be rebound, and on-screen controls appear on touch devices.

## Run it locally

```sh
git clone https://github.com/rishisalvi/blockhaven.git
cd blockhaven
python3 -m http.server 8000
```

Open http://localhost:8000. You need an internet connection because Three.js loads from a CDN. Single-player works straight away and saves in your browser.

## Controls

| Input | Action |
| --- | --- |
| W A S D | Move |
| Mouse | Look |
| Left click (hold) | Mine or attack |
| Right click | Place, use or eat |
| Space | Jump (double-tap to fly in creative) |
| Left Shift | Sneak |
| R, or double-tap W | Sprint |
| E | Inventory |
| F | Swap offhand |
| Q | Drop item |
| 1–9 or wheel | Choose hotbar slot |
| T or Enter | Chat |
| Tab | Player list |
| V or F5 | Change camera |
| Esc | Pause |

The full list is in the game menu. In creative mode, type `/help` in chat to see the commands.

**First steps:** punch a tree for logs, press E to turn them into planks, then make a crafting table and a wooden pickaxe. Light your base before dark.

## Host it with multiplayer

### 1. Set up Supabase

1. Create a project at [supabase.com](https://supabase.com).
2. In the **SQL Editor**, run everything in [`supabase/setup.sql`](supabase/setup.sql).
3. In the project's API settings, copy the **Project URL** and the **anon public** key. Never use the `service_role` key.
4. Paste both into [`config.js`](config.js).

### 2. Deploy to Vercel

1. Fork this repository and push your `config.js` change.
2. In [Vercel](https://vercel.com), import the repository with the **Other** framework preset. Leave the build command and output directory empty.
3. Press **Deploy**. Later pushes redeploy automatically.

Any other static host works too.

### 3. Invite friends

Send them your site's address; they don't need an account. Everyone at the same address shares a world. Add `?world=name` for a separate one, such as `https://your-project.vercel.app/?world=friends`.

## Good to know

- **World owner:** the first browser to open a shared world becomes its owner. Other players' changes appear live, but are only saved to the world while the owner is online.
- **Resetting:** resetting a shared world requires the reset password. To set your own, replace `RESET_HASH` in `index.html` with the SHA-256 hash of your password.
- **Security:** the default database rules let anyone with your site's public key read and write world data. Share the address only with people you trust, or add Supabase Auth and stricter policies.
- **Limits:** Supabase's free tier caps realtime messages and connections.
- **Status:** multiplayer through Supabase has not yet been tested against a live project.

## Project files

| File | Purpose |
| --- | --- |
| `index.html` | The whole game |
| `supabase-adapter.js` | Connects multiplayer to Supabase |
| `config.js` | Your Supabase URL and public key |
| `supabase/setup.sql` | Database setup |
| `manifest.json`, `sw.js`, `icon.svg` | Let the game be installed as an app |

Built with [Three.js](https://threejs.org) and [Supabase](https://supabase.com).
