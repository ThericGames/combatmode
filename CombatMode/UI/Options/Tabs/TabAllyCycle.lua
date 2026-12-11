---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabAllyCycle.lua — OPTIONS TAB — Ally Cycle + HUD
---------------------------------------------------------------------------------------
--  What it does: Up/Down keybinds, the Cycle Through checklist, Keep Ally After Harm, and the
--  Ally HUD show/position/scale/distance. Unbound keys disable.
--  Architecture / how it works:
--    • DB.global.allyCycle; onSelect/onDeselect → SetAllyCycleOptionsPreview.
--    • Cycle Through (multi dropdown): Yourself = not skipPlayer + ApplyAllyCycleBindings
--      (secure attribute); Your Pet / Other Players' Pets → CM.SetAllyCycleExtraUnits.
--    • Ally HUD toggle → showHud (off greys out Position / Scale / Distance). Distance → padding.
--    • Keep Ally After Harm → SetAllyCycleRestoreAfterHarm + RefreshClickCastMacros.
--  Does not: Own secure roster or build click-cast macrotext.
--  Related: Core/AllyCycle/{Cycle,Target,HealthBar,Motion,HUD,AllyCycle}.lua, Constants/DatabaseDefaults.lua,
--  Core/ClickCasting/TargetingMacroBuilder.lua, UI/Options/OptionsPanel.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local GetBindingKey = _G.GetBindingKey

local UI = CM.UI

local function AllyCycleDb()
  if not CM.DB.global.allyCycle then
    CM.DB.global.allyCycle = {
      showHud = true,
      hudSide = "BOTTOM",
      scale = 1.0,
      padding = 24,
      skipPlayer = true,
      extraUnits = "playerPet",
      restoreAllyAfterHarm = false,
      restoreAllyAfterHarmSet = false,
    }
  end
  return CM.DB.global.allyCycle
end

local HUD_SIDE_VALUES = {
  TOP = L["Top"],
  BOTTOM = L["Bottom"],
}
local HUD_SIDE_ORDER = { "TOP", "BOTTOM" }

-- Cycle Through checklist: "self" is the inverse of skipPlayer; the pets are extraUnits.
local CYCLE_VALUES = {
  self = L["Yourself"],
  playerPet = L["Your Pet"],
  partyPets = L["Other Players' Pets"],
}
local CYCLE_ORDER = { "self", "playerPet", "partyPets" }

local function CycleSelected()
  local playerPet, partyPets = CM.GetAllyCycleExtraUnits()
  return {
    self = not (CM.IsAllyCycleSkipPlayer and CM.IsAllyCycleSkipPlayer()),
    playerPet = playerPet,
    partyPets = partyPets,
  }
end

local function CycleOn(id)
  return CycleSelected()[id] == true
end

