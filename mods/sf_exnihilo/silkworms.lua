local S = minetest.get_translator("sf_exnihilo")

------------------------------------------------------------
-- INFESTED LEAVES NODE
------------------------------------------------------------
minetest.register_node("sf_exnihilo:leaves_infested", {
    description = S("Infested Leaves"),
    drawtype = "allfaces_optional",
    waving = 1,
    tiles = {"sf_leaves_infested.png"},
    paramtype = "light",

    groups = {
        snappy = 3,
        flammable = 2,
        leaves = 1,
        oddly_breakable_by_hand = 1,
        infested_leaves = 1,
    },

    --------------------------------------------------------
    -- NORMAL DROP: string (from sf_core)
    --------------------------------------------------------
    drop = {
        max_items = 1,
        items = {
            {items = {"sf_core:string"}, rarity = 1},
        }
    },

    --------------------------------------------------------
    -- CROOK: bonus string
    --------------------------------------------------------
    after_dig_node = function(pos, oldnode, oldmeta, digger)
        if not digger then return end

        local wield = digger:get_wielded_item()
        local def = wield:get_definition()

        if def.groups and def.groups.crook then
            -- 50% chance for bonus string
            if math.random() < 0.50 then
                minetest.add_item(pos, "sf_core:string")
            end
        end
    end,
})
