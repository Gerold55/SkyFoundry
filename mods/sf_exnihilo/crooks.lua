local S = minetest.get_translator("sf_exnihilo")

------------------------------------------------------------
-- CROOK TOOL REGISTRATION
------------------------------------------------------------
local function register_crook(name, def)
    minetest.register_tool("sf_exnihilo:" .. name .. "_crook", {
        description = S(def.desc),
        inventory_image = def.texture,
        groups = {crook = 1},
        tool_capabilities = {
            full_punch_interval = 0.5,
            max_drop_level = 0,
            groupcaps = {
                snappy = {times = def.times, uses = def.uses, maxlevel = 1},
            },
            damage_groups = {fleshy = 1},
        },
    })
end

-- Wooden Crook
register_crook("wood", {
    desc = "Wooden Crook",
    texture = "sf_crook_wood.png",
    times = {[1] = 1.20, [2] = 0.80, [3] = 0.40},
    uses = 60,
})

-- Stone Crook
register_crook("stone", {
    desc = "Stone Crook",
    texture = "sf_crook_stone.png",
    times = {[1] = 1.00, [2] = 0.60, [3] = 0.30},
    uses = 120,
})

------------------------------------------------------------
-- CROOK DROP REGISTRATION (OAK LEAVES)
------------------------------------------------------------
sf_exnihilo.register_crook_drop("sf_core:leaves_oak", {
    {item = "sf_exnihilo:silkworm_raw", chance = 0.10},
    {item = "sf_core:sapling_oak",      chance = 0.05},
    {item = "sf_core:apple",            chance = 0.02},
})
