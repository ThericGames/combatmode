---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabSupportMode.lua — OPTIONS TAB — Support Mode
---------------------------------------------------------------------------------------
--  What it does: Support Mode keybind (a toggle, or a hold with Hold Support Mode Key), Self-Cast
--  keybind (a hold), the support bar page and nameplates dropdowns, then Prioritize Crosshair
--  Target and the Cycle Lock Order dropdown. An unbound Support Mode key disables it. (Auto Lock
--  Allies is in the Auto Target Lock dropdown on the Target Lock tab; the vignette is always on.)
--  (The Support crosshair color and texture are on the Crosshair tab: Crosshair Appearance editor and Reaction Colors:
--  textures.)
--  Architecture / how it works:
--    • onSelect/onDeselect → CM.SetSupportModeOptionsPreview: the crosshair and vignette in the
--      Support Mode look while the tab is open.
--    • DB.char.supportMode* (per character). Every setter re-stores the secure key
--      (CM.ApplySupportModeBinding) and rebuilds the click-cast macros
--      (CM.RefreshClickCastMacros); both queue themselves in combat.
--    • Rows are disabled with a notice while Reticle Targeting is off (the mode needs its
--      click-cast proxies).
--    • Cycle Lock Order writes supportModeCycleNPCs + supportModeCycleGroupOrder together.
--  Does not: Own the secure state, build macro text or write CVars.
--  Related: Core/ClickCasting/{SupportMode,BindingOverrides,TargetingMacroBuilder}.lua,
--  Core/Runtime/CVarManager.lua, Constants/DatabaseDefaults.lua, UI/Options/OptionsPanel.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local GetBindingKey = _G.GetBindingKey

-- Lua stdlib
local string = _G.string
local tonumber = _G.tonumber

local UI = CM.UI

local BIND_NAME = "Combat Mode - Support Mode"
local SELF_BIND_NAME = "Combat Mode - Support Mode Self Cast"

-- char.supportModeNameplateMode (applied by CM.SyncSupportModeNameplates in CVarManager).
local NAMEPLATE_VALUES = {
  keep = L["Don't Change"],
  friendly = L["Friendly Only"],
  all = L["Friendly and Enemy"],
  none = L["Hide All"],
}
local NAMEPLATE_ORDER = { "keep", "friendly", "all", "none" }

