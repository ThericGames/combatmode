---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabTargetLock.lua — OPTIONS TAB — target lock
---------------------------------------------------------------------------------------
--  What it does: Wires the Target Lock tab (tab id "targetlock"): Target Lock and Cycle Lock
--  keybinds, Target Lock Behavior, Auto Target Lock dropdown, the Target Lock Marker toggle
--  (its cog opens the position editor) and the While Locked checklist (camera pull /
--  hide focus frame).
--  Architecture / how it works:
--    • DB.char: targetLockBehavior (toggle / switch / crosshair), autoTargetLockOnAttack +
--      supportModeAutoTargetLock (one dropdown: Off / Enemies / Enemies + allies; Off <-> on
--      confirms a reload).
--    • DB.global: hideFocusFrame (FocusFrameVisibility), showTargetLockMarker,
--      autofocusLockedTarget (each Extras entry keeps its own boolean).
--    • Keybinds go through TryApplyBindingChange + AssignNamedKeybind; everything here is
--      disabled while Reticle Targeting is off.
--  Does not: Own the lock logic (BindingOverrides, TargetingMacroBuilder) or the marker.
--  Related: UI/Options/Tabs/TabReticleTargeting.lua, Core/ClickCasting/BindingOverrides.lua,
--  Core/ClickCasting/TargetingMacroBuilder.lua, Core/Crosshair/FocusNameplateMarker.lua,
--  UI/Editors/TargetLockMarkerEditor.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local GetBindingKey = _G.GetBindingKey

-- Lua stdlib
local ipairs = _G.ipairs
local table = _G.table

local UI = CM.UI

local TARGET_LOCK_BEHAVIOR_VALUES = {
  toggle = L["Toggle"],
  switch = L["Switch Target"],
  crosshair = L["Toggle (Crosshair Only)"],
}
local TARGET_LOCK_BEHAVIOR_ORDER = { "toggle", "crosshair", "switch" }

local RELOAD_CONFIRM = L["A UI Reload is required when making this change. Proceed?"]

-- Auto Target Lock: char.autoTargetLockOnAttack (master) + char.supportModeAutoTargetLock (allies).
local AUTO_LOCK_VALUES = {
  off = L["Off"],
  enemies = L["Enemies"],
  all = L["Enemies + allies (Support Mode)"],
}
local AUTO_LOCK_ORDER = { "off", "enemies", "all" }

-- While Locked checklist: each entry keeps its own saved boolean (all global).
local LOCK_EXTRA_VALUES = {
  camera = L["Pull camera to target"],
  focusFrame = L["Hide Blizzard focus frame"],
}
local LOCK_EXTRA_ORDER = { "camera", "focusFrame" }

local function MotionSicknessOn()
  return CM.MotionSicknessProtectionOn and CM.MotionSicknessProtectionOn() == true
end

local function LockExtraOn(id)
  local g = CM.DB.global
  if id == "camera" then
    return g.autofocusLockedTarget == true
  end
  return CM.DbBool(g.hideFocusFrame, false)
end

local function ToggleLockExtra(id)
  local g = CM.DB.global
  local value = not LockExtraOn(id)
  if id == "focusFrame" then
    g.hideFocusFrame = value
    CM.ApplyFocusFrameVisibility()
    return
  end
  -- The camera pull needs Reticle Targeting and no Motion Sickness Protection. Ignore the click
  -- rather than save a dead setting.
  if not CM.DB.char.reticleTargeting or MotionSicknessOn() then
    return
  end
  g.autofocusLockedTarget = value
  if CM.SyncTargetFocusFromFocusUnit then
    CM.SyncTargetFocusFromFocusUnit()
  end
end

