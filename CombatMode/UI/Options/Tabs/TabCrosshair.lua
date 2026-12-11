---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabCrosshair.lua — OPTIONS TAB — Crosshair + HUD + Assist
---------------------------------------------------------------------------------------
--  What it does: Wires crosshair enable (its cog opens CM.OpenCrosshairTextureEditor)/cast
--  feedback/scale/Y, the single Assist HUD (Next-cast Suggestion + Interaction Prompts
--  checklist, shared side + scale, distance).
--  Situational appearance and its Lua condition are
--  edited on Advanced. Live preview via SetCrosshairOptionsPreview onSelect/onDeselect;
--  when HUD turns on without reticle targeting, applies ConfigInteractionHUDSoftTarget.
--  Architecture / how it works:
--    • DB.global: crosshair*, crosshairScale, crosshairReactionColors,
--      crosshairSituationalCondition, crosshairSituationalAppearance,
--      interactionHUD (NPCs), interactionHUDObjects, interactionHUDPlayers,
--      assistedHighlightMode / Side / Scale / Padding
--      (Padding slider labeled Distance).
--    • set() → DisplayCrosshair / CreateCrosshair / CancelCrosshairCastFeedback /
--      ApplyCrosshairAssistedHighlightOptions / UpdateCrosshairAssistedHighlight.
--  Does not: Own freelook state machine or click-cast slot table UI.
--  Related: Core/Crosshair/Crosshair.lua, Core/Crosshair/AssistedHighlight/Assist.lua, Core/Crosshair/Animations.lua,
--  Core/Runtime/CVarManager.lua, UI/Editors/CrosshairTextureEditor.lua,
--  UI/Options/Tabs/TabAdvanced.lua, Constants/Assets.lua, Constants/DatabaseDefaults.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- Lua stdlib

local UI = CM.UI

local function CrosshairOff()
  return not CM.IsCrosshairEnabled()
end

local function AssistOff()
  return CrosshairOff()
    or not (
      CM.GetAssistedHighlightMode() ~= "hidden"
      or CM.IsInteractionHUDEnabled()
      or CM.IsInteractionHUDPlayersEnabled()
    )
end

local function RefreshAssist()
  if CM.ApplyCrosshairAssistedHighlightOptions then
    CM.ApplyCrosshairAssistedHighlightOptions()
  end
  if CM.UpdateCrosshairAssistedHighlight then
    CM.UpdateCrosshairAssistedHighlight()
  end
end

-- Interaction Prompts checklist: NPCs / objects / players, each with its own DB.global flag.
local PROMPT_VALUES = {
  npcs = L["NPCs"],
  objects = L["Objects"],
  players = L["Players"],
}
local PROMPT_ORDER = { "npcs", "objects", "players" }
local PROMPT_KEYS = {
  npcs = "interactionHUD",
  objects = "interactionHUDObjects",
  players = "interactionHUDPlayers",
}

local function PromptOn(id)
  local key = PROMPT_KEYS[id]
  return CM.DbBool(CM.DB.global[key], CM.Constants.DatabaseDefaults.global[key])
end

local function TogglePrompt(id)
  local value = not PromptOn(id)
  CM.DB.global[PROMPT_KEYS[id]] = value
  if id ~= "players" then
    if value and CM.IsCrosshairEnabled() and not CM.DB.char.reticleTargeting then
      CM.ConfigInteractionHUDSoftTarget()
    end
    CM.SyncInteractionHUDIconCVars()
  end
  RefreshAssist()
end

