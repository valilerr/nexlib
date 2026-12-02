local PANEL = {}
local stroke = nl.color("stroke")
local primary = nl.color("primary")
local secondary = nl.color("secondary")
local text = nl.color("text")
local darkText = nl.color("darkText")
local dr = RNDX.Draw
local dro = RNDX.DrawOutlined
local bl = RNDX.DrawBlur
local txt = draw.SimpleText

local dragSystem = {
    activePanel = nil,
    startPos = {x = 0, y = 0},
    offset = {x = 0, y = 0}
}

hook.Remove('OnContextMenuOpen', 'Arko.Frame.Input')
hook.Remove('OnContextMenuClose', 'Arko.Frame.Input')

local function drag(panel)
    panel.dragPanel = vgui.Create('DButton', panel)
    panel.dragPanel.Paint = nil
    panel.dragPanel:SetText('')
    panel.dragPanel:SetCursor('sizeall')
    panel.dragPanel:SetSize(panel:GetWide(), sh * .02)
    panel.dragPanel.OnMousePressed = function(self, mouseCode)
        if mouseCode == MOUSE_LEFT then
            local panelPosX, panelPosY = panel:GetPos()
            panel.posBeforeDrag = {x = panelPosX, y = panelPosY}
            dragSystem.activePanel = panel
            local mouseX, mouseY = gui.MousePos()
            local panelX, panelY = panel:GetPos()
            
            dragSystem.startPos = {x = panelX, y = panelY}
            dragSystem.offset = {
                x = mouseX - panelX,
                y = mouseY - panelY
            }
            
            self:MouseCapture(true)
            self:SetCursor("sizeall")
            
            self:SetZPos(9999)
            self:SetAlpha(220)
        elseif mouseCode == MOUSE_RIGHT then
            local startTime = SysTime()
            panel.Think = function()
                local currentX, currentY = panel:GetPos()
                local elapsed = SysTime() - startTime
                local progress = math.Clamp(elapsed / 0.2, 0, 1)
                if panel.posBeforeDrag != nil then
                    panel:SetPos(
                        Lerp(progress, currentX, panel.posBeforeDrag.x),
                        Lerp(progress, currentY, panel.posBeforeDrag.y)
                    )
                end

                if progress == 1 then
                    panel.Think = nil
                end
            end
        end
    end

    panel.dragPanel.OnMouseReleased = function(self, mouseCode)
        dragSystem.activePanel = nil
        self:MouseCapture(false)
        self:SetCursor('sizeall')
            
        self:SetZPos(0)
        self:SetAlpha(255)
        panel:SetAlpha(255)
    end

    panel.dragPanel.Think = function()
        if dragSystem.activePanel ~= panel or not IsValid(panel) then return end
        
        local panel = dragSystem.activePanel
        local mouseX, mouseY = gui.MousePos()
        
        local newX = mouseX - dragSystem.offset.x
        local newY = mouseY - dragSystem.offset.y
        
        newX = math.Clamp(newX, 0, sw - panel:GetWide())
        newY = math.Clamp(newY, 0, sh - panel:GetTall())
        
        local currentX, currentY = panel:GetPos()
        panel:SetPos(
            Lerp(0.1, currentX, newX),
            Lerp(0.1, currentY, newY)
        )
        panel:SetAlpha(200)
    end
end

function PANEL:Init()
    self.settings = {
        closeBtn = true,
        draggable = true,
        title = "NexLib",
        subtitle = "Frame"
    }
    self.addPaintFunc = function(self, w, h) end

    if self.settings.closeBtn then
        self.clsBtn = vgui.Create("nl.button", self)
        self.clsBtn:SetSize(sh * .02, sh * .02)
        self.clsBtn.DoClick = function() nl.func.animateAlpha(self, .2, "close") end
    end
    if self.settings.draggable then
        drag(self)
    end
    nl.func.animateAlpha(self, .2, "open")
end

function PANEL:Paint(w, h)
    if IsValid(self.clsBtn) then
        self.clsBtn:SetPos(w - sh * .02 - 2, 2)
    end
    if IsValid(self.dragPanel) then
        self.dragPanel:SetSize(w - sh * .02, sh * .02)
    end
    bl(0, 0, w, h, _, 16, 16, 16, 16)
    dr(16, 0, 0, w, h, stroke)
    dr(16, 2, 2, w - 4, h - 4, primary)
    dro(16, 2, 2, w - 4, sh * .02, secondary, 2)
    local _, titleH = nl.func.getTextSize(self.settings.title, "nl.font.16")
    txt(self.settings.title, "nl.font.16", sw * .005, 2 + sh * .01 - titleH / 2, text)
    local subTitleW, subTitleH = nl.func.getTextSize(self.settings.subtitle, "nl.font.14")
    txt(self.settings.subtitle, "nl.font.14", w / 2 - subTitleW / 2, 2 + sh * .01 - subTitleH / 2, darkText)
    self.addPaintFunc(self, w, h)
end

function PANEL:addPaint(func)
    self.addPaintFunc = func
end

function PANEL:set(title, subtitle, closeBtn, draggable)
    self.settings.closeBtn = closeBtn
    self.settings.draggable = draggable
    self.settings.title = title
    self.settings.subtitle = subtitle
end

vgui.Register("nl.frame", PANEL, "EditablePanel")

function nl.frame(title, subtitle, closeBtn, draggable, parent)
    local frame = vgui.Create("nl.frame", parent)
    frame:set(title, subtitle, closeBtn, draggable)
    return frame
end