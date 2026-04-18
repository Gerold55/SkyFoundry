sf_weather = {
    state = "clear", -- clear, rain, snow, thunder
    intensity = 0,
    timer = 0,
}

function sf_weather.set_weather(state, intensity)
    sf_weather.state = state
    sf_weather.intensity = intensity or 1
end

function sf_weather.get_weather()
    return sf_weather.state, sf_weather.intensity
end
