nl = nl or {
    init = {},
    core = {},
    modules = {},
    addons = {},
    ui = {}
}

function nl.init.file(file_path)
    if string.find(file_path, "sh_") then
        if SERVER then
            AddCSLuaFile(file_path)
            include(file_path)
        else
            include(file_path)
        end
    elseif string.find(file_path, "sv_") then
        if SERVER then
            include(file_path)
        end
    else
        if SERVER then
            AddCSLuaFile(file_path)
        else
            include(file_path)
        end
    end
end

function nl.init.folder(folder_path)
    local files, dirs = file.Find(folder_path .. "/*", "LUA")

    for _, f in ipairs(files) do
        nl.init.file(folder_path .. '/' .. f)
    end

    for _, d in ipairs(dirs) do
        nl.init.folder(folder_path .. '/' .. d)
    end
end

function nl.msg(prefix, text, tab)
    tab = tab or 0
    tab = string.rep(" ", tab)

    text = " " .. text

    MsgC(tab, Color(75, 200, 75), prefix, Color(255, 255, 255), text)
end

function nl.msgError(prefix, text, tab)
    tab = tab or 0
    tab = string.rep(" ", tab)

    MsgC(tab, Color(200, 75, 75), prefix, Color(255, 255, 255), text)
end

function nl.core.run()
    nl.msg("Core", "Loading...", 2)
    nl.init.folder("nl/core")
    nl.msg("", "Loaded!\n", 0)
end

function nl.modules.run()
    nl.msg("Modules", "Loading...", 2)
    nl.init.folder("nl/modules")
    nl.msg("", "Loaded!\n", 0)
end

function nl.ui.run()
    nl.msg("UI", "Loading...", 2)
    nl.init.folder("nl/ui")
    nl.msg("", "Loaded!\n", 0)
end

function nl.addons.run()
    nl.msg("Addons", "Loading...\n", 0)
    local _, addons = file.Find("nexlib_addons/*", "LUA")
    for _, addon in ipairs(addons) do
        nl.init.file("nexlib_addons/" .. addon .. "/sh_init.lua")
    end
end

function nl.run()
    local st = SysTime()
    nl.msg("NexLib [0.1]",  "Loading...\n", 0)
    nl.init.file("nl/sh_cfg.lua")
    nl.core.run()
    nl.modules.run()
    nl.ui.run()
    nl.msg("NexLib", "Loaded in " .. math.Round(SysTime() - st, 3) .. " sec.\n", 0)
    nl.addons.run()
end

nl.run()