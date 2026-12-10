---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabReticleTargeting.lua — OPTIONS TAB — reticle targeting
---------------------------------------------------------------------------------------
--  What it does: Wires the Reticle Targeting dropdown (Off / Standard / Strict Crosshair;
--  to or from Off = reload + ConfigReticleTargeting), macroInjectionClickCastOnly, then the
--  sections Targeting Indicators (Target Outline, Selection Circle), Spell Rules (exclude /
--  cast-at-crosshair / Party Wheel spell multi-selects) and Macro Composer (the macros shelf).
--  The CVar and macro-preline editors live on Advanced; Target Lock has its own tab
--  (TabTargetLock.lua).
--  Architecture / how it works:
--    • DB.char: reticleTargeting + strictCrosshair (one dropdown, mapped by
--      CM.Get/StoreReticleTargetingMode; no strict entry under a custom preline),
--      macroInjectionClickCastOnly, stickyCrosshair, excludeFromTargetingSpells,
--      castAtCursorSpells.
--    • Party Wheel Spells (under Cast At Crosshair): char.partyWheelSpells (spell-ID CSV) →
--      CM.PartyWheelRefresh(true) (Core/RadialMenu/PartyWheel.lua) re-routes the bar keys; disabled
--      without Reticle Targeting or with Click Casting Only.
--    • DB.global: reticleOutline (Target Outline: Outline CVars via
--      CM.ApplyReticleOutlineCVars), selectionCircleMode (Selection Circle dropdown:
--      circle / name CVars via CM.ApplyReticleSelectionCircleCVars).
--    • macroInjectionClickCastOnly disabled/forced when ThirdPartyActionBarsActive.
--    • Spell lists stored as spell-ID CSV; membership in TargetingMacroBuilder.
--    • Macros shelf: round icons of ACM-built macros (CM.EnumerateComposedMacros);
--      drag/click = PickupMacro, right-click edits, "+" opens the Macro Composer.
--  Does not: Own CVar override table UI (ReticleCVarEditor*), Target Lock options
--  (TabTargetLock.lua) or secure proxies.
--  Related: Core/Runtime/CVarManager.lua, Core/ClickCasting/BindingOverrides.lua,
--  Core/ClickCasting/TargetingMacroBuilder.lua, UI/Options/Tabs/TabTargetLock.lua,
--  UI/Options/SpellMultiSelect.lua, UI/Options/Tabs/TabAdvanced.lua,
--  UI/Editors/ReticleCVarEditorPanel.lua,
--  UI/Editors/TargetingMacroPrelinesEditor.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local CreateFrame = _G.CreateFrame
local InCombatLockdown = _G.InCombatLockdown
local PickupMacro = _G.PickupMacro

-- Lua stdlib
local floor = _G.math.floor
local format = _G.string.format
local max = _G.math.max
local min = _G.math.min
local strtrim = _G.strtrim
local unpack = _G.unpack

local UI = CM.UI
local C = UI.Colors

local SELECTION_CIRCLE_VALUES = {
  target = L["Any Hard Target"],
  locked = L["Locked Target Only"],
  soft = L["Soft Target (Blizzard)"],
  hidden = L["Hidden"],
}
local SELECTION_CIRCLE_ORDER = { "target", "locked", "soft", "hidden" }

local RELOAD_CONFIRM = L["A UI Reload is required when making this change. Proceed?"]

local RETICLE_MODE_VALUES = {
  off = L["Off"],
  standard = L["Standard"],
  strict = L["Strict Crosshair"],
}

local function ReticleModeOrder()
  if CM.HasCustomTargetingPreline() then
    return { "off", "standard" }
  end
  return { "off", "standard", "strict" }
end

local function ReticleModeTooltip()
  local strictWarning =
    L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."]
  if CM.HasCustomTargetingPreline() then
    strictWarning = L["Your custom targeting preline is in use"]
  end
  return {
    title = L["Reticle Targeting Behavior"],
    stacked = true,
    lines = {
      {
        label = L["Off"],
        value = L["Tab-targeting as the game normally does it."],
        warning = L["Switching to or from Off reloads the UI."],
      },
      {
        label = L["Standard"],
        value = L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."],
      },
      {
        label = L["Strict Crosshair"],
        value = L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."],
        warning = strictWarning,
      },
    },
  }
end

