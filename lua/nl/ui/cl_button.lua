local PANEL = {}
local secondary = nl.color("secondary")
local background = nl.color("background")
local text = nl.color("text")
local dr = RNDX.Draw
local cir = RNDX.DrawCircle
local dro = RNDX.DrawOutlined

function PANEL:Init()
    self.settings = {icon = "2tt/ui/close.png"}
    self.addPaintFunc = function(self, w, h) end
    self:SetText("")
    self.hoverStatus = 0
end

function PANEL:Paint(w, h)
    if self:IsHovered() and !(self.hoverStatus > 1) then
        self.hoverStatus = math.Clamp(self.hoverStatus + 4 * FrameTime(), 0, 1)
    elseif !self:IsHovered() and (self.hoverStatus > 0) then
        self.hoverStatus = math.Clamp(self.hoverStatus - 8 * FrameTime(), 0, 1)
    end
    //dr(16, 0, 0, w, h, background)
    dr(16, 0, 0, w, h, Color(secondary.r, secondary.g, secondary.b, self.hoverStatus * 200))
    nl.func.drawIcon(w / 2 - h * .25, h / 2 - h * .25, h * .5, h * .5, text, Material(self.settings.icon))
    self.addPaintFunc(self, w, h)
end

function PANEL:set(icon)
    self.settings.icon = icon
end

vgui.Register("nl.button", PANEL, "DButton")

function nl.button(icon, parent)
    local button = vgui.Create("nl.button", parent)
    button:set(icon)
    return button
end