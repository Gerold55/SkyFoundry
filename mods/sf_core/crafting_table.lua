function sf_core.show_crafting_table(player)
    local name = player:get_player_name()
    local inv = player:get_inventory()

    -- Expand crafting grid to 3×3
    inv:set_size("craft", 9)

    local craft_x, craft_y = 4.5, 1.2
    local fs = ""

    fs = fs .. "formspec_version[6]size[12,10]"
    fs = fs .. ("label[%f,%f;Crafting Table]"):format(craft_x, craft_y - 0.4)

    -- 3×3 crafting grid
    fs = fs .. ("list[current_player;craft;%0.2f,%0.2f;3,3;]"):
        format(craft_x, craft_y)

    -- Output slot
    fs = fs .. ("list[current_player;craftpreview;%0.2f,%0.2f;1,1;]"):
        format(craft_x + 3.6, craft_y + 1.2)

    -- Main inventory (3 rows × 9)
    fs = fs .. "list[current_player;main;1,6;9,3;9]"

    -- Hotbar (9 slots)
    fs = fs .. "list[current_player;main;1,9.5;9,1;0]"

    minetest.show_formspec(name, "sf_core:crafting_table", fs)
end
