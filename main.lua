-- Keep natural sight rolls, but use the side the monster is facing.
dse.correct_facing()

-- DSE honors the player's "Allow random peaceful monsters" checkbox.
-- This never forces an existing monster out of a peaceful state.
dse.prevent_random_peace()

-- Dredmor starts the chase. Recalculate on movement and cut off a
-- repeated circuit. Use "adaptive" for shortest routes without prediction.
dse.pursuit("intercept")

-- Report the first verified step without giving away a hidden monster's
-- position or adding UI to the dungeon.
local reported = false
dse.on("monster.pursuit_step", function()
    if not reported then
        dse.log("Confirmed a monster followed a detour.")
        reported = true
    end
end)