local function ToggleCycle(id)
  local set = CycleSelected()
  set[id] = not set[id]
  if id == "self" then
    AllyCycleDb().skipPlayer = not set.self
    if CM.ApplyAllyCycleBindings then
      CM.ApplyAllyCycleBindings()
    end
    return
  end
  local keys = {}
  for _, key in ipairs(CYCLE_ORDER) do
    if key ~= "self" and set[key] then
      keys[#keys + 1] = key
    end
  end
  CM.SetAllyCycleExtraUnits(table.concat(keys, ","))
end

local function CycleSummary()
  local set = CycleSelected()
  local names = {}
  for _, key in ipairs(CYCLE_ORDER) do
    if set[key] then
      names[#names + 1] = CYCLE_VALUES[key]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

local function HudHidden()
  return AllyCycleDb().showHud == false
end

local function ApplyHud()
  if CM.ApplyAllyCycleHUDLayout then
    CM.ApplyAllyCycleHUDLayout()
  end
  if CM.RefreshAllyCycleHUD then
    CM.RefreshAllyCycleHUD()
  end
end

UI.Options.AddTab({
  id = "allycycle",
  label = L["Ally Cycle"],
  onSelect = function()
    if CM.SetAllyCycleOptionsPreview then
      CM.SetAllyCycleOptionsPreview(true)
    end
  end,
  onDeselect = function()
    if CM.SetAllyCycleOptionsPreview then
      CM.SetAllyCycleOptionsPreview(false)
    end
  end,
  build = function(ctx)
    ctx:Header({ text = L["ALLY CYCLE"] })

    ctx:Description({
      text = L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."],
    })

    ctx:Keybind({
      label = L["Ally Cycle - Next"],
      desc = L["Target the next group member."],
      get = function()
        return GetBindingKey(CM.AllyCycleBindUp or "Combat Mode - Ally Cycle Next")
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["ally cycle next keybinding"], function()
          CM.AssignNamedKeybind(CM.AllyCycleBindUp or "Combat Mode - Ally Cycle Next", key)
          if CM.ApplyAllyCycleBindings then
            CM.ApplyAllyCycleBindings()
          end
          if CM.RefreshClickCastMacros then
            CM.RefreshClickCastMacros()
          end
        end)
      end,
    })
    ctx:Keybind({
      label = L["Ally Cycle - Previous"],
      desc = L["Target the previous group member."],
      get = function()
        return GetBindingKey(CM.AllyCycleBindDown or "Combat Mode - Ally Cycle Previous")
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["ally cycle previous keybinding"], function()
          CM.AssignNamedKeybind(CM.AllyCycleBindDown or "Combat Mode - Ally Cycle Previous", key)
          if CM.ApplyAllyCycleBindings then
            CM.ApplyAllyCycleBindings()
          end
          if CM.RefreshClickCastMacros then
            CM.RefreshClickCastMacros()
          end
        end)
      end,
    })
    ctx:Dropdown({
      label = L["Cycle Through"],
      keywords = "skip player self pets party pets",
      desc = L["Who else Ally Cycle can stop on besides your group."],
      helpTooltip = {
        title = L["Cycle Through"],
        stacked = true,
        lines = {
          {
            label = CYCLE_VALUES.self,
            value = L["Includes you in the cycle."],
          },
          {
            label = CYCLE_VALUES.playerPet,
            value = L["Includes your own pet, after the group."],
          },
          {
            label = CYCLE_VALUES.partyPets,
            value = L["Includes the pets of everyone else in your party or raid, after the group."],
          },
        },
      },
      multi = true,
      values = CYCLE_VALUES,
      order = CYCLE_ORDER,
      isOn = CycleOn,
      toggle = ToggleCycle,
      summary = CycleSummary,
      get = CycleSummary,
    })
    ctx:Toggle({
      label = L["Keep Ally After Harm"],
      desc = L["Re-targets your ally after a harmful spell."],
      helpTooltip = {
        title = L["Keep Ally After Harm"],
        text = L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."],
      },
      get = function()
        return CM.IsAllyCycleRestoreAfterHarm and CM.IsAllyCycleRestoreAfterHarm()
      end,
      set = function(value)
        if CM.SetAllyCycleRestoreAfterHarm then
          CM.SetAllyCycleRestoreAfterHarm(value)
        end
        if CM.RefreshClickCastMacros then
          CM.RefreshClickCastMacros()
        end
      end,
      disabled = function()
        return CM.DB.char.autoTargetLockOnAttack == true
      end,
      watermarkWhenDisabled = function()
        if CM.DB.char.autoTargetLockOnAttack == true then
          return L["Disabled while Auto Target Lock is on"]
        end
        return nil
      end,
    })

    ctx:Gap()
    ctx:Toggle({
      label = L["Show Ally HUD"],
      desc = L["Shows a unit frame for the selected group member."],
      get = function()
        return AllyCycleDb().showHud ~= false
      end,
      set = function(value)
        AllyCycleDb().showHud = value
        ApplyHud()
      end,
    })
    ctx:Dropdown({
      label = L["Position"],
      desc = L["Where the Ally HUD sits relative to the crosshair."],
      values = HUD_SIDE_VALUES,
      order = HUD_SIDE_ORDER,
      get = function()
        return AllyCycleDb().hudSide or "BOTTOM"
      end,
      set = function(value)
        AllyCycleDb().hudSide = value
        ApplyHud()
      end,
      disabled = HudHidden,
    })
    ctx:Slider({
      label = L["Scale"],
      desc = L["Scales the size of the Ally HUD."],
      min = 0.5,
      max = 1.5,
      step = 0.05,
      default = 1,
      get = function()
        return AllyCycleDb().scale or 1
      end,
      set = function(value)
        AllyCycleDb().scale = value
        ApplyHud()
      end,
      disabled = HudHidden,
    })
    ctx:Slider({
      label = L["Distance"],
      desc = L["Distance between the Ally HUD and the crosshair."],
      min = 0,
      max = 128,
      step = 1,
      default = 24,
      get = function()
        local v = AllyCycleDb().padding
        if v == nil then
          v = 24
        end
        return v
      end,
      set = function(value)
        AllyCycleDb().padding = value
        ApplyHud()
      end,
      disabled = HudHidden,
    })
  end,
})
