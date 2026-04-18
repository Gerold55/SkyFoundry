minetest.register_craft({
    output = "sf_core:slab_oak 6",
    recipe = {
        {"sf_core:planks_oak", "sf_core:planks_oak", "sf_core:planks_oak"},
    }
})

minetest.register_craft({
    output = "sf_core:planks_oak 4",
    recipe = {
        {"sf_core:log_oak"},
    }
})

minetest.register_craft({
    output = "sf_core:stairs_planks_oak 4",
    recipe = {
        {"sf_core:planks_oak", "", ""},
        {"sf_core:planks_oak", "sf_core:planks_oak", ""},
        {"sf_core:planks_oak", "sf_core:planks_oak", "sf_core:planks_oak"},
    }
})
