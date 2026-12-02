nl.config = {
    ["minFontSize"] = 8,
    ["maxFontSize"] = 100,
    ["defaultFont"] = "Montserrat Medium",
    ["relateW"] = 1920,
    ["relateH"] = 1080,
    ["colors"] = {
        ["primary"] = Color(11, 15, 18, 220),
        ["secondary"] = Color(36, 36, 36, 200),
        ["stroke"] = Color(25, 25, 25, 100),
        ["text"] = Color(96, 128, 128),
        ["darkText"] = Color(75, 107, 107),
        ["background"] = Color(50, 50, 50, 200),
    },
}

function nl.cfg(el)
    if nl.config[el] then
        return nl.config[el]
    else
        nl.msgError("Config", "Attempt to get invalid cfg element\n", 0)
    end
end

function nl.color(color)
    local colors = nl.cfg("colors")
    if colors[color] then
        return colors[color]
    else
        nl.msgError("Config", "Attempt to get invalid color\n", 0)
    end
end