local function PromptSummary()
  local names = {}
  for _, id in ipairs(PROMPT_ORDER) do
    if PromptOn(id) then
      names[#names + 1] = PROMPT_VALUES[id]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

UI.Options.AddTab({
  id = "crosshair",
  label = L["Crosshair"],
  onSelect = function()
    CM.SetCrosshairOptionsPreview(true)
  end,
  onDeselect = function()
    CM.SetCrosshairOptionsPreview(false)
  end,
  build = function(ctx)
    ctx:Header(L["CROSSHAIR"])
    ctx:Description(
      L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."]
    )

    ctx:Toggle({
      label = L["Enable Crosshair"],
      desc = L["Shows a reactive crosshair while in Mouse Look."],
      keywords = L["Crosshair Appearance"] .. " texture preset reaction colors",
      cog = {
        tooltip = L["Crosshair Appearance"],
        func = function()
          CM.OpenCrosshairTextureEditor("main")
        end,
      },
      get = function()
        return CM.DB.global.crosshair
      end,
      set = function(value)
        CM.DB.global.crosshair = value
        CM.DisplayCrosshair(value)
        CM.CreateCrosshair()
        CM.SyncInteractionHUDIconCVars()
      end,
    })
    ctx:Toggle({
      label = L["Cast Feedback"],
      desc = L["Crosshair provides visual feedback while casting."],
      get = function()
        return CM.DB.global.crosshairCastFeedback
      end,
      set = function(value)
        CM.DB.global.crosshairCastFeedback = value
        if not value and CM.CancelCrosshairCastFeedback then
          CM.CancelCrosshairCastFeedback()
        end
      end,
      disabled = CrosshairOff,
    })
    ctx:Slider({
      label = L["Scale"],
      desc = L["Scales the size of the crosshair."],
      min = 0.5,
      max = 1.5,
      step = 0.05,
      default = 1,
      get = function()
        return CM.GetCrosshairScale and CM.GetCrosshairScale() or CM.DB.global.crosshairScale or 1
      end,
      set = function(value)
        CM.DB.global.crosshairScale = value
        CM.CreateCrosshair()
      end,
      disabled = CrosshairOff,
    })
    ctx:Slider({
      label = L["Vertical Position"],
      desc = L["Move the crosshair up or down from screen center."],
      charSpecific = true,
      min = -400,
      max = 400,
      step = 1,
      default = 100,
      get = function()
        return CM.DB.char.crosshairY or CM.Constants.DatabaseDefaults.char.crosshairY
      end,
      set = function(value)
        CM.DB.char.crosshairY = value
        CM.CreateCrosshair()
      end,
      disabled = CrosshairOff,
    })

    ctx:Gap()
    ctx:Header({ text = L["ASSIST HUD"] })
    ctx:Description(
      L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."]
    )
    ctx:Dropdown({
      label = L["Next-cast Suggestion"],
      desc = L["Shows the Assisted Highlight's next spell on your target."],
      values = {
        always = L["Always"],
        combat = L["Only In Combat"],
        hidden = L["Hidden"],
      },
      order = { "always", "combat", "hidden" },
      get = function()
        return CM.GetAssistedHighlightMode()
      end,
      set = function(value)
        CM.DB.global.assistedHighlightMode = value
        RefreshAssist()
      end,
      disabled = function()
        return CrosshairOff() or not CM.IsRetailClient
      end,
      watermarkWhenDisabled = function()
        if not CM.IsRetailClient then
          return L["Only available on Retail"]
        end
        return nil
      end,
    })
    ctx:Dropdown({
      label = L["Interaction Prompts"],
      keywords = "interaction hud interact players npcs objects",
      desc = L["Shows a prompt when you aim at something interactable."],
      helpTooltip = {
        title = L["Interaction Prompts"],
        stacked = true,
        lines = {
          {
            label = PROMPT_VALUES.npcs,
            value = L["Shows the prompt for vendors, quest givers, corpses and other creatures."],
          },
          {
            label = PROMPT_VALUES.objects,
            value = L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."],
          },
          {
            label = PROMPT_VALUES.players,
            value = L["Shows the prompt after aiming at a player for one second."],
          },
        },
      },
      multi = true,
      values = PROMPT_VALUES,
      order = PROMPT_ORDER,
      isOn = PromptOn,
      toggle = TogglePrompt,
      summary = PromptSummary,
      get = PromptSummary,
      disabled = CrosshairOff,
    })
    ctx:Dropdown({
      label = L["Position"],
      desc = L["Which side of the crosshair the HUD appears on."],
      values = {
        LEFT = L["Left"],
        RIGHT = L["Right"],
      },
      order = { "LEFT", "RIGHT" },
      get = function()
        return CM.DB.global.assistedHighlightSide
          or CM.Constants.DatabaseDefaults.global.assistedHighlightSide
      end,
      set = function(value)
        CM.DB.global.assistedHighlightSide = value
        RefreshAssist()
      end,
      disabled = AssistOff,
    })
    ctx:Slider({
      label = L["Scale"],
      desc = L["Scales the size of the HUD."],
      min = 0.5,
      max = 1.5,
      step = 0.05,
      default = 1,
      get = function()
        return CM.DB.global.assistedHighlightScale
          or CM.Constants.DatabaseDefaults.global.assistedHighlightScale
          or 1
      end,
      set = function(value)
        CM.DB.global.assistedHighlightScale = value
        RefreshAssist()
      end,
      disabled = AssistOff,
    })
    ctx:Slider({
      label = L["Distance"],
      desc = L["Distance between the HUD and the crosshair."],
      min = 0,
      max = 128,
      step = 1,
      default = 24,
      get = function()
        local v = CM.DB.global.assistedHighlightPadding
        if v == nil then
          v = CM.Constants.DatabaseDefaults.global.assistedHighlightPadding
        end
        return v or 24
      end,
      set = function(value)
        CM.DB.global.assistedHighlightPadding = value
        RefreshAssist()
      end,
      disabled = AssistOff,
    })
  end,
})
