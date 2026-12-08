---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabCamera.lua — OPTIONS TAB — Camera Features
---------------------------------------------------------------------------------------
--  What it does: Wires the Camera Features tab (tab id "camera"): Controls (Turn Speed, Minimum
--  Zoom, Flip Camera keybind), Action Camera (Motion Sickness Protection, Pitch Strength,
--  Shoulder Offset + Apply Shoulder Offset, Swap Shoulder keybind) and Vignette (conditions,
--  with a Support Mode choice + match).
--  Architecture / how it works:
--    • DB.global: respectMotionSickness, mouseLookSpeed, dynamicPitchStrength (0 = level;
--      pitch itself is always on), shoulderFollowsMouseLook, vignetteConditions (CSV),
--      vignetteInSupportMode (listed with the situations, saved apart from the CSV),
--      vignetteMatch (Support Mode doesn't count toward it).
--    • DB.char: minCameraZoom, shoulderOffset.
--    • Motion Sickness Protection disables the ActionCam-owned options (pitch / shoulder).
--      Apply Shoulder Offset stays editable under DynamicCam.
--  Does not: Write CVars (CVarManager) or draw the vignette (Core/Vignette.lua).
--  Related: Core/Runtime/CVarManager.lua, Core/Vignette.lua, Core/Runtime/BindingQueue.lua,
--  UI/Options/OptionsPanel.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local GetBindingKey = _G.GetBindingKey

-- Lua stdlib
local ipairs = _G.ipairs
local string_format = _G.string.format
local table = _G.table
local tostring = _G.tostring
local type = _G.type

local UI = CM.UI

local VIGNETTE_CONDITION_VALUES = {
  mouselook = L["Mouse Look is on"],
  combat = L["In combat"],
  interaction = L["Talking to an NPC"],
  support = L["Support Mode"],
}
-- "support" is not a saved condition: it has its own boolean (global.vignetteInSupportMode).
local VIGNETTE_CONDITION_ORDER = { "mouselook", "combat", "interaction", "support" }
local VIGNETTE_MATCH_VALUES = { any = L["Any checked"], all = L["All checked"] }
local VIGNETTE_MATCH_ORDER = { "any", "all" }

local function VignetteSelected()
  local set = {}
  for key in tostring(CM.DB.global.vignetteConditions or ""):gmatch("[^,]+") do
    set[key] = true
  end
  return set
end

local function VignetteConditionOn(id)
  if id == "support" then
    return CM.DB.global.vignetteInSupportMode == true
  end
  return VignetteSelected()[id] == true
end

local function ToggleVignetteCondition(id)
  if id == "support" then
    CM.SetVignetteInSupportMode(not VignetteConditionOn(id))
    return
  end
  local set = VignetteSelected()
  set[id] = not set[id] or nil
  local keys = {}
  for _, key in ipairs(VIGNETTE_CONDITION_ORDER) do
    if set[key] then
      keys[#keys + 1] = key
    end
  end
  CM.SetVignetteConditions(table.concat(keys, ","))
end

local function VignetteConditionsSummary()
  local names = {}
  for _, key in ipairs(VIGNETTE_CONDITION_ORDER) do
    if VignetteConditionOn(key) then
      names[#names + 1] = VIGNETTE_CONDITION_VALUES[key]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

--- Watermark for controls another camera addon owns (nil when Combat Mode owns them).
local function CameraOwnerWatermark()
  if not CM.CameraOwner then
    return nil
  end

  return string_format(L["Control relinquished to %s"], CM.CameraOwner)
end

local function RespectMotionSicknessOn()
  if CM.MotionSicknessProtectionOn then
    return CM.MotionSicknessProtectionOn() == true -- SteadyCam's when delegated
  end

  return CM.DB.global.respectMotionSickness == true
end

-- Watermark when camera ActionCam controls are locked by DynamicCam or Respect MS.
local function CameraFeatureWatermark()
  return CameraOwnerWatermark()
    or (RespectMotionSicknessOn() and L["Disabled while Motion Sickness Protection is on"])
    or nil
end

local function CameraFeatureDisabled()
  return CM.CameraOwner ~= nil or RespectMotionSicknessOn()
end

UI.Options.AddTab({
  id = "camera",
  label = L["Camera Features"],
  newFeatureFlag = true,
  build = function(ctx)
    ctx:Header(L["CONTROLS"])

    ctx:Slider({
      label = L["Turn Speed"],
      desc = L["How fast the camera turns in Mouse Look."],
      min = 10,
      max = 180,
      step = 10,
      default = 100,
      watermarkWhenDisabled = CameraFeatureWatermark,
      get = function()
        return CM.DB.global.mouseLookSpeed
      end,
      set = function(value)
        CM.DB.global.mouseLookSpeed = value
        CM.SetMouseLookSpeed()
      end,
      disabled = function()
        return CM.CameraOwner ~= nil
      end,
    })
    ctx:Slider({
      label = L["Minimum Zoom"],
      desc = L["Closest the camera can zoom in. 0 turns it off."],
      charSpecific = true,
      min = 0,
      max = 10,
      step = 0.5,
      default = 3,
      get = function()
        return CM.DB.char.minCameraZoom or 3
      end,
      set = function(value)
        CM.DB.char.minCameraZoom = value
        CM.ApplyMinCameraZoom()
      end,
    })
    ctx:Keybind({
      label = L["Flip Camera Keybind"],
      desc = L["Tap to flip the camera, or hold to peek behind you."],
      get = function()
        return (GetBindingKey("Combat Mode - Flip Camera"))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["flip camera keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Flip Camera", key)
        end)
      end,
    })

    ctx:Gap()
    ctx:Header(L["ACTION CAMERA"])

    ctx:Toggle({
      label = L["Motion Sickness Protection"],
      desc = L["Leaves Blizzard's Motion Sickness settings untouched."],
      -- Delegated with the rest of the camera: SteadyCam has the same option.
      watermarkWhenDisabled = CameraFeatureWatermark,
      disabled = function()
        return CM.SteadyCam
      end,
      get = function()
        return RespectMotionSicknessOn()
      end,
      set = function(value)
        CM.DB.global.respectMotionSickness = value
        if CM.ApplyMotionSicknessProtectionState then
          CM.ApplyMotionSicknessProtectionState()
        end
      end,
    })
    ctx:Slider({
      label = L["Pitch Strength"],
      keywords = "dynamic pitch camera tilt",
      desc = L["How much the camera tilts. 0 keeps it level."],
      helpTooltip = {
        title = L["Pitch Strength"],
        text = L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."],
      },
      min = CM.Constants.MouseLookCameraPitchStrengthMin,
      max = CM.Constants.MouseLookCameraPitchStrengthMax,
      step = 0.05,
      default = CM.Constants.MouseLookCameraPitchDefault,
      watermarkWhenDisabled = CameraFeatureWatermark,
      get = function()
        local value = CM.DB.global.dynamicPitchStrength
        if type(value) ~= "number" then
          return CM.Constants.MouseLookCameraPitchDefault
        end
        return value
      end,
      set = function(value)
        CM.DB.global.dynamicPitchStrength = value
        if CM.SetDynamicPitch then
          CM.SetDynamicPitch()
        end
      end,
      disabled = CameraFeatureDisabled,
    })
    ctx:Slider({
      label = L["Shoulder Offset"],
      desc = L["Moves the camera left or right of your character."],
      charSpecific = true,
      min = -15,
      max = 15,
      step = 0.1,
      default = 1.2,
      watermarkWhenDisabled = CameraFeatureWatermark,
      get = function()
        return CM.DB.char.shoulderOffset or 1.2
      end,
      set = function(value)
        CM.DB.char.shoulderOffset = value
        if CM.SetShoulderOffset then
          CM.SetShoulderOffset()
        end
      end,
      disabled = CameraFeatureDisabled,
    })
    ctx:Dropdown({
      label = L["Apply Shoulder Offset"],
      keywords = "disable offset with mouselook shoulder follows",
      desc = L["Whether the offset stays on when Mouse Look is off."],
      helpTooltip = {
        title = L["Apply Shoulder Offset"],
        stacked = true,
        lines = {
          {
            label = L["Always"],
            value = L["Shoulder Offset stays constant at all times."],
          },
          {
            label = L["Only In Mouse Look"],
            value = L["Shoulder Offset eases to 0 when Mouse Look turns off."],
          },
        },
      },
      values = { always = L["Always"], mouselook = L["Only In Mouse Look"] },
      order = { "always", "mouselook" },
      -- Still editable with DynamicCam (unlock->0 / restore path); SteadyCam and MS
      -- Protection lock it.
      watermarkWhenDisabled = function()
        if RespectMotionSicknessOn() then
          return L["Disabled while Motion Sickness Protection is on"]
        end
        return CameraOwnerWatermark()
      end,
      get = function()
        return CM.DB.global.shoulderFollowsMouseLook == true and "mouselook" or "always"
      end,
      set = function(value)
        CM.DB.global.shoulderFollowsMouseLook = value == "mouselook"
        if CM.SetShoulderOffset then
          CM.SetShoulderOffset()
        end
      end,
      disabled = function()
        return CM.SteadyCam or RespectMotionSicknessOn()
      end,
    })
    ctx:Keybind({
      label = L["Swap Shoulder Keybind"],
      desc = L["Mirrors Shoulder Offset to the other side."],
      get = function()
        return (GetBindingKey("Combat Mode - Swap Shoulder"))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["swap shoulder keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Swap Shoulder", key)
        end)
      end,
    })

    ctx:Gap()
    ctx:Header(L["VIGNETTE"])

    ctx:Dropdown({
      label = L["Vignette Shows When"],
      keywords = "vignette tint support mode",
      desc = L["Darkens the screen edges in these situations."],
      newFeatureFlag = true,
      multi = true,
      values = VIGNETTE_CONDITION_VALUES,
      order = VIGNETTE_CONDITION_ORDER,
      isOn = VignetteConditionOn,
      toggle = ToggleVignetteCondition,
      summary = VignetteConditionsSummary,
      get = VignetteConditionsSummary,
    })
    ctx:Dropdown({
      label = L["Vignette Match"],
      desc = L["How the checked situations combine."],
      helpTooltip = {
        title = L["Vignette Match"],
        stacked = true,
        lines = {
          { label = VIGNETTE_MATCH_VALUES.any, value = L["One situation is enough."] },
          { label = VIGNETTE_MATCH_VALUES.all, value = L["Every checked situation at once."] },
        },
      },
      values = VIGNETTE_MATCH_VALUES,
      order = VIGNETTE_MATCH_ORDER,
      get = function()
        return CM.DB.global.vignetteMatch == "all" and "all" or "any"
      end,
      set = function(value)
        CM.SetVignetteMatch(value)
      end,
    })
  end,
})
