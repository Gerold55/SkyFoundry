-- sf_core/mapgen.lua
minetest.set_mapgen_setting("mg_name", "singlenode", true)

local START_POS = {x = 0, y = 10, z = 0}
local island_placed = false

------------------------------------------------------------
-- 1. Clear all mapgen terrain (void world)
------------------------------------------------------------
minetest.register_on_generated(function(minp, maxp, seed)
    local vm, emin, emax = minetest.get_mapgen_object("voxelmanip")
    local area = VoxelArea:new{MinEdge = emin, MaxEdge = emax}
    local data = vm:get_data()

    local c_air = minetest.get_content_id("air")

    for i in area:iter(minp.x, minp.y, minp.z,
                       maxp.x, maxp.y, maxp.z) do
        data[i] = c_air
    end

    vm:set_data(data)
    vm:write_to_map()
end)

------------------------------------------------------------
-- 2. Randomized oak tree generator
------------------------------------------------------------
local function generate_random_oak_tree(base_pos)
    local x = base_pos.x
    local y = base_pos.y + 1
    local z = base_pos.z

    --------------------------------------------------------
    -- Random trunk height (4–6)
    --------------------------------------------------------
    local trunk_height = math.random(4, 6)

    for i = 0, trunk_height - 1 do
        minetest.set_node({x = x, y = y + i, z = z},
            {name = "sf_core:log_oak"})
    end

    --------------------------------------------------------
    -- Random canopy shape
    --------------------------------------------------------
    local leaf_radius = math.random(2, 3)
    local leaf_height = math.random(2, 3)

    for dx = -leaf_radius, leaf_radius do
        for dz = -leaf_radius, leaf_radius do
            for dy = 0, leaf_height do
                local dist = math.abs(dx) + math.abs(dz) + math.abs(dy)

                -- Random density + shape variation
                if dist <= leaf_radius + math.random(0, 1) then
                    if math.random() < 0.85 then
                        minetest.set_node(
                            {x = x + dx, y = y + trunk_height - 2 + dy, z = z + dz},
                            {name = "sf_core:leaves_oak", param2 = 0}
                        )
                    end
                end
            end
        end
    end
end

------------------------------------------------------------
-- 3. Place 1 dirt block + random full tree AFTER mapgen
------------------------------------------------------------
minetest.register_on_joinplayer(function(player)
    if island_placed then return end
    island_placed = true

    minetest.after(1, function()
        -- 1 dirt block
        minetest.set_node(START_POS, {name = "sf_core:dirt"})

        -- Random full tree
        generate_random_oak_tree(START_POS)

        -- Teleport player above the tree
        player:set_pos({x = START_POS.x, y = START_POS.y + 8, z = START_POS.z})
    end)
end)
