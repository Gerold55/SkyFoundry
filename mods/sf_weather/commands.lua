minetest.register_chatcommand("weather", {
    params = "<clear|rain|snow|thunder> [duration]",
    description = "Set the weather (Minecraft-style)",
    privs = {server = true},

    func = function(name, param)
        local args = {}
        for word in param:gmatch("%S+") do
            table.insert(args, word)
        end

        local wtype = args[1]
        local duration = tonumber(args[2]) or 120

        if not wtype then
            return false, "Usage: /weather <clear|rain|snow|thunder> [duration]"
        end

        wtype = wtype:lower()

        if wtype == "clear" then
            sf_weather.set_weather("clear", 0)
        elseif wtype == "rain" then
            sf_weather.set_weather("rain", 1)
        elseif wtype == "snow" then
            sf_weather.set_weather("snow", 1)
        elseif wtype == "thunder" then
            sf_weather.set_weather("thunder", 1)
        else
            return false, "Unknown weather type: " .. wtype
        end

        sf_weather.timer = duration
        return true, "Weather set to " .. wtype .. " for " .. duration .. " seconds."
    end
})
