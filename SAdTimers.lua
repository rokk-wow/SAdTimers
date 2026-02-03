local addonName = ...
local SAdCore = LibStub("SAdCore-1")
local addon = SAdCore:GetAddon(addonName)

addon.sadCore.savedVarsGlobalName = "SAdTimers_Settings_Global"
addon.sadCore.savedVarsPerCharName = "SAdTimers_Settings_Char"
addon.sadCore.compartmentFuncName = "SAdTimers_Compartment_Func"

function addon:Initialize()
    self.author = "Rôkk-Wyrmrest Accord"

    self:AddSettingsPanel("main", {
        controls = {
            {
                type = "getFrame",
                name = "mainButton",
                onClick = self.GetFrame
            },
        }
    })
end

-- addon.sadCore.releaseNotes = {
--     version = "1.1",
--     notes = {
--         "v1_1_chat_bubbles"
--     }
-- }

function addon:GetFrame()
    if self.framePickerActive then
        self:StopFramePicker()
        self:Info("Frame picker disabled.")
    else
        self:StartFramePicker()
        self:Info("Frame picker enabled. Hover over and click any frame to see its name.")
    end
end

function addon:StartFramePicker()
    self.framePickerActive = true
    
    if not self.framePickerFrame then
        self.framePickerFrame = CreateFrame("Frame", "SAdTimers_FramePickerFrame", UIParent)
        self.framePickerFrame:SetAllPoints()
        self.framePickerFrame:SetFrameStrata("TOOLTIP")
        self.framePickerFrame:EnableMouse(true)
        
        local highlight = self.framePickerFrame:CreateTexture(nil, "OVERLAY")
        highlight:SetColorTexture(0, 1, 0, 0.3)
        self.framePickerFrame.highlight = highlight
        
        local tooltip = CreateFrame("Frame", nil, self.framePickerFrame, "BackdropTemplate")
        tooltip:SetSize(300, 60)
        tooltip:SetBackdrop({
            bgFile = "Interface/Tooltips/UI-Tooltip-Background",
            edgeFile = "Interface/Tooltips/UI-Tooltip-Border",
            tile = true, tileSize = 16, edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 }
        })
        tooltip:SetBackdropColor(0, 0, 0, 0.9)
        tooltip:Hide()
        
        local text = tooltip:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        text:SetPoint("CENTER")
        text:SetJustifyH("LEFT")
        text:SetWordWrap(true)
        text:SetWidth(280)
        tooltip.text = text
        
        self.framePickerFrame.tooltip = tooltip
        
        self.framePickerFrame:SetScript("OnUpdate", function(frame)
            local mouseFocus = GetMouseFocus()
            if mouseFocus and mouseFocus ~= frame then
                local frameName = mouseFocus:GetName() or "Anonymous Frame"
                
                highlight:ClearAllPoints()
                highlight:SetAllPoints(mouseFocus)
                highlight:Show()
                
                tooltip.text:SetText("Frame: " .. frameName)
                tooltip:ClearAllPoints()
                tooltip:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 100)
                tooltip:Show()
            else
                highlight:Hide()
                tooltip:Hide()
            end
        end)
        
        self.framePickerFrame:SetScript("OnMouseDown", function(frame, button)
            if button == "LeftButton" then
                local mouseFocus = GetMouseFocus()
                if mouseFocus and mouseFocus ~= frame then
                    local frameName = mouseFocus:GetName() or "Anonymous Frame"
                    print("Selected Frame: " .. frameName)
                    addon:Info("Selected Frame: " .. frameName)
                    addon:StopFramePicker()
                end
            elseif button == "RightButton" then
                addon:StopFramePicker()
                addon:Info("Frame picker cancelled.")
            end
        end)
    end
    
    self.framePickerFrame:Show()
end

function addon:StopFramePicker()
    self.framePickerActive = false
    if self.framePickerFrame then
        self.framePickerFrame:Hide()
        self.framePickerFrame.highlight:Hide()
        self.framePickerFrame.tooltip:Hide()
    end
