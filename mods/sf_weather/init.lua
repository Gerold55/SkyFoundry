------------------------------------------------------------
-- SkyFoundry Weather System
-- Loads all weather modules in correct order
------------------------------------------------------------

local modpath = minetest.get_modpath("sf_weather")

-- Core API (weather state, setters/getters)
dofile(modpath .. "/api.lua")

-- Weather state machine (random cycles, timers)
dofile(modpath .. "/states.lua")

-- Rain rendering + logic
dofile(modpath .. "/rain.lua")

-- Snow rendering + logic
dofile(modpath .. "/snow.lua")

dofile(modpath .. "/abm.lua")

dofile(modpath .. "/commands.lua")

minetest.log("action", "[sf_weather] Weather system initialized.")


