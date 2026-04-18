-- sf_core/init.lua

sf_core = {}
sf_core.modname = minetest.get_current_modname()
sf_core.S = minetest.get_translator(sf_core.modname)

function sf_core.id(name)
    return sf_core.modname .. ":" .. name
end

local path = minetest.get_modpath(sf_core.modname)

minetest.register_on_joinplayer(function(player)
    -- Force 9-wide hotbar regardless of inventory mod
    player:hud_set_hotbar_itemcount(9)
	player:get_inventory():add_item("main", "sf_core:hand")
end)

minetest.register_tool("sf_core:hand", {
    description = "Hand",
    inventory_image = "blank.png", -- invisible in inventory
    wield_image = "wieldhand.png",   -- visible when punching
    groups = {not_in_creative_inventory = 1},

    tool_capabilities = {
        full_punch_interval = 0.9,
        max_drop_level = 0,

        groupcaps = {
            crumbly = {times = {[3] = 1.20}, uses = 0, maxlevel = 1},
            snappy  = {times = {[3] = 0.40}, uses = 0, maxlevel = 1},
            choppy  = {times = {[3] = 2.00}, uses = 0, maxlevel = 1},
            oddly_breakable_by_hand = {
                times = {[1] = 0.80, [2] = 1.20, [3] = 2.00},
                uses = 0
            },
        },

        damage_groups = {fleshy = 1},
    }
})

dofile(path .. "/nodes.lua")
dofile(path .. "/mapgen.lua")
dofile(path .. "/trees.lua")
dofile(path .. "/ui.lua")
dofile(path .. "/crafts.lua")
dofile(path .. "/crafting_table.lua")
dofile(path .. "/items.lua")
