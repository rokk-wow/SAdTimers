local addonName = ...
local SAdCore = LibStub("SAdCore-1")
local addon = SAdCore:GetAddon(addonName)

-- English
addon.locale.enEN = {
    optionsTitle = "Options",
    instructionsHeader = "Instructions",
    instructionsText = "To create a timer in a macro, use the following commands:\n\n     /buttontimer <seconds> <spell name>\n\n     /bt <seconds> <spell name>\n\n\nExample:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Appearance",
    fontColor = "Font Color",
    fontColorTooltip = "Color of the timer text",
    colorUnder5 = "Color Under 6 Seconds",
    colorUnder5Tooltip = "Color when timer is between 3 and 6 seconds",
    colorUnder3 = "Color Under 3 Seconds",
    colorUnder3Tooltip = "Color when timer is under 3 seconds",
    decimalMode = "Decimal Display",
    decimalModeTooltip = "How to display decimal places",
    decimalWhole = "Whole Numbers",
    decimalAlways = "Show Tenths/Sec",
    decimalUnder2 = "Show Tenths/Sec Under 2 Seconds",
    backgroundColor = "Background Color",
    backgroundColorTooltip = "Background color with transparency"
}

-- Spanish
addon.locale.esES = {
}

addon.locale.esMX = addon.locale.esES

-- Portuguese
addon.locale.ptBR = {
}

-- French
addon.locale.frFR = {
}

-- German
addon.locale.deDE = {
}

-- Russian
addon.locale.ruRU = {
}
