------------------------------------------------------------
-- DEBUG RAIN: Blue particles (no texture needed)
------------------------------------------------------------

minetest.register_globalstep(function(dtime)
    local state, intensity = sf_weather.get_weather()
    if state ~= "rain" then return end

    local players = minetest.get_connected_players()
    if #players == 0 then return end

    for _, player in ipairs(players) do
        local pos = player:get_pos()
        if not pos then return end

        -- Spawn bright blue cubes so you CANNOT miss them
        for i = 1, 20 do
            minetest.add_particle({
                pos = {
                    x = pos.x + math.random(-4, 4),
                    y = pos.y + 6,
                    z = pos.z + math.random(-4, 4)
                },
                velocity = {x = 0, y = -10, z = 0},
                expirationtime = 1,
                size = 3,
                glow = 14,
                texture = "sf_weather_rain.png^[colorize:#00aaff:135", -- pure blue
                collisiondetection = false,
            })
        end
    end
end)
