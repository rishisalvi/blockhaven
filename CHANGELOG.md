# Changelog

## Unreleased

### Fixed
- Melee weapons, arrows and thrown tridents now hurt other players only when both players have PvP on.

## 1.1.0

### Fixed
- The game cursor no longer drifts away from the real cursor after pausing.
- Multiplayer: everyone's builds are saved, not only those made while the world's owner is online.
- Multiplayer: players catch up on changes they missed while disconnected, and large worlds load completely.
- Multiplayer: two people opening a new world together no longer both become its owner.
- The creative menu fits any window size.
- Invite links point to your own site.
- Spawning a dragon outside the Void no longer breaks the game.

### Added
- Animated lava, water, fire, magma and portals.
- New lighting, with cloud shadows and sunlit haze.
- Layered explosions with fire, smoke, debris, a shockwave and camera shake.
- More detailed creatures, with hit reactions and death animations.
- Rebuilt Void Crystals, with healing beams to the dragon. Searching "end crystal" in the creative menu finds them.
- A new interface theme.

### Performance
- Creatures and particles are drawn in batches, which cut draw calls by more than half in a busy test scene.
- The game lowers its resolution slightly when a computer struggles to keep up.

### Updating
If you host multiplayer, run `supabase/setup.sql` again. Your world is kept.
