minetest.register_on_placenode(function(pos, newnode, placer, oldnode)
    if newnode.name ~= "sf_core:slab_oak" then return end

    local below = {x = pos.x, y = pos.y - 1, z = pos.z}
    local node_below = minetest.get_node(below)

    if node_below.name == "sf_core:slab_oak" then
        -- Replace both with a double slab
        minetest.set_node(below, {name = "sf_core:slab_oak_double"})
        minetest.set_node(pos, {name = "air"})
    end
end)
