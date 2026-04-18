-- sf_core/trees.lua
local S = sf_core.S

------------------------------------------------------------
-- Sound placeholders (replace with real sounds later)
------------------------------------------------------------
sf_core.sounds = sf_core.sounds or {}

sf_core.sounds.wood = {
    footstep = {name = "sf_core_wood_step", gain = 0.3},
    dig = {name = "sf_core_wood_dig", gain = 0.4},
    dug = {name = "sf_core_wood_dug", gain = 0.4},
}

sf_core.sounds.leaves = {
    footstep = {name = "sf_core_leaves_step", gain = 0.2},
    dig = {name = "sf_core_leaves_dig", gain = 0.2},
    dug = {name = "sf_core_leaves_dug", gain = 0.2},
}

------------------------------------------------------------
-- Oak Sapling
------------------------------------------------------------
minetest.register_node("sf_core:sapling_oak", {
    description = S("Oak Sapling"),
    drawtype = "plantlike",
    tiles = {"sf_core_sapling_oak.png"},
    inventory_image = "sf_core_sapling_oak.png",
    wield_image = "sf_core_sapling_oak.png",
    paramtype = "light",
    sunlight_propagates = true,
    walkable = false,

    groups = {
        snappy = 2,
        dig_immediate = 3,
        flammable = 2,
        sapling = 1,
        oak_sapling = 1,
    },

    sounds = sf_core.sounds.leaves,

    on_construct = function(pos)
        -- Random growth timer
        minetest.get_node_timer(pos):start(10 + math.random(10))
    end,

    on_timer = function(pos)
        sf_core.grow_oak_tree(pos)
    end,
})

------------------------------------------------------------
-- Oak Tree Growth Function
------------------------------------------------------------
function sf_core.grow_oak_tree(pos)
    local x, y, z = pos.x, pos.y, pos.z

    -- Remove sapling
    minetest.set_node(pos, {name = "air"})

    --------------------------------------------------------
    -- Trunk
    --------------------------------------------------------
    for i = 0, 4 do
        minetest.set_node(
            {x = x, y = y + i, z = z},
            {name = "sf_core:tree_oak"}
        )
    end

    --------------------------------------------------------
    -- Leaves (tint-ready)
    --------------------------------------------------------
    local tint = sf_core.global_oak_tint or 0

    for dx = -2, 2 do
        for dy = 2, 4 do
            for dz = -2, 2 do
                if math.random() < 0.75 then
                    minetest.set_node(
                        {x = x + dx, y = y + dy, z = z + dz},
                        {name = "sf_core:leaves_oak", param2 = tint}
                    )
                end
            end
        end
    end
end

------------------------------------------------------------
-- Utility: Set tint on oak leaves
------------------------------------------------------------
function sf_core.set_oak_leaf_tint(pos, tint)
    local node = minetest.get_node(pos)
    if node.name ~= "sf_core:leaves_oak" then return end

    node.param2 = tint
    minetest.swap_node(pos, node)
end
