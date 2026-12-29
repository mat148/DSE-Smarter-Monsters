# Smarter Monsters 1.2

Use DSE 0.26.0 or later with a disposable character. Select **Smarter Monsters**, enable it and press **Start DSE**. At Dredmor’s main menu, wait for **Monster rules ready** before creating a new character.

## What changes

- **Vision.** The bonus for looking toward the player used to point backward when a monster faced left or right. It now follows the monster’s facing. North, south, walls, Sneakiness and the chance to miss still work as usual.
- **Disposition.** Leave **Allow random peaceful monsters** unchecked to skip the random peaceful result when Dredmor creates a monster. Check it to restore the original odds. Stop DSE to change it. The launcher remembers the choice. Existing monsters, intentionally peaceful creatures, sleep, summons and effects such as Killer Vegan are left alone.
- **Pursuit.** Once Dredmor finds a route and takes its first step, a monster can finish a detour, reconsider the route after a one-tile player move or double back to intercept a repeated loop. Stop or change course and it checks the new route.

An enemy still needs to spot you. Stand across water with a clear view and a dry route around it. After the monster starts its detour, walk toward the other end of the channel. A blocked route, a missed turn or a large player move can end assistance. Friendly summons and shopkeepers get no pursuit changes.

Activity reports the first confirmed detour. **Stop DSE** shows totals and clears remembered routes. Sight corrections count direction changes. Only some of them change whether the monster gets a bonus. Peaceful starts prevented counts successful random rolls skipped during generation. These totals exclude monsters that already existed when you started DSE.

## For mod authors

Each rule requires its own permission and a top-level call in main.lua. The player’s checkbox overrides all requests to suppress random peaceful starts.

| Permission | Call |
| --- | --- |
| monster.vision | dse.correct_facing() |
| monster.random_peace | dse.prevent_random_peace() |
| monster.pursuit | dse.pursuit("intercept") |

Choose "adaptive" for shortest routes without prediction or "fixed" to forget routes when the player moves. These policies add no in-game UI or key bindings.
