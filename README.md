# Smarter Monsters 1.3.0

Smarter Monsters helps enemies finish a chase around obstacles, helps summoned followers return to you and corrects the vision bonus for monsters facing left or right. It also lets you decide whether normally hostile monsters can spawn peaceful.

[Download Smarter Monsters 1.3.0](https://github.com/mat148/DSE-Smarter-Monsters/releases/tag/v1.3.0) · [Download DSE 0.40.0-alpha.12](https://github.com/mat148/DSE/releases/tag/v0.40.0-alpha.12)

## Install and play

1. Follow the [DSE setup guide](https://github.com/mat148/DSE/blob/main/docs/PLAYERS.md). Back up your saves, DSE Data and Mods together. Use a disposable character for your first run.
2. Under **Assets**, download `Smarter-Monsters-1.3.0.zip`. Leave it zipped. In DSE choose **Add ZIP**, review **Details** and enable **Smarter Monsters**.
3. Choose **Launch game** and wait for the backup check before loading a character. DSE connects automatically. If you already started Dredmor manually and use only script mods, choose **Connect** instead.

This mod runs in the background. It adds no panels or key bindings. For a first test, disable other pursuit policies such as The Arcane Workshop. You can run Smarter Monsters alongside Pocket Bookcases. In that case always use **Launch game** and keep DSE open until Dredmor exits.

## What changes

- **Vision.** The bonus for looking toward the player used to point backward when a monster faced left or right. It now follows the monster’s facing. North, south, walls, Sneakiness and the chance to miss still work as usual.
- **Disposition.** Leave **Allow random peaceful monsters** unchecked to skip the random peaceful result when Dredmor creates a monster. Check it to restore the original odds. Stop DSE to change it. The launcher remembers the choice. Existing monsters, intentionally peaceful creatures, sleep, summons and effects such as Killer Vegan are left alone.
- **Pursuit.** Once Dredmor finds a route and takes its first step, a monster can finish a detour, reconsider the route after a one-tile player move or double back to intercept a repeated loop. Stop or change course and it checks the new route.

- **Followers.** When a summon is trying to return to you, it looks for a short route around walls, water and occupied tiles each turn. DSE alpha.12 checks each object’s current collision flag so a solid shelf blocks movement while loose loot stays walkable. It stops receiving directions when it reaches your side or picks a combat target. A very long or completely blocked route can still leave it stuck.
- **Shopkeepers.** Once a hostile shopkeeper starts a detour to chase you, the mod can help them finish it. Ordinary shop behavior stays unchanged.

Follower and hostile shopkeeper routing first appeared in DSE 0.40.0-alpha.8. Use alpha.12 or later for the furniture fixes. Stopping DSE clears remembered routes.

## Compare two runs

Use the same disposable save with a visible hostile monster and an obstacle with an open route around it. Keep the Workshop disabled to isolate the pursuit policy.

1. With DSE stopped, record the monster’s position after each of five waits. Leave the original save unchanged.
2. Reload the original slot with Smarter Monsters active. Repeat the waits, then change direction while the monster is pursuing you.
3. Compare the route through the same encounter with the mod disabled.

Vision changes affect detection chances. An unaware creature behind a solid wall is a poor test. For the peaceful-start preference, compare newly generated encounters. Reusing an already spawned monster cannot test that setting.

## Update or disable

With Dredmor closed and monitoring stopped, use the icon beside the mod version to [check for updates](https://github.com/mat148/DSE/blob/main/docs/GITHUB.md). Review changes and enable the updated mod again. Keep only one copy of the mod in Mods.

To stop using the mod, disable it in DSE. Existing monster positions and dispositions can persist in saves. Use a pre-test save for a clean comparison.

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

In DSE select **Add ZIP**, choose `Smarter-Monsters-1.3.0.zip`, inspect **Details** and enable the package. Choose **Launch game**. To work from source instead, copy those same files into `Mods/smarter-monsters` and refresh. Keep just one installation per ID.

## Contributing

Keep changes scoped to this mod. Explain any new permission in your pull request. Test a fresh installation and a save/reload cycle. Report the DSE and game versions, DLC, platform and observed behavior. Keep personal data and game files out of the repository. For problems shared by multiple mods, see the [DSE contribution guide](https://github.com/mat148/DSE/blob/main/CONTRIBUTING.md).

## License

Original code and documentation are available under the [MIT License](LICENSE). Keep the copyright and license notice with copies or substantial portions of the software. Dungeons of Dredmor and third-party materials remain subject to their own terms.
