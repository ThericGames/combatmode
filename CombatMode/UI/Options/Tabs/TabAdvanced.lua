---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabAdvanced.lua — OPTIONS TAB — custom Lua + reticle editors
---------------------------------------------------------------------------------------
--  What it does: Wires the Advanced options tab: force-lock and force-unlock
--  Lua, the crosshair situational appearance and condition, and buttons that open
--  the Reticle Targeting CVar editor and Targeting Macro Prelines editor, and
--  the Sounds checklist (one entry per feature that plays cues).
--  Architecture / how it works:
--    • DB.global: customLockCondition, customLockConditionOnce, customCondition,
--      customConditionOnce, crosshairSituationalCondition,
--      crosshairSituationalAppearance, soundMouseLook, soundTargetLock,
--      soundRadialMenu, soundAllyCycle. Widgets only read/write those keys;
--      the sound sites check them through CM.IsSoundEnabled (Runtime.lua).
--    • Force-lock / force-unlock are evaluated by ShouldFreeLookBeOff. The
--      situational snippet is evaluated by the crosshair; appearance and condition
--      set() refresh the crosshair. Both are disabled when the crosshair is off.
--    • Situational Appearance is a button row that opens
--      CM.OpenCrosshairTextureEditor("situational").
--    • Editor buttons call CM.OpenReticleTargetingCVarEditor and
--      CM.OpenTargetingMacroPrelinesEditor. Code boxes include a ? that opens
--      the API docs copy-link popup.
--  Does not: Evaluate Lua, own frame-watch / mount unlock UI, or own the editor
--      windows.
--  Related: Core/FreeLook/FreeLookController.lua, Core/FreeLook/AutoCursorUnlock.lua,
--  Core/Crosshair/Crosshair.lua, Core/Runtime/UserLuaCondition.lua,
--  UI/Editors/ReticleCVarEditorPanel.lua, UI/Editors/TargetingMacroPrelinesEditor.lua, UI/Editors/CrosshairTextureEditor.lua,
--  UI/Options/Tabs/TabGeneral.lua,
--  UI/Options/Tabs/TabCrosshair.lua, UI/Options/Tabs/TabReticleTargeting.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- Lua stdlib

local UI = CM.UI

local API_DOCS_URL = "https://warcraft.wiki.gg/wiki/World_of_Warcraft_API"

-- Sounds checklist: each entry keeps its own saved boolean (on unless saved false).
local SOUND_VALUES = {
  mouseLook = L["Mouse Look"],
  targetLock = L["Target Lock"],
  radialMenu = L["Radial Menu"],
  allyCycle = L["Ally Cycle"],
}
local SOUND_ORDER = { "mouseLook", "targetLock", "radialMenu", "allyCycle" }
local SOUND_KEYS = {
  mouseLook = "soundMouseLook",
  targetLock = "soundTargetLock",
  radialMenu = "soundRadialMenu",
  allyCycle = "soundAllyCycle",
}

local function SoundOn(id)
  return CM.DB.global[SOUND_KEYS[id]] ~= false
end

local function ToggleSound(id)
  CM.DB.global[SOUND_KEYS[id]] = not SoundOn(id)
end

