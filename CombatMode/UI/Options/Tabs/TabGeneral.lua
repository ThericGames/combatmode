---------------------------------------------------------------------------------------
--  UI/Options/Tabs/TabGeneral.lua — OPTIONS TAB — Mouse Look / Interact / Auto Unlock
---------------------------------------------------------------------------------------
--  What it does: Wires Mouse Look tab controls (tab id "general") to freelook and interact binds:
--  Mouse Look keybind (+ macOS reset), Initial Mouse Look State, When Mouse Look Toggles
--  checklist, Tooltips In Mouse Look dropdown; Interaction (Interact keybind + unit + the Hold For Player
--  Menu switch); Auto Unlock (Unlock When checklist, Unlock Mounts, Extra Windows).
--  Architecture / how it works:
--    • DB: global.pulseCursor, closeWindowsOnMouseLook, sheathWeaponsWithMouselook (the When Mouse
--      Look Toggles checklist, one saved boolean per entry), hideTooltip + tooltipModifier (one dropdown:
--      Always shown, or hidden with Alt / Ctrl / Shift to show), mouseLookStartState, interactUnit.
--    • Keybind sets go through TryApplyBindingChange + AssignNamedKeybind (clears Interact
--      orphans on the stolen key and refreshes Target Lock / Cycle Lock override layers).
--    • Interact rebind clears both INTERACTMOUSEOVER and INTERACTTARGET then assigns
--      primary + ALT alternate (skip ALT dual-bind when the chosen key already has ALT-).
--    • Auto Unlock keeps its saved keys (frameWatching, unlockCursorForPing, unlockWhileChatting,
--      mountsToUnlock, watchlist); Extra Windows is disabled while frameWatching is off.
--  Does not: Own freelook state machine, Target Lock UI (TabTargetLock),
--      click-cast slot table UI, camera options (TabCamera), or custom Lua conditions (TabAdvanced).
--  Related: Core/FreeLook/FreeLookController.lua, Core/ClickCasting/BindingOverrides.lua,
--  Core/Runtime/BindingQueue.lua, Core/Crosshair/Crosshair.lua,
--  UI/Options/Tabs/TabReticleTargeting.lua, UI/Options/Tabs/TabAdvanced.lua,
--  UI/Options/OptionsPanel.lua, UI/Options/MountMultiSelect.lua, UI/Options/FrameMultiSelect.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local GetBindingKey = _G.GetBindingKey
local GetCurrentBindingSet = _G.GetCurrentBindingSet
local IsMacClient = _G.IsMacClient
local SaveBindings = _G.SaveBindings
local SetBinding = _G.SetBinding

-- Lua stdlib
local gmatch = _G.string.gmatch
local ipairs = _G.ipairs
local strfind = _G.string.find
local string_format = _G.string.format
local tconcat = _G.table.concat
local tinsert = _G.table.insert

local UI = CM.UI

-- "Unlock When" checklist: each entry keeps its own saved boolean (frameWatching defaults
-- off; the other two default on).
local UNLOCK_VALUES = {
  panels = L["UI panels open"],
  ping = L["Ping key held"],
  chat = L["Typing in chat"],
}
local UNLOCK_ORDER = { "panels", "ping", "chat" }
local UNLOCK_KEYS = {
  panels = { key = "frameWatching", default = false },
  ping = { key = "unlockCursorForPing", default = true },
  chat = { key = "unlockWhileChatting", default = true },
}

local function UnlockOn(id)
  local entry = UNLOCK_KEYS[id]
  return CM.DbBool(CM.DB.global[entry.key], entry.default)
end

local function ToggleUnlock(id)
  CM.DB.global[UNLOCK_KEYS[id].key] = not UnlockOn(id)
end

