local WEATHER_MIN = 60
local WEATHER_MAX = 180

minetest.register_globalstep(function(dtime)
    sf_weather.timer = sf_weather.timer - dtime

    if sf_weather.timer <= 0 then
        local roll = math.random()

        if roll < 0.60 then
            sf_weather.set_weather("clear", 0)
        elseif roll < 0.85 then
            sf_weather.set_weather("rain", math.random())
        else
            sf_weather.set_weather("snow", math.random())
        end

        sf_weather.timer = math.random(WEATHER_MIN, WEATHER_MAX)
    end
end)

------------------------------------------------------------
-- CLOUD COVER + DARKENED SKY
------------------------------------------------------------
minetest.register_globalstep(function()
    for _, player in ipairs(minetest.get_connected_players()) do
        local state = sf_weather.state

        if state == "rain" or state == "snow" or state == "thunder" then
            player:set_sky({
                type = "regular",
                clouds = true,
                sky_color = {
                    day_sky = "#6a6a6a",
                    day_horizon = "#7a7a7a",
                    dawn_sky = "#8a8a8a",
                    dawn_horizon = "#9a9a9a",
                    night_sky = "#1a1a1a",
                    night_horizon = "#2a2a2a",
                }
            })
        else
            player:set_sky({type="regular", clouds=true})
        end
    end
end)