local function SoundSummary()
  local names = {}
  for _, id in ipairs(SOUND_ORDER) do
    if SoundOn(id) then
      names[#names + 1] = SOUND_VALUES[id]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

UI.Options.AddTab({
  id = "advanced",
  label = L["Advanced"],
  build = function(ctx)
    ctx:Header({ text = L["SOUNDS"] })
    ctx:Description(L["Control the sound cues used by some of the other features."])
    ctx:Dropdown({
      label = L["Play Sounds For"],
      keywords = "sound cues audio",
      desc = L["Pick which features play sound cues."],
      helpTooltip = {
        title = L["Play Sounds For"],
        stacked = true,
        lines = {
          {
            label = SOUND_VALUES.mouseLook,
            value = L["Turning Mouse Look on and off."],
          },
          {
            label = SOUND_VALUES.targetLock,
            value = L["Setting, clearing and cycling a Target Lock."],
          },
          {
            label = SOUND_VALUES.radialMenu,
            value = L["Aiming and picking on Radial Menu wheels."],
          },
          {
            label = SOUND_VALUES.allyCycle,
            value = L["Ally Cycle moving to another ally."],
          },
        },
      },
      multi = true,
      values = SOUND_VALUES,
      order = SOUND_ORDER,
      isOn = SoundOn,
      toggle = ToggleSound,
      summary = SoundSummary,
      get = SoundSummary,
    })

    ctx:Gap()
    ctx:Header({ text = L["MOUSE LOOK CONDITIONS"] })
    ctx:Description(L["Keep Mouse Look on or off for as long as a custom Lua condition is true."])
    ctx:TextInput({
      label = L["Force Lock Condition"],
      desc = L["Lua code that keeps Mouse Look on while true."],
      placeholder = [[
local inCombat = InCombatLockdown and InCombatLockdown()
if inCombat then
  return true end
return false
]],
      multiline = 5,
      lua = true,
      helpUrl = API_DOCS_URL,
      get = function()
        return CM.DB.global.customLockCondition
      end,
      set = function(input)
        CM.DB.global.customLockCondition = input
      end,
    })
    ctx:Toggle({
      label = L["Lock Once"],
      desc = L["Acts only when the condition first turns true."],
      helpTooltip = {
        title = L["Lock Once"],
        text = L["If you unlock manually, it stays unlocked until the condition turns false and then true again."],
      },
      get = function()
        return CM.DB.global.customLockConditionOnce == true
      end,
      set = function(value)
        CM.DB.global.customLockConditionOnce = value
      end,
    })
    ctx:Gap()
    ctx:TextInput({
      label = L["Force Unlock Condition"],
      desc = L["Lua code that keeps Mouse Look off while true."],
      placeholder = [[
local standingStill = GetUnitSpeed and GetUnitSpeed("player") == 0
local onMount = IsMounted and IsMounted() or false
if standingStill and not onMount then
  return true end
return false
]],
      multiline = 5,
      lua = true,
      helpUrl = API_DOCS_URL,
      get = function()
        return CM.DB.global.customCondition
      end,
      set = function(input)
        CM.DB.global.customCondition = input
      end,
    })
    ctx:Toggle({
      label = L["Unlock Once"],
      desc = L["Acts only when the condition first turns true."],
      helpTooltip = {
        title = L["Unlock Once"],
        text = L["If you lock manually, it stays locked until the condition turns false and then true again."],
      },
      get = function()
        return CM.DB.global.customConditionOnce == true
      end,
      set = function(value)
        CM.DB.global.customConditionOnce = value
      end,
    })

    ctx:Gap()
    ctx:Header(L["SITUATIONAL CROSSHAIR"])
    ctx:Description(
      L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."]
    )
    ctx:Button({
      layout = "row",
      label = L["Situational Appearance"],
      desc = L["Crosshair textures used while that condition is true."],
      buttonLabel = L["Edit"],
      func = function()
        CM.OpenCrosshairTextureEditor("situational")
      end,
      disabled = function()
        return not CM.IsCrosshairEnabled()
      end,
    })
    ctx:TextInput({
      label = L["Situational Condition"],
      desc = L["Lua code that switches to the Situational Appearance while true."],
      placeholder = [[
local deadOrGhost = UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")
if deadOrGhost then
  return true end
return false
]],
      multiline = 5,
      lua = true,
      helpUrl = API_DOCS_URL,
      get = function()
        return CM.DB.global.crosshairSituationalCondition
          or CM.Constants.DatabaseDefaults.global.crosshairSituationalCondition
          or ""
      end,
      set = function(input)
        CM.DB.global.crosshairSituationalCondition = input
        if CM.RefreshCrosshairAppearance then
          CM.RefreshCrosshairAppearance()
        end
      end,
      disabled = function()
        return not CM.IsCrosshairEnabled()
      end,
    })

    ctx:Gap()
    ctx:Header(L["TARGETING EDITORS"])
    ctx:Description({
      text = L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."],
      warning = L["Warning: editing these values could break Reticle Targeting and Target Lock."],
    })
    ctx:ButtonRow({
      {
        label = L["Reticle Targeting CVar Editor"],
        func = function()
          CM.OpenReticleTargetingCVarEditor()
        end,
      },
      {
        label = L["Targeting Macro Prelines Editor"],
        func = function()
          CM.OpenTargetingMacroPrelinesEditor()
        end,
      },
    })
  end,
})
