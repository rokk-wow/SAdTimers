local addonName = ...
local SAdCore = LibStub("SAdCore-1")
local addon = SAdCore:GetAddon(addonName)

addon.sadCore.savedVarsGlobalName = "SAdTimers_Settings_Global"
addon.sadCore.savedVarsPerCharName = "SAdTimers_Settings_Char"
addon.sadCore.compartmentFuncName = "SAdTimers_Compartment_Func"
addon.activeTimers = {}

function addon:Initialize()
    self.author = "Rôkk-Wyrmrest Accord"

    self:AddSettingsPanel("options", {
        title = "optionsTitle",
        controls = {
            {
                type = "header",
                name = "instructionsHeader"
            },
            {
                type = "description",
                name = "instructionsText"
            },
            {
                type = "divider"
            },
            {
                type = "header",
                name = "appearanceHeader"
            },
            {
                type = "colorPicker",
                name = "fontColor",
                default = "#FFBB00FF"
            },
            {
                type = "colorPicker",
                name = "colorUnder5",
                default = "#FFFF00FF"
            },
            {
                type = "colorPicker",
                name = "colorUnder3",
                default = "#FF0000FF"
            },
            {
                type = "dropdown",
                name = "decimalMode",
                default = "under2",
                options = {
                    {value = "whole", label = "decimalWhole"},
                    {value = "always", label = "decimalAlways"},
                    {value = "under2", label = "decimalUnder2"}
                }
            },
            {
                type = "colorPicker",
                name = "backgroundColor",
                default = "#000000D9"
            }
        }
    })

    -- Register slash commands for creating timers
    self:RegisterSlashCommand("buttontimer", self.HandleTimerCommand)
    self:RegisterSlashCommand("bt", self.HandleTimerCommand)
end

function addon:OnActionButtonHover(...)
    if not self.framePickerActive then
        return
    end
    
    local mouseFoci = GetMouseFoci and GetMouseFoci() or {}
    if mouseFoci and #mouseFoci > 0 then
        local targetFrame = mouseFoci[1]
        local frameName = targetFrame:GetName() or nil
    end
end

-- Handle slash commands to create timers on action buttons
function addon:HandleTimerCommand(duration, ...)
    if not duration then
        self:Info("Usage: /buttontimer <seconds> <spell name>")
        self:Info("Example: /buttontimer 20 Renewing Mist")
        return
    end
    
    local seconds = tonumber(duration)
    if not seconds or seconds <= 0 then
        self:Info("Invalid duration. Please specify a positive number of seconds.")
        return
    end
    
    local spellName = strjoin(" ", ...)
    if not spellName or spellName == "" then
        self:Info("Please specify a spell name.")
        self:Info("Example: /buttontimer 20 Renewing Mist")
        return
    end
    
    local frameName = self:FindButtonBySpellName(spellName)
    if not frameName then
        self:Info("Could not find '" .. spellName .. "' on any action button.")
        return
    end
    
    self:CreateTimerCommand(frameName, seconds)
end

function addon:FindButtonBySpellName(spellName)
    local targetTexture = C_Spell.GetSpellTexture(spellName)
    
    if not targetTexture then
        return nil
    end
    
    local buttonPrefixes = {
        "ActionButton",
        "MultiBarBottomLeftButton",
        "MultiBarBottomRightButton", 
        "MultiBarRightButton",
        "MultiBarLeftButton",
        "MultiBar5Button",
        "MultiBar6Button",
        "MultiBar7Button"
    }
    
    for _, prefix in ipairs(buttonPrefixes) do
        for buttonNum = 1, 12 do
            local frameName = prefix .. buttonNum
            local button = _G[frameName]
            
            if button and button.action then
                local actionTexture = GetActionTexture(button.action)
                
                if actionTexture == targetTexture then
                    return frameName
                end
            end
        end
    end
    
    return nil
end

function addon:CreateTimerCommand(frameName, seconds)
    local targetFrame = _G[frameName]
    if not targetFrame then
        return
    end
    
    self:CreateOrResetTimer(targetFrame, seconds, frameName)
end

function addon:UpdateTimerText(text, duration)
    local decimalMode = self:GetValue("options", "decimalMode") or "under2"
    
    if decimalMode == "whole" then
        text:SetText(string.format("%.0f", duration))
    elseif decimalMode == "always" then
        text:SetText(string.format("%.1f", duration))
    else -- under2
        if duration <= 2 then
            text:SetText(string.format("%.1f", duration))
        else
            text:SetText(string.format("%.0f", duration))
        end
    end
end

function addon:CreateOrResetTimer(targetFrame, duration, frameName)
    local timerFrame = self.activeTimers[frameName]
    
    if timerFrame then
        timerFrame.remainingTime = duration
        self:UpdateTimerText(timerFrame.text, duration)
        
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
    timerFrame:SetAllPoints(targetFrame)
    timerFrame:SetFrameStrata("HIGH")
    timerFrame:SetFrameLevel(targetFrame:GetFrameLevel() + 10)
    
    local bg = timerFrame:CreateTexture(nil, "OVERLAY")
    bg:SetAllPoints(timerFrame)
    
    local bgColor = self:GetValue("options", "backgroundColor") or "#000000D9"
    local r, g, b, a = self:HexToRGB(bgColor)
    bg:SetColorTexture(r, g, b, a)
    timerFrame.bg = bg
    
    local text = timerFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    text:SetPoint("CENTER", timerFrame, "CENTER", 0, 0)
    
    local fontColor = self:GetValue("options", "fontColor") or "#FFBB00FF"
    local fr, fg, fb, fa = self:HexToRGB(fontColor)
    text:SetTextColor(fr, fg, fb, fa)
    
    self:UpdateTimerText(text, duration)
    text:SetFont("Fonts\\FRIZQT__.TTF", 24, "OUTLINE")
    
    timerFrame.text = text
    timerFrame.remainingTime = duration
    timerFrame.ticker = self:StartTimerTicker(timerFrame)
    
    timerFrame:Show()
    
    return timerFrame
end

function addon:StartTimerTicker(timerFrame)
    return C_Timer.NewTicker(0.1, function()
        timerFrame.remainingTime = timerFrame.remainingTime - 0.1
        
        if timerFrame.remainingTime <= 0 then
            timerFrame.text:SetText("0")
            local colorUnder3 = addon:GetValue("options", "colorUnder3") or "#FF0000FF"
            local r, g, b, a = addon:HexToRGB(colorUnder3)
            timerFrame.text:SetTextColor(r, g, b, a)
            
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
            addon:UpdateTimerText(timerFrame.text, timerFrame.remainingTime)
            
            if timerFrame.remainingTime <= 3 then
                local colorUnder3 = addon:GetValue("options", "colorUnder3") or "#FF0000FF"
                local r, g, b, a = addon:HexToRGB(colorUnder3)
                timerFrame.text:SetTextColor(r, g, b, a)
            elseif timerFrame.remainingTime <= 6 then
                local colorUnder5 = addon:GetValue("options", "colorUnder5") or "#FFFF00FF"
                local r, g, b, a = addon:HexToRGB(colorUnder5)
                timerFrame.text:SetTextColor(r, g, b, a)
            else
                local fontColor = addon:GetValue("options", "fontColor") or "#FFBB00FF"
                local r, g, b, a = addon:HexToRGB(fontColor)
                timerFrame.text:SetTextColor(r, g, b, a)
            end
        end
    end)
end