local function UnlockSummary()
  local names = {}
  for _, id in ipairs(UNLOCK_ORDER) do
    if UnlockOn(id) then
      names[#names + 1] = UNLOCK_VALUES[id]
    end
  end
  return #names > 0 and tconcat(names, ", ") or L["Off"]
end

local INTERACT_MOUSEOVER = "INTERACTMOUSEOVER"
local INTERACT_TARGET = "INTERACTTARGET"

local INTERACT_UNIT_VALUES = {
  mouseover = L["Crosshair Target"],
  target = L["Soft Target"],
}
local INTERACT_UNIT_ORDER = { "mouseover", "target" }

local START_STATE_VALUES = {
  keep = L["Remember Last State"],
  on = L["On"],
  off = L["Off"],
}
local START_STATE_ORDER = { "keep", "on", "off" }

local TOOLTIP_MODIFIER_VALUES = {
  ALT = _G.ALT_KEY or "Alt",
  CTRL = _G.CTRL_KEY or "Ctrl",
  SHIFT = _G.SHIFT_KEY or "Shift",
}

-- One dropdown over two saved keys: "show" = hideTooltip off; a key = hideTooltip on with
-- that key as tooltipModifier.
local TOOLTIP_MODE_VALUES = {
  show = L["Always shown"],
  ALT = string_format(L["Hidden, hold %s to show"], TOOLTIP_MODIFIER_VALUES.ALT),
  CTRL = string_format(L["Hidden, hold %s to show"], TOOLTIP_MODIFIER_VALUES.CTRL),
  SHIFT = string_format(L["Hidden, hold %s to show"], TOOLTIP_MODIFIER_VALUES.SHIFT),
}
local TOOLTIP_MODE_ORDER = { "show", "ALT", "CTRL", "SHIFT" }

-- When Mouse Look Toggles checklist: each entry keeps its own saved boolean.
local EXTRA_VALUES = {
  closeWindows = L["Close windows when toggled on"],
  sheath = L["Sheath weapons"],
  pulse = L["Pulse cursor when toggled off"],
}
local EXTRA_ORDER = { "closeWindows", "sheath", "pulse" }
local EXTRA_KEYS = {
  closeWindows = "closeWindowsOnMouseLook",
  sheath = "sheathWeaponsWithMouselook",
  pulse = "pulseCursor",
}

local function ExtraOn(id)
  return CM.DbBool(CM.DB.global[EXTRA_KEYS[id]], false)
end

local function ToggleExtra(id)
  CM.DB.global[EXTRA_KEYS[id]] = not ExtraOn(id)
end

local function ExtrasSummary()
  local names = {}
  for _, id in ipairs(EXTRA_ORDER) do
    if ExtraOn(id) then
      names[#names + 1] = EXTRA_VALUES[id]
    end
  end
  return #names > 0 and table.concat(names, ", ") or L["Off"]
end

local function TooltipMode()
  if not CM.DbBool(CM.DB.global.hideTooltip, true) then
    return "show"
  end
  local key = CM.DB.global.tooltipModifier
  return TOOLTIP_MODIFIER_VALUES[key] and key or "ALT"
end

--- Primary + alternate interact binding commands from CM.DB.global.interactUnit.
local function GetInteractCommands()
  if CM.DB.global.interactUnit == "target" then
    return INTERACT_TARGET, INTERACT_MOUSEOVER
  end
  return INTERACT_MOUSEOVER, INTERACT_TARGET
end

--- Clears every key currently assigned to INTERACTMOUSEOVER / INTERACTTARGET.
local function ClearInteractBindings()
  for _, cmd in ipairs({ INTERACT_MOUSEOVER, INTERACT_TARGET }) do
    local key = GetBindingKey(cmd)
    while key do
      SetBinding(key)
      key = GetBindingKey(cmd)
    end
  end
end

--- Physical key currently used for Interact (primary, or alternate if mid-migration).
local function GetInteractBindingKey()
  local primary, alternate = GetInteractCommands()
  return GetBindingKey(primary) or GetBindingKey(alternate)
end

--- Binds `key` to the selected interact command and ALT-key to the other, then saves.
--- When `key` already starts with ALT- (e.g. ALT-BUTTON3), skip the dual-bind so we do
--- not create ALT-ALT-BUTTON3.
local function ApplyInteractKeybind(key)
  CM.TryApplyBindingChange(L["reticle interact keybinding"], function()
    ClearInteractBindings()
    if key and key ~= "" then
      local primary, alternate = GetInteractCommands()
      SetBinding(key, primary)
      if not strfind(key, "^ALT%-") then
        SetBinding("ALT-" .. key, alternate)
      end
    end
    SaveBindings(GetCurrentBindingSet())
    -- Interact may have stolen a Target Lock key; refresh the override layer.
    if CM.ApplyToggleFocusTargetBinding then
      CM.ApplyToggleFocusTargetBinding()
    end
  end)
end

UI.Options.AddTab({
  id = "general",
  label = L["Mouse Look"],
  build = function(ctx)
    ctx:Header(L["MOUSE LOOK"])
    ctx:Description(
      L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."]
    )

    ctx:Keybind({
      label = L["Mouse Look Keybind"],
      desc = L["Tap to toggle Mouse Look, hold to free the cursor."],
      get = function()
        return (GetBindingKey("Combat Mode - Mouse Look"))
      end,
      set = function(key)
        CM.TryApplyBindingChange(L["mouse look keybinding"], function()
          CM.AssignNamedKeybind("Combat Mode - Mouse Look", key)
        end)
      end,
    })
    -- macOS only: on other clients the stuck-cursor freeze does not occur, so this
    -- recovery keybind is hidden to avoid clutter.
    if IsMacClient() then
      ctx:Keybind({
        label = L["Reset Mouse Look"],
        desc = L["Fixes a stuck cursor on macOS."],
        helpTooltip = {
          title = L["Reset Mouse Look"],
          text = L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."],
        },
        get = function()
          return (GetBindingKey("Combat Mode - Reset Mouse Look"))
        end,
        set = function(key)
          CM.TryApplyBindingChange(L["reset mouse look keybinding"], function()
            CM.AssignNamedKeybind("Combat Mode - Reset Mouse Look", key)
          end)
        end,
      })
    end
    ctx:Dropdown({
      label = L["Initial Mouse Look State"],
      desc = L["Mouse Look's state after a loading screen."],
      values = START_STATE_VALUES,
      order = START_STATE_ORDER,
      get = function()
        return CM.DB.global.mouseLookStartState or "keep"
      end,
      set = function(value)
        CM.DB.global.mouseLookStartState = value
      end,
    })
    ctx:Dropdown({
      label = L["When Mouse Look Toggles"],
      desc = L["Extra actions when Mouse Look turns on or off."],
      helpTooltip = {
        title = L["When Mouse Look Toggles"],
        stacked = true,
        lines = {
          {
            label = EXTRA_VALUES.closeWindows,
            value = L["Closes every open window when Mouse Look turns on."],
          },
          {
            label = EXTRA_VALUES.sheath,
            value = L["Sheaths your weapons together with Mouse Look."],
          },
          {
            label = EXTRA_VALUES.pulse,
            value = L["Flashes the cursor when Mouse Look turns off."],
          },
        },
      },
      multi = true,
      values = EXTRA_VALUES,
      order = EXTRA_ORDER,
      isOn = ExtraOn,
      toggle = ToggleExtra,
      summary = ExtrasSummary,
      get = ExtrasSummary,
    })
    ctx:Dropdown({
      label = L["Tooltips In Mouse Look"],
      keywords = "hide tooltips tooltip modifier",
      desc = L["Tooltip visibility while in Mouse Look."],
      values = TOOLTIP_MODE_VALUES,
      order = TOOLTIP_MODE_ORDER,
      get = TooltipMode,
      set = function(value)
        if value == "show" then
          CM.DB.global.hideTooltip = false
        else
          CM.DB.global.hideTooltip = true
          CM.DB.global.tooltipModifier = value
        end
      end,
      disabled = function()
        return not CM.IsCrosshairEnabled()
      end,
    })

    ctx:Gap()
    ctx:Header(L["INTERACTION"])
    ctx:Description(L["Choose how the Interact key behaves on the unit under your crosshair."])
    ctx:Keybind({
      label = L["Interact Keybind"],
      desc = L["Tap to interact."],
      helpTooltip = {
        title = L["Interact Keybind"],
        stacked = true,
        lines = {
          {
            label = L["Players"],
            value = L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."],
          },
          {
            label = L["NPCs and objects"],
            value = L["Interacts as normal with what you chose in Interact With."],
          },
        },
      },
      get = function()
        return GetInteractBindingKey()
      end,
      set = function(key)
        ApplyInteractKeybind(key)
      end,
    })
    ctx:Dropdown({
      label = L["Interact With"],
      keywords = "interact unit crosshair soft target",
      desc = L["What the Interact Key acts on."],
      helpTooltip = {
        title = L["Interact With"],
        stacked = true,
        lines = {
          {
            label = INTERACT_UNIT_VALUES.mouseover,
            value = L["Only what is right under your crosshair. More accurate, but you have to aim at it."],
          },
          {
            label = INTERACT_UNIT_VALUES.target,
            value = L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."],
          },
        },
      },
      values = INTERACT_UNIT_VALUES,
      order = INTERACT_UNIT_ORDER,
      get = function()
        return CM.DB.global.interactUnit or "target"
      end,
      set = function(value)
        local key = GetInteractBindingKey()
        CM.DB.global.interactUnit = value
        if key then
          ApplyInteractKeybind(key)
        end
      end,
    })
    ctx:Toggle({
      label = L["Hold For Player Menu"],
      desc = L["Hold the Interact Key on a player for their menu."],
      get = function()
        return CM.IsPlayerMenuEnabled()
      end,
      set = function(value)
        CM.DB.global.disablePlayerInteract = not value
        if not value then
          CM.DisarmPlayerMenu()
        end
        if CM.ApplyCrosshairAssistedHighlightOptions then
          CM.ApplyCrosshairAssistedHighlightOptions()
        end
      end,
    })

    ctx:Gap()
    ctx:Header(L["AUTO UNLOCK"])
    ctx:Description(
      L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."]
    )
    ctx:Dropdown({
      label = L["Unlock When"],
      keywords = "auto unlock auto cursor unlock ping chat panels",
      desc = L["Release the cursor automatically in these situations."],
      helpTooltip = {
        title = L["Unlock When"],
        stacked = true,
        lines = {
          {
            label = UNLOCK_VALUES.panels,
            value = L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."],
          },
          {
            label = UNLOCK_VALUES.ping,
            value = L["Releases the cursor while a Ping key is held, so you can aim a ping freely."],
          },
          {
            label = UNLOCK_VALUES.chat,
            value = L["Releases the cursor while you type in chat."],
          },
        },
      },
      multi = true,
      values = UNLOCK_VALUES,
      order = UNLOCK_ORDER,
      isOn = UnlockOn,
      toggle = ToggleUnlock,
      summary = UnlockSummary,
      get = UnlockSummary,
    })
    ctx:MountMultiSelect({
      label = L["Unlock Mounts"],
      desc = L["While riding one of these mounts, the cursor stays unlocked."],
      get = function()
        return CM.DB.global.mountsToUnlock
      end,
      set = function(value)
        CM.DB.global.mountsToUnlock = value
      end,
    })
    ctx:Gap()
    ctx:FrameMultiSelect({
      label = L["Extra Windows"],
      desc = L["Other windows that free your cursor while open."],
      get = function()
        return tconcat(CM.DB.global.watchlist or {}, ", ")
      end,
      set = function(input)
        CM.DB.global.watchlist = {}
        for value in gmatch(input, "[^,]+") do
          value = value:gsub("^%s*(.-)%s*$", "%1")
          tinsert(CM.DB.global.watchlist, value)
        end
      end,
      disabled = function()
        return CM.DB.global.frameWatching ~= true
      end,
    })
  end,
})
