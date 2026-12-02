local PANEL = {}

local bl = RNDX.DrawBlur
local dr = RNDX.Draw

local stroke = nl.color("stroke")
local primary = nl.color("primary")

function PANEL:Init()
    self.addPaintFunc = function(self, w, h) end
end

function PANEL:Paint(w, h)
    bl(0, 0, w, h, _, 16, 16, 16, 16)
    dr(16, 0, 0, w, h, stroke)
    dr(16, 2, 2, w - 4, h - 4, primary)
    self.addPaintFunc(self, w, h)
end

function PANEL:addPaint(func)
    self.addPaintFunc = func
end
vgui.Register("nl.panel", PANEL, "EditablePanel")