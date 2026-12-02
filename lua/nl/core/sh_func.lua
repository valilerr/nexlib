nl.func = {}
if CLIENT then
    sw, sh = ScrW(), ScrH()
end

function nl.func.lerp(oldValue, newValue, duration, startTime)
    local elapsed = SysTime() - startTime
    local progress = math.Clamp(elapsed / duration, 0, 1)

    return Lerp(progress, oldValue, newValue), progress
end

function nl.func.animateAlpha(panel, duration, opt)
    local startTime = SysTime()
    panel.Think = function()
        if opt == "close" then
            oldAlpha = 255
            newAlpha = 0
        else
            oldAlpha = 0
            newAlpha = 255
        end

        local alpha, progress = nl.func.lerp(oldAlpha, newAlpha, duration, startTime)
        panel:SetAlpha(alpha)

        if progress == 1 then
            if opt == "close" then
                panel:Remove()
            else
                panel.Think = nil
            end
        end
    end
end

function nl.func.animateSize(panel, newSize, duration)
    local startTime = SysTime()
    local oldSize = panel:GetSize()
    panel.Think = function()
        local sizeW, progress1, sizeH, progress2 = nl.func.lerp(oldSize[1], newSize[1], duration, startTime), nl.func.lerp(oldSize[2], newSize[2], duration, startTime)
        panel:SetSize(sizeW, sizeH)

        if progress1 == 1 and progress2 == 1 then
            panel.Think = nil
        end
    end
end

function nl.func.animatePos(panel, newPos, duration)
    local startTime = SysTime()
    local oldPos = panel:GetPos()
    panel.Think = function()
        local posX, progress1, posY, progress2 = nl.func.lerp(oldPos[1], newPos[1], duration, startTime), nl.func.lerp(oldPos[2], newPos[2], duration, startTime)
        panel:SetPos(posX, posY)

        if progress1 == 1 and progress2 == 1 then
            panel.Think = nil
        end
    end
end

function nl.func.lerpColor(oldColor, newColor, duration, startTime)
    local elapsed = SysTime() - startTime
    local progress = math.Clamp(elapsed / duration, 0, 1)

    return Color(Lerp(progress, oldColor.r, newColor.r), Lerp(progress, oldColor.g, newColor.g), Lerp(progress, oldColor.b, newColor.b))
end

function nl.func.drawIcon(x, y, w, h, color, mat)
    surface.SetMaterial(mat)
    surface.SetDrawColor(color)
    surface.DrawTexturedRect(x, y, w, h)
end

function nl.func.getTextSize(text, font)
    surface.SetFont(font)
    local textW, textH = surface.GetTextSize(text)
    return textW, textH
end

function nl.func.approachExp(current, target, speed, dt)
    local t = 1 - math.exp(-speed * dt)
    return current + (target - current) * t
end

function nl.func.findInTable(tab, el)
    pos = 0
    exist = false
    for i, a in ipairs(tab) do
        if a == el then
            pos = i
            exist = true
        end
    end
        
    return exist, pos
end

function nl.func.w(px)
    return px / nl.cfg("relateW") * sw
end

function nl.func.h(px)
    return px / nl.cfg("relateH") * sh
end

function nl.func.easeOutCubic(t)
    return 1 - (1 - t) * (1 - t) * (1 - t)
end

hook.Add("OnScreenSizeChanged", "NC.OnScreenSizeChanged", function(_, _, w, h)
    sw = w
    sh = h
end)