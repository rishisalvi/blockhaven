<p align="center"><img src="docs/images/banner.jpg" alt="Blockhaven: explore, build, survive"></p>

<p align="center">
  <b>A voxel survival world that runs in your browser.</b><br>
  Three realms, dozens of creatures and shared multiplayer, with nothing to install.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.1.0-e0b354" alt="Version 1.1.0">
  <img src="https://img.shields.io/badge/Three.js-r128-1d1f24?logo=threedotjs" alt="Three.js r128">
  <img src="https://img.shields.io/badge/multiplayer-Supabase-3fcf8e?logo=supabase&logoColor=white" alt="Multiplayer with Supabase">
  <img src="https://img.shields.io/badge/build_step-none-6fae4a" alt="No build step">
</p>

<p align="center">Created by <a href="https://github.com/rishisalvi"><b>@rishisalvi</b></a></p>

<p align="center">
  <a href="#run-it-locally">Play</a> ·
  <a href="#gallery">Gallery</a> ·
  <a href="#controls">Controls</a> ·
  <a href="#host-it-with-multiplayer">Host it</a> ·
  <a href="CHANGELOG.md">Changelog</a>
</p>

<p align="center"><img src="docs/images/flyover.gif" alt="Flying through a cherry grove between snowy peaks" width="720"></p>

## Features

- 🌍 **A large world to explore:** 10,000 × 10,000 blocks, from cherry groves and mangrove swamps to badlands and ice spikes.
- 🔥 **Three realms:** the Overworld, fiery Avernus, and the Void, home of the dragon Orcus.
- ⚔️ **Survival and creative modes:** mine, craft, smelt, enchant, brew and trade, or fly and build freely.
- 👥 **Multiplayer:** shared building, chests, signs and chat, with optional PvP.
- 💥 **Living effects:** flowing lava and water, flickering fire, swirling portals, drifting cloud shadows and layered explosions.
- 🎨 **Custom characters:** eight preset skins, plus your own colors, hair, hats and outfits.
- 📱 **Desktop and touch controls:** keys can be rebound, and on-screen controls appear on touch devices.

## Gallery

| | |
| :---: | :---: |
| ![Cherry grove below a snowy peak](docs/images/cherry.jpg) **Cherry grove** | ![Ice spikes on a snowfield](docs/images/ice.jpg) **Ice spikes** |
| ![A lava sea between brick pillars](docs/images/avernus.jpg) **Avernus** | ![Crystals healing the dragon above the Void](docs/images/void.jpg) **The Void** |
| ![A village at dusk](docs/images/village.jpg) **Village at dusk** | ![A line-up of creatures around a Void Crystal](docs/images/creatures.jpg) **Creatures** |
| ![A Void Crystal exploding in front of a portal](docs/images/action.gif) **Void Crystal explosion** | ![The creative inventory](docs/images/creative.jpg) **Creative inventory** |

All images were captured in the game.

## Run it locally

```sh
git clone https://github.com/rishisalvi/blockhaven.git
cd blockhaven
python3 -m http.server 8000
```

Open http://localhost:8000. You need an internet connection because Three.js loads from a CDN. Single-player works straight away and saves in your browser.

**First steps:** punch a tree for logs, press E to turn them into planks, then make a crafting table and a wooden pickaxe. Light your base before dark.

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

The full list is in the game menu. In creative mode, type `/help` in chat to see the commands. Turning off **View bobbing** also turns off camera shake.

## Host it with multiplayer

### 1. Set up Supabase

1. Create a project at [supabase.com](https://supabase.com).
2. In the **SQL Editor**, run everything in [`supabase/setup.sql`](supabase/setup.sql). Run it again after updating from an older version; your world is kept.
3. Copy your **Project URL** (`https://<project-id>.supabase.co`), then go to **Settings → API Keys** and copy the **publishable** key (`sb_publishable_...`). The older `anon` key works too. Never use a secret key or the `service_role` key.
4. Paste both into [`config.js`](config.js).

### 2. Deploy to Vercel

1. Fork this repository and push your `config.js` change.
2. In [Vercel](https://vercel.com), import the repository with the **Other** framework preset. Leave the build command and output directory empty.
3. Press **Deploy**. Later pushes redeploy automatically.

Any other static host works too.

### 3. Invite friends

Send them your site's address, or use **Copy link** in the game menu. They don't need an account. Everyone at the same address shares a world. Add `?world=name` for a separate one, such as `https://your-project.vercel.app/?world=friends`.

## Good to know

- **Saving:** everyone's builds are saved to the shared world.
- **Resetting:** the first browser to open a world becomes its owner. The reset button appears only there, and asks for the reset password. To set your own, replace `RESET_HASH` in `index.html` with the SHA-256 hash of your password.
- **Security:** the default database rules let anyone with your site's public key read and write world data. Share the address only with people you trust, or add Supabase Auth and stricter policies.
- **Limits:** Supabase's free tier caps realtime messages and connections.
- **Status:** multiplayer has been tested with several players against a local stand-in for Supabase, but not yet against a live project.

## Project files

| File | Purpose |
| --- | --- |
| `index.html` | The whole game |
| `supabase-adapter.js` | Connects multiplayer to Supabase |
| `config.js` | Your Supabase URL and public key |
| `supabase/setup.sql` | Database setup |
| `manifest.json`, `sw.js`, `icon.svg` | Let the game be installed as an app |

## Credits

Blockhaven is created and maintained by **[@rishisalvi](https://github.com/rishisalvi)**.

Built with [Three.js](https://threejs.org) and [Supabase](https://supabase.com).
