local _, ns = ...
local L = ns.L

----------------------------------------------------------------------
-- Bandage button: uses your best bandage in one click, and shows how
-- long "Recently Bandaged" still lasts.
----------------------------------------------------------------------

-- Bandages, worst first: item ID and the First Aid skill needed to use
-- it (Wowhead WoW Forever tooltips, 29 November 2026).
ns.BANDAGES = {
    { 1251, 1 },     -- Linen Bandage
    { 2581, 20 },    -- Heavy Linen Bandage
    { 3530, 50 },    -- Wool Bandage
    { 3531, 75 },    -- Heavy Wool Bandage
    { 6450, 100 },   -- Silk Bandage
    { 6451, 125 },   -- Heavy Silk Bandage
    { 8544, 150 },   -- Mageweave Bandage
    { 8545, 175 },   -- Heavy Mageweave Bandage
    { 14529, 200 },  -- Runecloth Bandage
    { 14530, 225 },  -- Heavy Runecloth Bandage
}

-- Debuff put on you by every bandage.
ns.RECENTLY_BANDAGED = 11196

local SIZE = 40
local WHITE = "Interface\\Buttons\\WHITE8X8"
local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"

local button
local pendingUpdate = false

-- The best bandage in your bags that your First Aid skill lets you use:
-- item ID and count, or nil.
function ns.BestBandage()
    local skill = ns.GetProfessionSkill()
    if not skill then
        return nil
    end
    for i = #ns.BANDAGES, 1, -1 do
        local itemID, needed = ns.BANDAGES[i][1], ns.BANDAGES[i][2]
        if skill >= needed then
            local count = C_Item and C_Item.GetItemCount and C_Item.GetItemCount(itemID) or 0
            if count and count > 0 then
                return itemID, count
            end
        end
    end
    return nil
end

local function IsSecret(v)
    return issecretvalue ~= nil and v ~= nil and issecretvalue(v) or false
end

