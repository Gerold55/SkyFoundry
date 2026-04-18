sf_exnihilo = {
    crook_drops = {},
}

-- Register crook drop chances for a node
function sf_exnihilo.register_crook_drop(node_name, drops)
    sf_exnihilo.crook_drops[node_name] = drops
end
