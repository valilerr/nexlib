nl.fonts = {}

function nl.fonts.create(name, font, size, opts)
    local f = {font = font, size = math.floor(size / 900 * ScrH())}
    table.insert(f, opts)
    return surface.CreateFont(name, f)
end

for i = nl.cfg("minFontSize"), nl.cfg("maxFontSize") do
    nl.fonts.create("nl.font." .. i, nl.cfg("defaultFont"), i, {extended = true, antialias = true})
end