local function LockExtraSummary()
  local names = {}
  for _, id in ipairs(LOCK_EXTRA_ORDER) do
    if LockExtraOn(id) then
      names[#names + 1] = LOCK_EXTRA_VALUES[id]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

local function ReticleTargetingNotice()
  if not CM.DB.char.reticleTargeting then
    return L["Requires Reticle Targeting"]
  end
  return nil
end

UI.Options.AddTab({
  id = "targetlock",
  label = L["Target Lock"],
  newFeatureFlag = true,
  build = function(ctx)
    ctx:Header(L["TARGET LOCK"])
    ctx:Description({
      text = L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."],
      warning = L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."],
    })

    ctx:Keybind({
      label = L["Target Lock Keybind"],
      desc = L["Lock the reticle to a target, preventing it from swapping."],
      get = function()
        return (GetBindingKey("Combat Mode - Toggle Focus Target"))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["target lock keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Toggle Focus Target", key)
        end)
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Keybind({
      label = L["Cycle Lock - Next"],
      desc = L["Moves Target Lock to the next nearby target."],
      get = function()
        return GetBindingKey("Combat Mode - Cycle Focus Next")
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["cycle focus next keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Cycle Focus Next", key)
        end)
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Keybind({
      label = L["Cycle Lock - Previous"],
      desc = L["Moves Target Lock to the previous nearby target."],
      get = function()
        return GetBindingKey("Combat Mode - Cycle Focus Previous")
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["cycle focus previous keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Cycle Focus Previous", key)
        end)
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["Target Lock Behavior"],
      desc = L["What the Target Lock key does when you press it."],
      helpTooltip = {
        title = L["Target Lock Behavior"],
        stacked = true,
        lines = {
          {
            label = L["Toggle"],
            value = L["Locks your target, or the unit under the crosshair. Tap again to unlock."],
          },
          {
            label = L["Toggle (Crosshair Only)"],
            value = L["Locks only the unit under the crosshair. Tap again to unlock. With no lock and nothing under the crosshair, it clears your target."],
          },
          {
            label = L["Switch Target"],
            value = L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."],
          },
        },
      },
      newFeatureFlag = true,
      values = TARGET_LOCK_BEHAVIOR_VALUES,
      order = TARGET_LOCK_BEHAVIOR_ORDER,
      get = function()
        local mode = CM.DB.char.targetLockBehavior
        return TARGET_LOCK_BEHAVIOR_VALUES[mode] and mode or "toggle"
      end,
      set = function(value)
        CM.DB.char.targetLockBehavior = value
        CM.ApplyToggleFocusTargetBinding()
        -- Click-cast Toggle Focus actions use the same behaviour.
        CM.RefreshClickCastMacros()
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["Auto Target Lock"],
      keywords = "auto lock on attack enemies allies",
      desc = L["Locks targets you attack or heal."],
      helpTooltip = {
        title = L["Auto Target Lock"],
        stacked = true,
        lines = {
          {
            label = AUTO_LOCK_VALUES.off,
            value = L["Target Lock only engages when you press its key."],
            warning = L["Switching between Off and the other options reloads the UI."],
          },
          {
            label = AUTO_LOCK_VALUES.enemies,
            value = L["Locks the enemy you attack."],
          },
          {
            label = AUTO_LOCK_VALUES.all,
            value = L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."],
          },
        },
      },
      charSpecific = true,
      values = AUTO_LOCK_VALUES,
      order = AUTO_LOCK_ORDER,
      get = function()
        if not CM.DbBool(CM.DB.char.autoTargetLockOnAttack, false) then
          return "off"
        end
        return CM.DbBool(CM.DB.char.supportModeAutoTargetLock, true) and "all" or "enemies"
      end,
      set = function(value)
        local wasOn = CM.DbBool(CM.DB.char.autoTargetLockOnAttack, false)
        local on = value ~= "off"
        local function Write()
          CM.DB.char.autoTargetLockOnAttack = on
          if on then
            CM.DB.char.supportModeAutoTargetLock = value == "all"
          end
        end
        if on == wasOn then
          -- Only the ally part changes: no reload, just rebuild the Support Mode texts.
          Write()
          if CM.ApplySupportModeBinding then
            CM.ApplySupportModeBinding()
          end
          if CM.RefreshClickCastMacros then
            CM.RefreshClickCastMacros()
          end
          return
        end
        UI.Confirm(RELOAD_CONFIRM, function()
          Write()
          CM.ReloadUI()
        end, true)
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Toggle({
      label = L["Target Lock Marker"],
      desc = L["Marks the locked target's nameplate."],
      keywords = "target lock marker nameplate position offset move drag",
      newFeatureFlag = true,
      cog = {
        tooltip = L["Marker Position"],
        func = function()
          CM.OpenTargetLockMarkerEditor()
        end,
      },
      get = function()
        return CM.DB.global.showTargetLockMarker ~= false
      end,
      set = function(value)
        CM.DB.global.showTargetLockMarker = value
        if CM.ClearFocusNameplateMarker then
          CM.ClearFocusNameplateMarker()
        end
        if value and CM.UpdateFocusNameplateMarker then
          CM.UpdateFocusNameplateMarker()
        end
      end,
      disabled = function()
        return not CM.DB.char.reticleTargeting
      end,
      watermarkWhenDisabled = ReticleTargetingNotice,
    })
    ctx:Dropdown({
      label = L["While Locked"],
      keywords = "hide focus frame target lock focus locked target autofocus",
      desc = L["Optional extras that go with Target Lock."],
      helpTooltip = {
        title = L["While Locked"],
        stacked = true,
        lines = {
          {
            label = LOCK_EXTRA_VALUES.camera,
            value = L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."],
            warning = L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."],
          },
          {
            label = LOCK_EXTRA_VALUES.focusFrame,
            value = L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."],
          },
        },
      },
      multi = true,
      values = LOCK_EXTRA_VALUES,
      order = LOCK_EXTRA_ORDER,
      isOn = LockExtraOn,
      toggle = ToggleLockExtra,
      summary = LockExtraSummary,
      get = LockExtraSummary,
    })
  end,
})
