---------------------------------------------------------------------------------------
--  UI/Editors/TargetLockMarkerEditor.lua — EDITOR — Target Lock marker position
---------------------------------------------------------------------------------------
--  What it does: Standalone editor (CM.OpenTargetLockMarkerEditor) with a flat dummy
--  nameplate and the Target Lock marker on it, to be dragged where the player wants it.
--  Architecture / how it works:
--    • DB.global.targetLockMarkerX/Y: offset from the health bar centre, in marker units
--      (the marker ignores the nameplate's scale). The stage draws them at ZOOM.
--    • Vertical and horizontal lines cross the bar centre; each axis snaps to it within
--      SNAP units and its line lights up. Offsets are whole numbers, clamped to the stage.
--    • Saved while dragging; CM.RefreshFocusNameplateMarkerPosition moves a live marker.
--    • Opens beside CombatModeOptionsFrame; combat-guarded.
--  Does not: Draw the in-game marker, or read real nameplates (the bar is an approximation).
--  Related: Core/Crosshair/FocusNameplateMarker.lua, UI/Options/Tabs/TabTargetLock.lua,
--  Constants/DatabaseDefaults.lua, Constants/FrameWatch.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local CreateFrame = _G.CreateFrame
local GetCursorPosition = _G.GetCursorPosition
local InCombatLockdown = _G.InCombatLockdown

-- Lua stdlib
local format = _G.string.format
local floor = _G.math.floor
local max = _G.math.max
local min = _G.math.min
local abs = _G.math.abs

local UI = CM.UI
local C = UI.Colors
local M = CM.METADATA

local PADDING = 16
local GAP = 10
local STAGE_W = 396
local STAGE_H = 260
local EDITOR_W = STAGE_W + PADDING * 2

local ZOOM = 2.5 -- stage pixels per marker unit
local SNAP = 3 -- marker units
local BAR_W, BAR_H = 100, 10 -- dummy health bar, marker units
local BAR_BORDER = 2
local LINE_ALPHA = 0.5

local window
local marker
local readout
local snapLines = {} -- [axis] = accent line, shown while that axis is centred
local drag -- { cursorX, cursorY, x, y } while the marker is held

local function Round(value)
  return floor(value + 0.5)
end

local function GetOffset()
  local g = CM.DB.global
  return g.targetLockMarkerX or 0, g.targetLockMarkerY or 0
end

--- Largest offset that keeps the whole preview marker on the stage.
local function GetLimits()
  local _, size = CM.GetFocusNameplateMarkerLook()
  return floor(STAGE_W / ZOOM / 2 - size / 2), floor(STAGE_H / ZOOM / 2 - size / 2)
end

local function RefreshPreview()
  local x, y = GetOffset()
  marker:ClearAllPoints()
  marker:SetPoint("CENTER", marker:GetParent(), "CENTER", x * ZOOM, y * ZOOM)
  snapLines.x:SetShown(x == 0)
  snapLines.y:SetShown(y == 0)
  readout:SetText(format(L["X: %d   Y: %d"], x, y))
end

local function SetOffset(x, y)
  local g = CM.DB.global
  g.targetLockMarkerX = x
  g.targetLockMarkerY = y
  CM.RefreshFocusNameplateMarkerPosition()
  RefreshPreview()
end

local function SnapAndClamp(value, limit)
  if abs(value) <= SNAP then
    return 0
  end
  return max(-limit, min(limit, Round(value)))
end

local function GetCursorInStage()
  local scale = marker:GetParent():GetEffectiveScale() * ZOOM
  local x, y = GetCursorPosition()
  return x / scale, y / scale
end

local function OnDragUpdate()
  local cursorX, cursorY = GetCursorInStage()
  local limitX, limitY = GetLimits()
  local x = SnapAndClamp(drag.x + cursorX - drag.cursorX, limitX)
  local y = SnapAndClamp(drag.y + cursorY - drag.cursorY, limitY)
  local oldX, oldY = GetOffset()
  if x ~= oldX or y ~= oldY then
    SetOffset(x, y)
  end
end

local function StopDrag()
  drag = nil
  marker:SetScript("OnUpdate", nil)
end

local function StartDrag(_, button)
  if button ~= "LeftButton" then
    return
  end
  local cursorX, cursorY = GetCursorInStage()
  local x, y = GetOffset()
  drag = { cursorX = cursorX, cursorY = cursorY, x = x, y = y }
  marker:SetScript("OnUpdate", OnDragUpdate)
end

--- A line across the whole stage through the bar centre, plus its accent twin.
local function CreateGuide(stage, axis)
  local vertical = axis == "x"
  local function line(color, level)
    local guide = UI.CreateLine(stage, vertical, color, "ends")
    if vertical then
      guide:SetSize(1, STAGE_H - GAP * 2)
    else
      guide:SetSize(STAGE_W - GAP * 2, 1)
    end
    guide:SetPoint("CENTER", stage, "CENTER", 0, 0)
    guide:SetFrameLevel(stage:GetFrameLevel() + level)
    return guide
  end
  line({ C.textDim[1], C.textDim[2], C.textDim[3], LINE_ALPHA }, 2)
  snapLines[axis] = line(C.accent, 3)
end

local function CreateDummyPlate(stage)
  local plate = CreateFrame("Frame", nil, stage)
  plate:SetSize(BAR_W * ZOOM, BAR_H * ZOOM)
  plate:SetPoint("CENTER", stage, "CENTER", 0, 0)
  plate:SetFrameLevel(stage:GetFrameLevel() + 1)

  local border = plate:CreateTexture(nil, "BACKGROUND")
  border:SetPoint("TOPLEFT", plate, "TOPLEFT", -BAR_BORDER, BAR_BORDER)
  border:SetPoint("BOTTOMRIGHT", plate, "BOTTOMRIGHT", BAR_BORDER, -BAR_BORDER)
  border:SetColorTexture(0.03, 0.03, 0.03, 1)

  local fill = plate:CreateTexture(nil, "ARTWORK")
  fill:SetAllPoints(plate)
  fill:SetColorTexture(0.6, 0.13, 0.1, 1)

  local name = UI.CreateFontString(plate, "OVERLAY", UI.Fonts.button, "GameFontNormal")
  name:SetPoint("BOTTOM", plate, "TOP", 0, 6)
  name:SetText(L["Locked Target"])
  name:SetTextColor(C.text[1], C.text[2], C.text[3])
end

local function Build()
  window = UI.CreateBareWindow(
    "CombatModeTargetLockMarkerEditor",
    M["TITLE"] .. " - " .. L["Marker Position"],
    EDITOR_W,
    STAGE_H + 160
  )
  window:Hide()

  local content = CreateFrame("Frame", nil, window)
  content:SetPoint("TOPLEFT", window, "TOPLEFT", PADDING, -44)
  content:SetPoint("BOTTOMRIGHT", window, "BOTTOMRIGHT", -PADDING, PADDING)

  local desc =
    UI.CreateFontString(content, "OVERLAY", UI.Fonts.sectionDesc, "GameFontHighlightSmall")
  desc:SetPoint("TOPLEFT", content, "TOPLEFT", 0, 0)
  desc:SetWidth(STAGE_W)
  desc:SetJustifyH("LEFT")
  desc:SetWordWrap(true)
  desc:SetText(L["Drag the marker to where you want it to show on your locked target's nameplate."])
  desc:SetTextColor(C.textDim[1], C.textDim[2], C.textDim[3])

  local stage = CreateFrame("Frame", nil, content, "BackdropTemplate")
  stage:SetSize(STAGE_W, STAGE_H)
  stage:SetPoint("TOPLEFT", desc, "BOTTOMLEFT", 0, -GAP)
  UI.StyleRounded(stage, C.cardBg, C.cardBorder, UI.Radius.button)

  CreateDummyPlate(stage)
  CreateGuide(stage, "x")
  CreateGuide(stage, "y")

  marker = CreateFrame("Frame", nil, stage)
  marker:SetFrameLevel(stage:GetFrameLevel() + 5)
  marker:EnableMouse(true)
  marker.icon = marker:CreateTexture(nil, "ARTWORK")
  marker.icon:SetAllPoints(marker)
  marker:SetScript("OnMouseDown", StartDrag)
  marker:SetScript("OnMouseUp", StopDrag)

  readout = UI.CreateFontString(content, "OVERLAY", UI.Fonts.desc, "GameFontHighlightSmall")
  readout:SetPoint("TOP", stage, "BOTTOM", 0, -GAP)
  readout:SetTextColor(C.textDim[1], C.textDim[2], C.textDim[3])

  local resetBtn = CreateFrame("Button", nil, content)
  resetBtn:SetHeight(UI.Sizes.control)
  resetBtn:SetPoint("BOTTOMLEFT", content, "BOTTOMLEFT", 0, 0)
  resetBtn:SetPoint("BOTTOMRIGHT", content, "BOTTOMRIGHT", 0, 0)
  UI.StyleControl(resetBtn)
  local resetText = UI.CreateFontString(resetBtn, "OVERLAY", UI.Fonts.button, "GameFontNormal")
  resetText:SetPoint("CENTER")
  resetText:SetText(L["Reset to Default"])
  UI.WireControlHover(resetBtn, resetText)
  resetBtn:SetScript("OnClick", function()
    SetOffset(0, 0)
  end)

  window:SetScript("OnShow", function()
    -- The texture and tint follow the Crosshair Appearance and Reaction Colors settings.
    local path, size, r, g, b, a = CM.GetFocusNameplateMarkerLook()
    marker:SetSize(size * ZOOM, size * ZOOM)
    marker.icon:SetTexture(path)
    marker.icon:SetVertexColor(r, g, b, a)
    RefreshPreview()
    -- The description's height depends on the language.
    window:SetHeight(44 + desc:GetStringHeight() + GAP + STAGE_H + 60 + UI.Sizes.control)
  end)
  window:SetScript("OnHide", StopDrag)
end

function CM.OpenTargetLockMarkerEditor()
  if InCombatLockdown and InCombatLockdown() then
    print(
      CM.Constants.BasePrintMsg
        .. "|cff909090: "
        .. L["Cannot open this editor while in combat."]
        .. "|r"
    )
    return
  end

  if not window then
    Build()
  end

  local options = CM.GetOptionsFrame and CM.GetOptionsFrame()
  window:ClearAllPoints()
  if options and options:IsShown() then
    window:SetPoint("TOPLEFT", options, "TOPRIGHT", 12, 0)
  else
    window:SetPoint("CENTER")
  end
  window:Show()
  window:Raise()
end
