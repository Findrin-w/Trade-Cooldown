-- TradeCooldown Addon for WotLK 3.3.5a
-- Adds a short cooldown to the Trade button when the OTHER player changes items or money

local f = CreateFrame("Frame")
local cooldown = 3 -- seconds
local nextEnable = 0

local tradeButton = TradeFrameTradeButton

local function DisableTradeButton()
    tradeButton:Disable()
    tradeButton:SetText("Wait...")
end

local function EnableTradeButton()
    tradeButton:Enable()
    tradeButton:SetText("Trade")
end

local function StartCooldown()
    DisableTradeButton()
    nextEnable = GetTime() + cooldown
    f:SetScript("OnUpdate", function()
        if GetTime() >= nextEnable then
            EnableTradeButton()
            f:SetScript("OnUpdate", nil)
        else
            local remain = math.ceil(nextEnable - GetTime())
            tradeButton:SetText("Wait " .. remain)
        end
    end)
end

-- Detect changes in the trade window
f:RegisterEvent("TRADE_TARGET_ITEM_CHANGED") -- when the other player changes items
f:RegisterEvent("TRADE_MONEY_CHANGED")       -- when money is changed

f:SetScript("OnEvent", function(self, event, ...)
    if event == "TRADE_TARGET_ITEM_CHANGED" or event == "TRADE_MONEY_CHANGED" then
        StartCooldown()
    end
end)