end

function addon:CreateTimerCommand(seconds, frameName)
    if not seconds or not frameName then
        self:Info("Usage: /sadui timer <seconds> <frameName>")
        self:Info("Example: /sadui timer 20 MultiBarBottomLeftButton11")
        return
    end
    
    seconds = tonumber(seconds)
    if not seconds or seconds <= 0 then
        self:Info("Invalid duration. Please specify a positive number of seconds.")
        return
    end
    
    local targetFrame = _G[frameName]
    if not targetFrame then
        self:Info("Frame '" .. frameName .. "' not found.")
        return
    end
    
    self:CreateOrResetTimer(targetFrame, seconds, frameName)
end

function addon:CreateOrResetTimer(targetFrame, duration, frameName)
    local timerFrame = self.activeTimers[frameName]
    
    if timerFrame then
        timerFrame.remainingTime = duration
        if duration <= 2 then
            timerFrame.text:SetText(string.format("%.1f", duration))
        else
            timerFrame.text:SetText(string.format("%.0f", duration))
        end
        
        if timerFrame.ticker then
            timerFrame.ticker:Cancel()
        end
        
        timerFrame.ticker = self:StartTimerTicker(timerFrame)
    else
        timerFrame = self:CreateTimerFrame(targetFrame, duration)
        self.activeTimers[frameName] = timerFrame
        timerFrame.frameName = frameName
    end
end

function addon:CreateTimerFrame(targetFrame, duration)
    local timerFrame = CreateFrame("Frame", nil, targetFrame)
    timerFrame:SetSize(targetFrame:GetWidth(), targetFrame:GetHeight())
    timerFrame:SetPoint("CENTER", targetFrame, "CENTER", 0, 0)
    timerFrame:SetFrameStrata("HIGH")
    timerFrame:SetFrameLevel(targetFrame:GetFrameLevel() + 10)
    
    local bg = timerFrame:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints(timerFrame)
    bg:SetColorTexture(0, 0, 0, 0.85)
    timerFrame.bg = bg
    
    local text = timerFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    text:SetPoint("CENTER", timerFrame, "CENTER", 0, 0)
    text:SetTextColor(1.0, 0.733, 0.0, 1)
    if duration <= 2 then
        text:SetText(string.format("%.1f", duration))
    else
        text:SetText(string.format("%.0f", duration))
    end
    
    local selectedFont = self:GetValue("options", "font") or "Interface/AddOns/SAdUI/Media/Fonts/FiraMonoMedium.ttf"
    text:SetFont(selectedFont, 24, "OUTLINE")
    
    timerFrame.text = text
    timerFrame.remainingTime = duration
    
    timerFrame.ticker = self:StartTimerTicker(timerFrame)
    
    return timerFrame
end

function addon:StartTimerTicker(timerFrame)
    return C_Timer.NewTicker(0.1, function()
        timerFrame.remainingTime = timerFrame.remainingTime - 0.1
        
        if timerFrame.remainingTime <= 0 then
            timerFrame.text:SetText("0")
            timerFrame.text:SetTextColor(1, 0, 0, 1)
            
            if timerFrame.ticker then
                timerFrame.ticker:Cancel()
                timerFrame.ticker = nil
            end
            
            C_Timer.After(0.5, function()
                timerFrame:Hide()
                if timerFrame.frameName then
                    addon.activeTimers[timerFrame.frameName] = nil
                end
            end)
        else
            if timerFrame.remainingTime <= 2 then
                timerFrame.text:SetText(string.format("%.1f", timerFrame.remainingTime))
            else
                timerFrame.text:SetText(string.format("%.0f", timerFrame.remainingTime))
            end
            
            if timerFrame.remainingTime <= 3 then
                timerFrame.text:SetTextColor(1, 0, 0, 1)
            elseif timerFrame.remainingTime <= 6 then
                timerFrame.text:SetTextColor(1, 1, 0, 1)
            else
                timerFrame.text:SetTextColor(1.0, 0.733, 0.0, 1)
            end
        end
    end)
end
