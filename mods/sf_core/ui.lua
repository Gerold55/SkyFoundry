-- sf_core/ui.lua
local mod = sf_core
local S = mod.S

function sf_core.ui_header(title)
    return "size[8,9]" ..
           "bgcolor[#101010BB;true]" ..
           "label[0.2,0.2;" .. minetest.formspec_escape(title) .. "]"
end

minetest.register_craftitem(mod.id("questbook"), {
    description = S("SkyFoundry Quest Book"),
    inventory_image = "sf_core_questbook.png",

    on_use = function(itemstack, user, pointed_thing)
        minetest.show_formspec(
            user:get_player_name(),
            "sf_core:questbook",
            sf_core.ui_header("SkyFoundry Quest Book") ..
            "label[0.2,1;This is a placeholder.]" ..
            "label[0.2,1.5;Real quests coming soon.]"
        )
    end,
})