-- Stored as "p<page>" in the dropdown; the DB keeps the number (0 = no page swap).
local PAGE_VALUES = { p0 = L["Don't Swap"] }
local PAGE_ORDER = { "p0" }
for page = 2, tonumber(_G.NUM_ACTIONBAR_PAGES) or 6 do
  local id = "p" .. page
  PAGE_VALUES[id] = string.format(L["Page %d"], page)
  PAGE_ORDER[#PAGE_ORDER + 1] = id
end

-- Cycle Lock Order: one dropdown over char.supportModeCycleNPCs + supportModeCycleGroupOrder.
local CYCLE_ORDER_VALUES = {
  nearest = L["Nearest players"],
  nearestAll = L["Nearest, including NPCs and pets"],
  group = L["Group order"],
  groupAll = L["Group order, including pets"],
}
local CYCLE_ORDER_ORDER = { "nearest", "nearestAll", "group", "groupAll" }
local CYCLE_ORDER_MODES = {
  nearest = { npcs = false, group = false },
  nearestAll = { npcs = true, group = false },
  group = { npcs = false, group = true },
  groupAll = { npcs = true, group = true },
}

local function CycleOrderMode()
  local npcs = CM.DbBool(CM.DB.char.supportModeCycleNPCs, false)
  local group = CM.DbBool(CM.DB.char.supportModeCycleGroupOrder, false)
  if group then
    return npcs and "groupAll" or "group"
  end
  return npcs and "nearestAll" or "nearest"
end

local function ReticleTargetingOff()
  return not CM.DB.char.reticleTargeting
end

local function ReticleTargetingNotice()
  if ReticleTargetingOff() then
    return L["Requires Reticle Targeting"]
  end
  return nil
end

--- Re-stores the secure key and rebuilds both macro texts of every click-cast button.
local function Apply()
  if CM.ApplySupportModeBinding then
    CM.ApplySupportModeBinding()
  end
  if CM.RefreshClickCastMacros then
    CM.RefreshClickCastMacros()
  end
end

UI.Options.AddTab({
  id = "supportmode",
  label = L["Support Mode"],
  onSelect = function()
    CM.SetSupportModeOptionsPreview(true)
  end,
  onDeselect = function()
    CM.SetSupportModeOptionsPreview(false)
  end,
  build = function(ctx)
    ctx:Header(L["SUPPORT MODE"])
    ctx:Description({
      text = L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."],
    })

    ctx:Keybind({
      label = L["Support Mode Keybind"],
      desc = L["Tap to toggle Support Mode on or off."],
      get = function()
        return (GetBindingKey(BIND_NAME))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["support mode keybinding"], function()
          CM.AssignNamedKeybind(BIND_NAME, key)
          Apply()
        end)
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Toggle({
      label = L["Hold Support Mode Key"],
      desc = L["Support Mode stays on only while you hold its key."],
      helpTooltip = {
        title = L["Hold Support Mode Key"],
        stacked = true,
        lines = {
          {
            label = L["On"],
            value = L["Support Mode turns on when you press the key and off when you release it."],
          },
          { label = L["Off"], value = L["Each press turns Support Mode on or off."] },
        },
      },
      charSpecific = true,
      newFeatureFlag = true,
      get = function()
        return CM.DbBool(CM.DB.char.supportModeHold, false)
      end,
      set = function(value)
        CM.DB.char.supportModeHold = value and true or false
        -- The key's snippet reads this from an attribute (stored after combat when in combat).
        if CM.ApplySupportModeBinding then
          CM.ApplySupportModeBinding()
        end
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Keybind({
      label = L["Self-Cast Keybind"],
      desc = L["Hold to cast helpful click-casts on yourself."],
      helpTooltip = {
        title = L["Self-Cast Keybind"],
        text = L["Your target and Target Lock don't change."],
      },
      get = function()
        return (GetBindingKey(SELF_BIND_NAME))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["support mode self-cast keybinding"], function()
          CM.AssignNamedKeybind(SELF_BIND_NAME, key)
          Apply()
        end)
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["Support Bar Page"],
      desc = L["The action bar shown in Support Mode."],
      helpTooltip = {
        title = L["Support Bar Page"],
        text = L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."],
      },
      charSpecific = true,
      values = PAGE_VALUES,
      order = PAGE_ORDER,
      get = function()
        local id = "p" .. (tonumber(CM.DB.char.supportModePage) or 0)
        return PAGE_VALUES[id] and id or "p0"
      end,
      set = function(value)
        CM.DB.char.supportModePage = tonumber(string.sub(value, 2)) or 0
        Apply()
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["Nameplates"],
      desc = L["Which nameplates show in Support Mode."],
      helpTooltip = {
        title = L["Nameplates"],
        text = L["Your normal nameplate settings come back when you leave Support Mode."],
      },
      charSpecific = true,
      values = NAMEPLATE_VALUES,
      order = NAMEPLATE_ORDER,
      get = function()
        local mode = CM.DB.char.supportModeNameplateMode
        return NAMEPLATE_VALUES[mode] and mode or "friendly"
      end,
      set = function(value)
        CM.DB.char.supportModeNameplateMode = value
        if CM.SyncSupportModeNameplates then
          CM.SyncSupportModeNameplates()
        end
        -- "Don't Change" also leaves the pet and minion nameplates alone.
        if CM.RefreshSupportModePetNameplates then
          CM.RefreshSupportModePetNameplates()
        end
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Toggle({
      label = L["Prioritize Crosshair Target"],
      desc = L["Favors the ally under your crosshair."],
      helpTooltip = {
        title = L["Prioritize Crosshair Target"],
        stacked = true,
        lines = {
          {
            label = L["On"],
            value = L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."],
          },
          { label = L["Off"], value = L["Your selected target comes first."] },
        },
      },
      charSpecific = true,
      get = function()
        return CM.DbBool(CM.DB.char.supportModeCrosshairFirst, false)
      end,
      set = function(value)
        CM.DB.char.supportModeCrosshairFirst = value and true or false
        Apply()
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["Cycle Lock Order"],
      keywords = "group order roster nearest pets npcs",
      desc = L["How the Cycle Lock keys pick the next ally in Support Mode."],
      helpTooltip = {
        title = L["Cycle Lock Order"],
        stacked = true,
        lines = {
          {
            label = CYCLE_ORDER_VALUES.nearest,
            value = L["The closest players."],
            warning = L["While NPCs and pets are left out, friendly pet nameplates are hidden."],
          },
          {
            label = CYCLE_ORDER_VALUES.nearestAll,
            value = L["The closest friendly units, including NPCs and pets."],
          },
          {
            label = CYCLE_ORDER_VALUES.group,
            value = L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."],
            warning = L["While NPCs and pets are left out, friendly pet nameplates are hidden."],
          },
          {
            label = CYCLE_ORDER_VALUES.groupAll,
            value = L["Group order, with pets after the group."],
          },
        },
      },
      charSpecific = true,
      values = CYCLE_ORDER_VALUES,
      order = CYCLE_ORDER_ORDER,
      get = CycleOrderMode,
      set = function(value)
        local mode = CYCLE_ORDER_MODES[value] or CYCLE_ORDER_MODES.nearest
        CM.DB.char.supportModeCycleNPCs = mode.npcs
        CM.DB.char.supportModeCycleGroupOrder = mode.group
        -- Apply also sets the pet and minion nameplates (CM.RefreshSupportModePetNameplates).
        Apply()
        -- The cycle buttons' Support Mode text is stored by this, not by the macro refresh.
        if CM.ApplyCycleFocusBindings then
          CM.ApplyCycleFocusBindings()
        end
        -- Group order: whether Cycle Lock presses stop on pets (Ally Cycle's lockPets attribute).
        if CM.ApplyAllyCycleBindings then
          CM.ApplyAllyCycleBindings()
        end
      end,
      disabled = ReticleTargetingOff,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
  end,
})
