# Smarter Monsters 1.3.0

Smarter Monsters is a personal gameplay mod by mat148 for Dungeons of Dredmor. It helps enemies follow you around obstacles, corrects their directional vision and gives you control over random peaceful encounters.

This mod requests pursuit, vision and random peaceful encounter controls. Test alone on a disposable character. Disable other pursuit policies, including The Arcane Workshop. Back up game saves and DSE Data together.

## Get the mod

Use **Add ZIP** with the package built below. Review **Details**, then enable the mod. The refresh icon beside the version checks GitHub tags, including prereleases.

See [DSE safety and reporting](https://github.com/mat148/DSE/blob/main/SECURITY.md).

## Getting started

Enable **Smarter Monsters** and choose **Launch game**. Test with a disposable character. Follower and shopkeeper routing requires [DSE 0.40.0-alpha.8](https://github.com/mat148/DSE/releases/tag/v0.40.0-alpha.8) or later. DSE 0.40.0-alpha.7 and earlier run the original enemy rules only.

## What changes

- **Vision.** The bonus for looking toward the player used to point backward when a monster faced left or right. It now follows the monster’s facing. North, south, walls, Sneakiness and the chance to miss still work as usual.
- **Disposition.** Leave **Allow random peaceful monsters** unchecked to skip the random peaceful result when Dredmor creates a monster. Check it to restore the original odds. Stop DSE to change it. The launcher remembers the choice. Existing monsters, intentionally peaceful creatures, sleep, summons and effects such as Killer Vegan are left alone.
- **Pursuit.** Once Dredmor finds a route and takes its first step, a monster can finish a detour, reconsider the route after a one-tile player move or double back to intercept a repeated loop. Stop or change course and it checks the new route.

An enemy still needs to spot you. Stand across water with a clear view and a dry route around it. After the monster starts its detour, walk toward the other end of the channel. A blocked route, a missed turn or a large player move can end assistance.

- **Followers.** When a summon is trying to return to you, it looks for a short route around walls, water and occupied tiles each turn. It stops receiving directions when it reaches your side or picks a combat target. A very long or completely blocked route can still leave it stuck.
- **Shopkeepers.** Once a hostile shopkeeper starts a detour to chase you, the mod can help them finish it. Ordinary shop behavior stays unchanged.

Stopping DSE clears remembered routes.

## For mod authors

Each rule requires its own permission and a top-level call in main.lua. The player’s checkbox overrides all requests to suppress random peaceful starts.

| Permission | Call |
| --- | --- |
| monster.vision | dse.correct_facing() |
| monster.random_peace | dse.prevent_random_peace() |
| monster.pursuit | dse.pursuit("intercept") |
| monster.pursuit | dse.extend_pursuit("followers") |
| monster.pursuit | dse.extend_pursuit("shopkeepers") |

Choose "adaptive" for shortest routes without prediction or "fixed" to forget routes when the player moves. These policies add no in-game UI or key bindings.

## Compare two runs

Use the same disposable save with a visible hostile monster and an obstacle with an open route around it. Keep the Workshop disabled to isolate the pursuit policy.

1. With DSE stopped, record the monster’s position after each of five waits. Leave the original save unchanged.
2. Reload the original slot with Smarter Monsters active. Repeat the waits, then change direction while the monster is pursuing you.
3. Compare the route through the same encounter with the mod disabled.

Vision changes affect detection chances. An unaware creature behind a solid wall is a poor test. For the peaceful-start preference, compare newly generated encounters. Reusing an already spawned monster cannot test that setting.

## Updating and removing

Stop DSE and move the old copy outside Mods. Refresh before installing another copy. To return to the game’s normal rules, stop monitoring and disable the mod. Existing monster positions and dispositions can persist in saves. Use a pre-test save for a clean comparison.

## Package from source

Use [DSE](https://github.com/mat148/DSE) with an independent backup and a disposable character. From this repository's root, create a ZIP with the following files at its top level. Use a fresh output file to avoid retaining old entries.

**Windows PowerShell**

```powershell
Compress-Archive -Path dse.json, main.lua, README.md, LICENSE -DestinationPath Smarter-Monsters-1.3.0.zip
```

**macOS or Linux**

```sh
zip -X Smarter-Monsters-1.3.0.zip dse.json main.lua README.md LICENSE
```

In DSE select **Add ZIP**, choose `Smarter-Monsters-1.3.0.zip`, inspect **Details** and enable the package. Start monitoring at the main menu. To work from source instead, copy those same files into `Mods/smarter-monsters` and refresh. Keep just one installation per ID.

## Contributing

Keep changes scoped to this mod. Explain any new permission in your pull request. Test a fresh installation and a save/reload cycle. Report the DSE and game versions, DLC, platform and observed behavior. Keep personal data and game files out of the repository. For problems shared by multiple mods, see the [DSE contribution guide](https://github.com/mat148/DSE/blob/main/CONTRIBUTING.md).

## License

Original code and documentation are available under the [MIT License](LICENSE). Keep the copyright and license notice with copies or substantial portions of the software. Dungeons of Dredmor and third-party materials remain subject to their own terms.
