local S = minetest.get_translator("sf_exnihilo")

-- Raw silkworm
minetest.register_craftitem("sf_exnihilo:silkworm_raw", {
    description = S("Silkworm"),
    inventory_image = "sf_silkworm_raw.png",
    groups = {silkworm = 1},
})

------------------------------------------------------------
-- RIGHT-CLICK TO INFEST LEAVES
------------------------------------------------------------
minetest.register_on_punchnode(function(pos, node, puncher, pointed_thing)
    if not puncher then return end

    local item = puncher:get_wielded_item()

    -- Must be holding a silkworm
    if item:get_name() ~= "sf_exnihilo:silkworm_raw" then
        return
    end

    -- Must punch oak leaves
    if node.name ~= "sf_core:leaves_oak" then
        return
    end

    -- Replace with infested leaves
    minetest.set_node(pos, {name="sf_exnihilo:leaves_infested"})

    -- Consume 1 silkworm
    item:take_item()
    puncher:set_wielded_item(item)
end)

------------------------------------------------------------
-- INFESTATION SPREAD ABM
------------------------------------------------------------
minetest.register_abm({
    label = "Silkworm Infestation Spread",
    nodenames = {"sf_exnihilo:leaves_infested"},
    interval = 3,
    chance = 2,

    action = function(pos, node)
        local dirs = {
            {x=1,y=0,z=0}, {x=-1,y=0,z=0},
            {x=0,y=1,z=0}, {x=0,y=-1,z=0},
            {x=0,y=0,z=1}, {x=0,y=0,z=-1},
        }

        for _, d in ipairs(dirs) do
            local p = {x=pos.x+d.x, y=pos.y+d.y, z=pos.z+d.z}
            local n = minetest.get_node(p).name

            if n == "sf_core:leaves_oak" then
                minetest.set_node(p, {name="sf_exnihilo:leaves_infested"})
                return
            end
        end
    end
})