-- Seconds left on "Recently Bandaged", or nil when you do not have it
-- (or when the game hides the aura's timing).
function ns.RecentlyBandagedLeft()
    local aura
    if C_UnitAuras and C_UnitAuras.GetPlayerAuraBySpellID then
        local ok, data = pcall(C_UnitAuras.GetPlayerAuraBySpellID, ns.RECENTLY_BANDAGED)
        aura = ok and data or nil
    end
    if not aura and C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
        for i = 1, 40 do
            local ok, data = pcall(C_UnitAuras.GetAuraDataByIndex, "player", i, "HARMFUL")
            if not ok or not data then
                break
            end
            if not IsSecret(data.spellId) and data.spellId == ns.RECENTLY_BANDAGED then
                aura = data
                break
            end
        end
    end
    if not aura or IsSecret(aura.expirationTime) or not aura.expirationTime or aura.expirationTime == 0 then
        return nil
    end
    local left = aura.expirationTime - GetTime()
    return left > 0 and left or nil
end

----------------------------------------------------------------------
-- Button
----------------------------------------------------------------------

local function SavePosition()
    local left, top = button:GetLeft(), button:GetTop()
    if left and top then
        ns.db.bandagePos = { left, top }
    end
end

local function RestorePosition()
    button:ClearAllPoints()
    local pos = ns.db.bandagePos
    if pos then
        button:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", pos[1], pos[2])
    else
        button:SetPoint("CENTER", UIParent, "CENTER", 0, -180)
    end
end

local function UpdateTimer()
    if not button then
        return
    end
    local left = ns.RecentlyBandagedLeft()
    if left then
        button.timer:SetText(string.format("%d", math.ceil(left)))
        button.icon:SetDesaturated(true)
    else
        button.timer:SetText("")
        button.icon:SetDesaturated(false)
    end
end

local function ShowTooltip(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if self.itemID then
        GameTooltip:SetItemByID(self.itemID)
    else
        GameTooltip:SetText(L["BANDAGE_TITLE"])
    end
    local left = ns.RecentlyBandagedLeft()
    if left then
        GameTooltip:AddLine(string.format(L["BANDAGE_WAIT"], math.ceil(left)), 0.93, 0.42, 0.35)
    end
    GameTooltip:AddLine(L["BANDAGE_HINT"], 0.7, 0.7, 0.72, true)
    GameTooltip:Show()
end

local function Build()
    button = CreateFrame("Button", "FirstAidAssistantBandageButton", UIParent, "SecureActionButtonTemplate, BackdropTemplate")
    button:SetSize(SIZE, SIZE)
    button:SetFrameStrata("LOW") -- below the addon windows, which are MEDIUM
    button:SetFrameLevel(50)
    button:SetClampedToScreen(true)
    button:SetBackdrop({ bgFile = WHITE, edgeFile = WHITE, edgeSize = 1 })
    button:SetBackdropColor(0, 0, 0, 0.6)
    button:SetBackdropBorderColor(0.86, 0.30, 0.32, 1)
    button:RegisterForClicks("AnyUp", "AnyDown")
    button:SetAttribute("type", "item")
    -- Left click bandages you, right click bandages your target.
    button:SetAttribute("unit1", "player")
    button:SetAttribute("unit2", "target")
    -- Shift + click only moves the button: no action with Shift held.
    button:SetAttribute("shift-type*", "")
    -- Shift is kept for moving the button: a click with Shift held does
    -- nothing (an action type with no handler).
    button:SetAttribute("shift-type*", "none")

    button.icon = button:CreateTexture(nil, "ARTWORK")
    button.icon:SetPoint("TOPLEFT", 1, -1)
    button.icon:SetPoint("BOTTOMRIGHT", -1, 1)
    button.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    button.count = button:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
    button.count:SetPoint("BOTTOMRIGHT", -2, 2)

    button.timer = button:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    button.timer:SetPoint("CENTER")
    button.timer:SetTextColor(1, 0.82, 0.3)

    -- Shift + drag moves it (out of combat).
    button:SetMovable(true)
    button:RegisterForDrag("LeftButton")
    button:SetScript("OnDragStart", function(self)
        if IsShiftKeyDown() and not InCombatLockdown() then
            self:StartMoving()
        end
    end)
    button:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SavePosition()
    end)

    button:SetScript("OnEnter", ShowTooltip)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local elapsed = 0
    button:SetScript("OnUpdate", function(_, dt)
        elapsed = elapsed + dt
        if elapsed >= 0.2 then
            elapsed = 0
            UpdateTimer()
        end
    end)

    RestorePosition()
    button:Hide()
end

-- Picks the bandage and shows or hides the button. Attributes and
-- visibility of a secure button can only change out of combat, so in
-- combat this waits for the fight to end.
function ns.UpdateBandageButton()
    if not ns.db then
        return
    end
    if not button then
        Build()
    end
    if InCombatLockdown() then
        pendingUpdate = true
        UpdateTimer()
        return
    end
    pendingUpdate = false
    local itemID, count = ns.BestBandage()
    if not ns.db.bandageButton or not itemID then
        button.itemID = nil
        button:SetAttribute("item", nil)
        button:Hide()
        return
    end
    button.itemID = itemID
    button:SetAttribute("item", "item:" .. itemID)
    button.icon:SetTexture(ns.GetItemIcon(itemID) or QUESTION)
    button.count:SetText(count > 1 and count or "")
    button:Show()
    UpdateTimer()
end

function ns.ResetBandagePosition()
    ns.db.bandagePos = nil
    if button and not InCombatLockdown() then
        RestorePosition()
    end
end

local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event, unit)
    if event == "UNIT_AURA" then
        if unit == "player" then
            UpdateTimer()
        end
        return
    end
    if event == "PLAYER_REGEN_ENABLED" and not pendingUpdate then
        return
    end
    ns.UpdateBandageButton()
end)
for _, event in ipairs({ "PLAYER_LOGIN", "BAG_UPDATE_DELAYED", "SKILL_LINES_CHANGED", "PLAYER_REGEN_ENABLED",
                         "UNIT_AURA", "GET_ITEM_INFO_RECEIVED", "ITEM_DATA_LOAD_RESULT" }) do
    pcall(events.RegisterEvent, events, event)
end
