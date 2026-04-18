minetest.register_abm({
    label = "Snow Accumulation",
    nodenames = {"group:solid"},
    interval = 10,
    chance = 8,

    action = function(pos)
        local state, intensity = sf_weather.get_weather()
        if state ~= "snow" then return end

        local above = {x=pos.x, y=pos.y+1, z=pos.z}
        local n = minetest.get_node(above)

        if n.name == "air" then
            minetest.set_node(above, {name="cw_core:snow_layer_1"})
            return
        end

        if n.name:find("snow_layer") then
            local layer = tonumber(n.name:match("_(%d+)"))
            if layer < 8 then
                minetest.set_node(above, {name="cw_core:snow_layer_"..(layer+1)})
            end
        end
    end
})
