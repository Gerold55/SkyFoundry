-- sf_core/nodes.lua
local S = sf_core.S

------------------------------------------------------------
-- DIRT (breakable by hand)
------------------------------------------------------------
minetest.register_node("sf_core:dirt", {
    description = S("Dirt"),
    tiles = {"sf_core_dirt.png"},
    groups = {crumbly = 3, soil = 1},
})

------------------------------------------------------------
-- OAK PLANKS
------------------------------------------------------------
minetest.register_node("sf_core:planks_oak", {
    description = S("Oak Planks"),
    tiles = {"sf_core_wood.png"},
    groups = {choppy = 2, flammable = 2, wood = 1},
})

------------------------------------------------------------
-- OAK LOG (breakable with axe or hand)
------------------------------------------------------------
minetest.register_node("sf_core:log_oak", {
    description = S("Oak Log"),
    tiles = {
        "sf_oak_log_top.png",
        "sf_oak_log_top.png",
        "sf_oak_log.png"
    },
    groups = {
        tree = 1,
        choppy = 2,
        flammable = 2,
        oddly_breakable_by_hand = 1
    },
})

------------------------------------------------------------
-- OAK LEAVES (tint-ready + crook + shears + ex nihilo)
------------------------------------------------------------
minetest.register_node("sf_core:leaves_oak", {
    description = S("Oak Leaves"),
    drawtype = "allfaces_optional",
    waving = 1,
    tiles = {"sf_oak_leaves.png"},
    paramtype = "light",

    -- Tinting support
    paramtype2 = "color",
    palette = "sf_core_leaves_oak_palette.png",
    place_param2 = 0,

    groups = {
        snappy = 3,
        flammable = 2,
        leaves = 1,
        oak_leaves = 1,
        oddly_breakable_by_hand = 1,
        shearsy = 1, -- custom group for shears
    },

    --------------------------------------------------------
    -- NORMAL DROP LOGIC (no crook, no shears)
    -- Leaves DO NOT drop leaf blocks unless sheared
    --------------------------------------------------------
    drop = {
        max_items = 1,
        items = {
            {items = {"sf_core:sapling_oak"}, rarity = 20},
            -- no leaf block here
        }
    },

    --------------------------------------------------------
    -- EX NIHILO CROOK + SHEARS LOGIC
    --------------------------------------------------------
    after_dig_node = function(pos, oldnode, oldmeta, digger)
        if not digger then return end

        local wield = digger:get_wielded_item()
        local def = wield:get_definition()

        ----------------------------------------------------
        -- SHEARS: guaranteed leaf block
        ----------------------------------------------------
        if def.groups and def.groups.shears then
            minetest.add_item(pos, "sf_core:leaves_oak")
            return
        end

        ----------------------------------------------------
        -- CROOK: silkworms + saplings + apples
        ----------------------------------------------------
        if def.groups and def.groups.crook then
            local drops = sf_exnihilo.crook_drops["sf_core:leaves_oak"]
            if drops then
                for _, drop in ipairs(drops) do
                    if math.random() < drop.chance then
                        minetest.add_item(pos, drop.item)
                    end
                end
            end
        end
    end,
})

------------------------------------------------------------
-- OAK SLAB
------------------------------------------------------------
minetest.register_node("sf_core:slab_oak", {
    description = S("Oak Slab"),
    drawtype = "nodebox",
    tiles = {"sf_core_wood.png"},
    paramtype = "light",
    node_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0, 0.5}, -- half-height
        },
    },
    groups = {
        choppy = 2,
        flammable = 2,
        wood = 1,
        oddly_breakable_by_hand = 1
    },
})

minetest.register_node("sf_core:slab_oak_double", {
    description = S("Oak Double Slab"),
    tiles = {"sf_core_wood.png"},
    groups = {
        choppy = 2,
        flammable = 2,
        wood = 1,
        oddly_breakable_by_hand = 1,
		not_in_creative_inventory = 1
    },
})

minetest.register_node("sf_core:stairs_planks_oak", {
    description = "Oak Plank Stairs",
    drawtype = "nodebox",
    tiles = {
        "sf_core_planks_oak.png",
    },

    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,

    groups = {choppy = 2, oddly_breakable_by_hand = 2, wood = 1},
--    sounds = sf_core.sounds.wood(),

    node_box = {
        type = "fixed",
        fixed = {
            -- Lower step
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5},

            -- Upper step (back half)
            {-0.5, 0.0, 0.0, 0.5, 0.5, 0.5},
        }
    },

    selection_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
        }
    },

    collision_box = {
        type = "fixed",
        fixed = {
            -- Lower step
            {-0.5, -0.5, -0.5, 0.5, 0.0, 0.5},

            -- Upper step
            {-0.5, 0.0, 0.0, 0.5, 0.5, 0.5},
        }
    },
})

------------------------------------------------------------
-- CRAFTING TABLE (3×3)
------------------------------------------------------------
minetest.register_node("sf_core:crafting_table", {
    description = S("Crafting Table"),
    tiles = {
        "sf_crafting_top.png",
        "sf_crafting_front.png",
        "sf_crafting_side.png"
    },

    paramtype2 = "facedir",
    groups = {
        choppy = 2,
        flammable = 2,
        oddly_breakable_by_hand = 1
    },
    -- sounds = sf_core.sounds.wood(),

    on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
        -- Call your NEW 3×3 crafting UI
        sf_core.show_crafting_table(clicker)
    end,
})

