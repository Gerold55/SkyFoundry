------------------------------------------------------------
-- SkyFoundry Ex Nihilo Barrel
------------------------------------------------------------

local compost_items = {
    ["sf_core:leaves"] = 1,
    ["sf_core:sapling"] = 1,
    ["sf_core:apple"] = 2,
    ["sf_core:silkworm"] = 1,
}

------------------------------------------------------------
-- Barrel Node
------------------------------------------------------------

minetest.register_node("sf_exnihilo:barrel", {
    description = "Wooden Barrel",
    inventory_image = "sf_barrel_item.png",
    wield_image = "sf_barrel_item.png",

    tiles = {
        "sf_barrel_top.png",
        "sf_barrel_bottom.png",
        "sf_barrel_side.png",
        "sf_barrel_side.png",
        "sf_barrel_side.png",
        "sf_barrel_side.png"
    },

    drawtype = "nodebox",
    paramtype = "light",

    node_box = {
        type = "fixed",
        fixed = {
            -- Walls
            {-0.5, -0.5, -0.5, -0.4, 0.5, 0.5},
            { 0.4, -0.5, -0.5,  0.5, 0.5, 0.5},
            {-0.5, -0.5, -0.5,  0.5, 0.5, -0.4},
            {-0.5, -0.5,  0.4,  0.5, 0.5,  0.5},

            -- Bottom
            {-0.4, -0.5, -0.4, 0.4, -0.45, 0.4},

            -- Top rim
            {-0.5, 0.45, -0.5, 0.5, 0.5, -0.4},
            {-0.5, 0.45,  0.4, 0.5, 0.5,  0.5},
            {-0.5, 0.45, -0.5, -0.4, 0.5, 0.5},
            { 0.4, 0.45, -0.5,  0.5, 0.5, 0.5},
        }
    },

    groups = {choppy = 2, oddly_breakable_by_hand = 2},

    --------------------------------------------------------
    -- Construct
    --------------------------------------------------------
    on_construct = function(pos)
        local meta = minetest.get_meta(pos)
        meta:set_int("compost", 0)
        meta:set_int("water", 0)
        meta:set_int("progress", 0)
        meta:set_string("mode", "empty")
        meta:set_string("infotext", "Barrel (Empty)")
    end,

    --------------------------------------------------------
    -- Right-click: Compost ONLY
    --------------------------------------------------------
    on_rightclick = function(pos, node, player, itemstack)
        local meta = minetest.get_meta(pos)
        local mode = meta:get_string("mode")
        local compost = meta:get_int("compost")
        local name = itemstack:get_name()

        local add = compost_items[name]

        -- Compost input
        if add then
            if mode == "water" then
                return itemstack -- can't compost into water
            end

            local new = compost + add
            if new > 8 then new = 8 end

            meta:set_int("compost", new)
            meta:set_string("mode", "compost")
            meta:set_int("progress", 0)
            meta:set_string("infotext", "Barrel (Compost: " .. new .. "/8)")

            itemstack:take_item()
            return itemstack
        end

        return itemstack
    end,
})

------------------------------------------------------------
-- Composting Logic (compost → dirt)
------------------------------------------------------------

local BARREL_TIME = 30

minetest.register_abm({
    label = "Barrel Composting",
    nodenames = {"sf_exnihilo:barrel"},
    interval = 1,
    chance = 1,

    action = function(pos)
        local meta = minetest.get_meta(pos)

        if meta:get_string("mode") ~= "compost" then return end
        if meta:get_int("compost") < 8 then return end

        local progress = meta:get_int("progress") + 1
        meta:set_int("progress", progress)

        if progress >= BARREL_TIME then
            minetest.set_node(pos, {name = "sf_core:dirt"})
            return
        end

        local pct = math.floor((progress / BARREL_TIME) * 100)
        meta:set_string("infotext", "Barrel (Composting: " .. pct .. "%)")
    end
})

------------------------------------------------------------
-- Rain Filling Logic (slow water fill)
------------------------------------------------------------

minetest.register_globalstep(function(dtime)
    local state, intensity = sf_weather.get_weather()
    if state ~= "rain" then return end

    for _, player in ipairs(minetest.get_connected_players()) do
        local pos = player:get_pos()
        local minp = vector.subtract(pos, 8)
        local maxp = vector.add(pos, 8)

        local barrels = minetest.find_nodes_in_area(minp, maxp, {"sf_exnihilo:barrel"})

        for _, bpos in ipairs(barrels) do
            local meta = minetest.get_meta(bpos)

            -- Skip compost barrels
            if meta:get_string("mode") == "compost" then goto continue end

            -- Must see sky
            if minetest.get_node_light({x=bpos.x, y=bpos.y+1, z=bpos.z}, 0.5) ~= 15 then
                goto continue
            end

            local water = meta:get_int("water")
            if water < 8 then
                local add = intensity * 0.25  -- slow fill
                meta:set_int("water", math.min(8, water + add))
                meta:set_string("mode", "water")
                meta:set_string("infotext", "Barrel (Water: " .. math.floor(water + add) .. "/8)")
            end

            ::continue::
        end
    end
end)
