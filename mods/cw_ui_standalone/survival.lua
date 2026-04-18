-- survival_inventory.lua

local ARMOR_ICONS = {
    helmet = "cw_icon_helmet.png",
    chestplate = "cw_icon_chestplate.png",
    leggings = "cw_icon_leggings.png",
    boots = "cw_icon_boots.png",
    shield = "cw_icon_shield.png"
}

function sf_ui.show_survival_inventory(player)
    local name = player:get_player_name()

    local fs = [[
        formspec_version[6]
        size[16,10]
    ]]

    -- SkyFoundry tab bar
    fs = fs .. sf_ui.render_tabs("inv", player)

    -- SkyFoundry background
    fs = fs .. sf_ui.box(0,0,16,10,sf_ui.style.bg)

    -- Armor section
    local ax, ay = 0.5, 1.2
    for i, key in ipairs({"helmet", "chestplate", "leggings", "boots", "shield"}) do
        local y = ay + (i-1) * 1.30
        fs = fs .. ("image[%0.2f,%0.2f;1,1;%s]"):format(ax, y, ARMOR_ICONS[key] or "")
        fs = fs .. ("list[current_player;armor;%0.2f,%0.2f;1,1;%d]"):format(ax, y, i-1)
        fs = fs .. ("label[%0.2f,%0.2f;%s]"):format(ax + 1.2, y + 0.5, key:gsub("^%l", string.upper))
    end

    -- Crafting grid
    local craft_x, craft_y = 6.5, 1.2
    fs = fs .. ("label[%f,%f;Crafting]"):format(craft_x, craft_y - 0.4)
    fs = fs .. ("list[current_player;craft;%0.2f,%0.2f;2,2;]"):format(craft_x, craft_y)

    -- Output slot
    fs = fs .. ("list[current_player;craftpreview;%0.2f,%0.2f;1,1;]"):format(craft_x + 2.3, craft_y + 0.8)

    -- Recipe book button
    fs = fs .. ("image_button[%0.2f,%0.2f;0.8,0.8;cw_recipe_book_button.png;cw_open_recipes;]"):
        format(craft_x + 1.8, craft_y + 2.2)

    -- Player inventory
    fs = fs .. ("list[current_player;main;%0.2f,%0.2f;9,3;9]"):format(3.5, 6.0)
    fs = fs .. ("list[current_player;main;%0.2f,%0.2f;9,1;0]"):format(3.5, 9.0)

    minetest.show_formspec(name, "sf_ui:inv", fs)
end
