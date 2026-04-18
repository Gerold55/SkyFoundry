minetest.register_globalstep(function(dtime)
    local player = minetest.localplayer
    if not player then return end

    local state, intensity = sf_weather.get_weather()
    if state ~= "snow" then return end

    local pos = player:get_pos()

    for i = 1, math.floor(10 * intensity) do
        minetest.add_particle({
            pos = {
                x = pos.x + math.random(-6, 6),
                y = pos.y + 6,
                z = pos.z + math.random(-6, 6)
            },
            velocity = {x=math.random(-1,1), y=-2, z=math.random(-1,1)},
            acceleration = {x=0, y=0, z=0},
            expirationtime = 2,
            size = 2,
            texture = "sf_weather_snowflake.png",
            collisiondetection = false,
        })
    end
end)