--- Standard and Strict Crosshair swap live; turning Reticle Targeting on or off needs a reload.
local function SetReticleTargetingMode(mode)
  local current = CM.GetReticleTargetingMode()
  if mode == current then
    return
  end
  if mode ~= "off" and current ~= "off" then
    CM.StoreReticleTargetingMode(mode)
    CM.ApplyStrictCrosshairCVar()
    CM.RefreshClickCastMacros()
    -- The cycle keys' texts are not click-cast macros.
    CM.ApplyCycleFocusBindings()
    return
  end
  UI.Confirm(RELOAD_CONFIRM, function()
    CM.StoreReticleTargetingMode(mode)
    CM.ConfigReticleTargeting(mode == "off" and "blizzard" or "combatmode")
    CM.ReloadUI()
  end, true)
end

-- Reticle Targeting Macros shelf: icons of the player's ACM-built macros. Dragging (or
-- clicking) one picks the real WoW macro up so it can be dropped on an action bar slot.
local SHELF_ICON = 36
local SHELF_GAP = 10
local SHELF_ROW_GAP = 10
local SHELF_ROWS = 2

local function BuildMacroShelf(parent, width, onHeight)
  local perRow = max(1, floor((width + SHELF_GAP) / (SHELF_ICON + SHELF_GAP)))
  local capacity = perRow * SHELF_ROWS
  local rowH = SHELF_ICON + SHELF_ROW_GAP
  local shelf = CreateFrame("Frame", nil, parent)
  shelf:SetSize(width, rowH)

  -- "+" at the end of the list: opens the composer. Standard control surface (gradient fill +
  -- outline), fully rounded, with the same plus glyph as the option sliders' step buttons.
  local plus = CreateFrame("Button", nil, shelf)
  plus:SetSize(SHELF_ICON, SHELF_ICON)
  UI.StyleControl(plus, nil, SHELF_ICON / 2)
  local glyph = plus:CreateTexture(nil, "OVERLAY")
  CM.SetAtlas(glyph, "common-icon-plus", true)
  local glyphH = glyph:GetHeight() or 16
  local glyphW = glyph:GetWidth() or 16
  if glyphH > 0 then
    glyph:SetSize(glyphW * 12 / glyphH, 12)
  end
  glyph:SetPoint("CENTER")
  glyph:SetDesaturated(true)
  glyph:SetVertexColor(C.text[1], C.text[2], C.text[3])
  plus:HookScript("OnEnter", function(self)
    self:cmControlHover(true)
  end)
  plus:HookScript("OnLeave", function(self)
    self:cmControlHover(false)
  end)
  plus:SetScript("OnClick", function()
    CM.OpenComposedMacroEditor()
  end)
  UI.AttachTooltip(plus, {
    title = L["Create New Macro"],
    text = L["Write a macro that starts with your Reticle Targeting preline."],
  })

  local more = UI.CreateFontString(shelf, "OVERLAY", UI.Fonts.small, "GameFontNormal")
  more:SetPoint("BOTTOMRIGHT", shelf, "BOTTOMRIGHT", 0, 0)
  more:SetTextColor(unpack(C.textDim))

  local buttons = {}
  local function Pickup(self)
    if InCombatLockdown() then
      return
    end
    if self.macroName then
      PickupMacro(self.macroName)
    end
  end

  local function GetButton(i)
    local button = buttons[i]
    if button then
      return button
    end
    button = CreateFrame("Button", nil, shelf)
    button:SetSize(SHELF_ICON, SHELF_ICON)
    button:RegisterForDrag("LeftButton")
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    button:SetScript("OnDragStart", Pickup)
    button:SetScript("OnClick", function(self, mouseButton)
      if mouseButton == "RightButton" then
        if self.macroName then
          CM.OpenComposedMacroEditor(self.macroName)
        end
      else
        Pickup(self)
      end
    end)

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetAllPoints()
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    local mask = button:CreateMaskTexture()
    local frac = UI.SetCircleMask(mask) or 1
    mask:SetSize(SHELF_ICON / frac, SHELF_ICON / frac)
    mask:SetPoint("CENTER", icon, "CENTER", 0, 0)
    icon:AddMaskTexture(mask)
    button.icon = icon

    local hover = button:CreateTexture(nil, "HIGHLIGHT")
    hover:SetAllPoints()
    hover:SetColorTexture(1, 1, 1, 0.18)
    hover:AddMaskTexture(mask)

    UI.AttachTooltip(button, function()
      return {
        title = button.macroName,
        text = InCombatLockdown() and L["Unavailable in combat."]
          or L["Drag to a button on your action bars to use."],
        -- Tooltip strips inline colors; a line label is drawn in the dim description grey.
        lines = not InCombatLockdown() and { { label = L["Right-click to edit"] } } or nil,
      }
    end)
    buttons[i] = button
    return button
  end

  local function Refresh()
    local list = CM.EnumerateComposedMacros()
    local shown = min(#list, capacity - 1) -- the last slot is always the "+" button
    local function Place(frame, i)
      frame:ClearAllPoints()
      frame:SetPoint(
        "TOPLEFT",
        shelf,
        "TOPLEFT",
        ((i - 1) % perRow) * (SHELF_ICON + SHELF_GAP),
        -floor((i - 1) / perRow) * rowH
      )
    end
    for i = 1, max(#buttons, shown) do
      local macro = list[i]
      if macro and i <= shown then
        local button = GetButton(i)
        Place(button, i)
        button.macroName = macro.name
        button.icon:SetTexture(macro.icon)
        button:Show()
      elseif buttons[i] then
        buttons[i].macroName = nil
        buttons[i]:Hide()
      end
    end
    Place(plus, shown + 1)
    local rows = floor(shown / perRow) + 1
    shelf.visibleHeight = rows * rowH - SHELF_ROW_GAP
    local hidden = #list - shown
    more:SetText(hidden > 0 and format(L["+%d more in /macro"], hidden) or "")
    shelf:SetHeight(shelf.visibleHeight)
    if onHeight then
      onHeight(shelf.visibleHeight)
    end
  end

  UI.Options.RegisterControl({ frame = shelf, height = rowH, Refresh = Refresh })
  Refresh()
  return shelf
end

local MACRO_LABEL = L["Reticle Targeting Macros"] -- search name of the shelf row
local MACRO_DESC =
  L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."]

--- Row holding the full-width shelf. Returns the row frame and its height; `onHeight` is
--- called when the shelf grows or shrinks.
local function BuildMacroShelfRow(parent, width, onHeight)
  local row = CreateFrame("Frame", nil, parent)
  row:SetWidth(width)

  local shelf
  local function Measure()
    local h = 4 + (shelf and shelf.visibleHeight or SHELF_ICON) + 4
    row:SetHeight(h)
    return h
  end

  shelf = BuildMacroShelf(row, width - 16, function()
    onHeight(Measure())
  end)
  shelf:SetPoint("TOPLEFT", row, "TOPLEFT", 8, -4)
  return row, Measure()
end

UI.Options.AddTab({
  id = "reticle",
  label = L["Reticle Targeting"],
  newFeatureFlag = true,
  build = function(ctx)
    ctx:Header(L["RETICLE TARGETING"])
    ctx:Description(
      L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."]
    )
    ctx:Dropdown({
      label = L["Reticle Targeting Behavior"],
      desc = L["Aim at units to target them, instead of Tab."],
      helpTooltip = ReticleModeTooltip,
      values = RETICLE_MODE_VALUES,
      order = ReticleModeOrder,
      charSpecific = true,
      newFeatureFlag = true,
      get = CM.GetReticleTargetingMode,
      set = SetReticleTargetingMode,
    })
    ctx:Toggle({
      label = L["Click Casting Only"],
      desc = L["Apply reticle targeting logic only to Click Casting binds."],
      helpTooltip = {
        title = L["Click Casting Only"],
        text = L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."],
      },
      charSpecific = true,
      confirm = true,
      confirmText = RELOAD_CONFIRM,
      reload = true,
      get = function()
        return CM.DB.char.macroInjectionClickCastOnly
      end,
      set = function(value)
        CM.DB.char.macroInjectionClickCastOnly = value
        CM.ReloadUI()
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting or CM.ThirdPartyActionBarsActive == true
      end,
    })
    ctx:Toggle({
      label = L["Start Auto Attack With Abilities"],
      desc = L["Harmful abilities also start auto attack."],
      helpTooltip = {
        title = L["Start Auto Attack With Abilities"],
        stacked = true,
        lines = {
          {
            label = L["On"],
            value = L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."],
            warning = L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."],
          },
        },
      },
      charSpecific = true,
      newFeatureFlag = true,
      get = function()
        return CM.DbBool(CM.DB.char.startAttackWithAbilities, false)
      end,
      set = function(value)
        CM.DB.char.startAttackWithAbilities = value
        CM.RefreshClickCastMacros()
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
    })
    ctx:Gap()
    ctx:Header({ text = L["TARGETING INDICATORS"] })
    ctx:Description(
      L["Visual indicators that highlight targets in the world for easier identification."]
    )
    ctx:Toggle({
      label = L["Target Outline"],
      desc = L["Show an outline effect on your target."],
      get = function()
        return CM.DB.global.reticleOutline ~= false
      end,
      set = function(value)
        CM.DB.global.reticleOutline = value
        CM.ApplyReticleOutlineCVars()
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting or not CM.IsRetailClient
      end,
      watermarkWhenDisabled = function()
        if not CM.IsRetailClient then
          return L["Only available on Retail"]
        end
        return nil
      end,
    })
    ctx:Dropdown({
      label = L["Selection Circle"],
      desc = L["Which target gets Blizzard's selection circle."],
      helpTooltip = {
        title = L["Selection Circle"],
        stacked = true,
        lines = {
          {
            label = L["Any Hard Target"],
            value = L["The circle under whatever you have targeted, enemy or friendly."],
          },
          { label = L["Locked Target Only"], value = L["The circle only under your Target Lock."] },
          {
            label = L["Soft Target (Blizzard)"],
            value = L["Leaves it to the game."],
            warning = L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."],
          },
          { label = L["Hidden"], value = L["No selection circle."] },
        },
      },
      values = SELECTION_CIRCLE_VALUES,
      order = SELECTION_CIRCLE_ORDER,
      get = function()
        local mode = CM.DB.global.selectionCircleMode
        return SELECTION_CIRCLE_VALUES[mode] and mode or "target"
      end,
      set = function(value)
        CM.DB.global.selectionCircleMode = value
        CM.ApplyReticleSelectionCircleCVars()
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
    })
    ctx:Gap()
    ctx:Header(L["SPELL RULES"])
    ctx:Description(
      L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."]
    )

    ctx:SpellMultiSelect({
      label = L["Excluded Spells"],
      desc = L["Spells that ignore Reticle Targeting."],
      helpTooltip = {
        title = L["Excluded Spells"],
        text = L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."],
      },
      charSpecific = true,
      get = function()
        return CM.DB.char.excludeFromTargetingSpells or ""
      end,
      set = function(value)
        CM.DB.char.excludeFromTargetingSpells = value and strtrim(value) or ""
        if CM.RefreshClickCastMacros then
          CM.RefreshClickCastMacros()
        end
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
    })
    ctx:SpellMultiSelect({
      label = L["Cast At Crosshair"],
      desc = L["Ground spells to cast at the crosshair location."],
      helpTooltip = {
        title = L["Cast At Crosshair"],
        text = L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."],
      },
      charSpecific = true,
      get = function()
        return CM.DB.char.castAtCursorSpells or ""
      end,
      set = function(value)
        CM.DB.char.castAtCursorSpells = value and strtrim(value) or ""
        if CM.RefreshClickCastMacros then
          CM.RefreshClickCastMacros()
        end
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
    })
    ctx:SpellMultiSelect({
      label = L["Party Wheel Spells"],
      desc = L["Helpful spells that open a party targeting wheel while their key is held."],
      helpTooltip = {
        title = L["Party Wheel Spells"],
        stacked = true,
        lines = {
          { label = L["Flick and release"], value = L["Casts on that party member."] },
          { label = L["Return to center"], value = L["Casts on yourself."] },
          {
            label = L["Tap"],
            value = L["Casts on your friendly target, or yourself if none is selected."],
          },
        },
      },
      charSpecific = true,
      spellFilter = CM.PartyWheelIsEligibleSpell,
      get = function()
        return CM.DB.char.partyWheelSpells or ""
      end,
      set = function(value)
        CM.DB.char.partyWheelSpells = value and strtrim(value) or ""
        if CM.PartyWheelRefresh then
          CM.PartyWheelRefresh(true)
        end
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting or CM.DB.char.macroInjectionClickCastOnly
      end,
    })

    ctx:Gap()
    ctx:Header(L["MACRO COMPOSER"])
    ctx:Description(MACRO_DESC)

    -- Macro shelf: a custom row whose height follows the icon rows, so the rest of the tab
    -- (and the scroll content) moves when macros wrap onto a second row.
    local shelfItem
    local lastBase -- visible content height last applied to ctx.content (nil while building)
    local shelfRow, shelfH = BuildMacroShelfRow(ctx.content, ctx.width, function(h)
      if shelfItem and shelfItem.height ~= h then
        shelfItem.height = h
        ctx:Reflow()
        if lastBase then
          local base = -ctx.y - ctx.gap
          ctx.content:SetHeight(ctx.content:GetHeight() + base - lastBase)
          lastBase = base
        end
      end
    end)
    ctx:PlaceFrame(shelfRow, shelfH)
    shelfItem = ctx.items[#ctx.items]
    -- Custom row: add the search metadata ctx:Place would have attached.
    if ctx.search then
      UI.Options.RegisterControl({
        frame = shelfRow,
        height = shelfH,
        search = {
          label = MACRO_LABEL,
          desc = MACRO_DESC,
          tab = ctx.search.tab,
          group = ctx.search.group,
          section = ctx.section,
        },
      })
    end

    lastBase = -ctx.y - ctx.gap
  end,
})
