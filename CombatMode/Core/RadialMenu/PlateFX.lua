---------------------------------------------------------------------------------------
--  Core/RadialMenu/PlateFX.lua — RADIALMENU — unit plate heals, shields, heal animation
---------------------------------------------------------------------------------------
--  What it does: The Party Wheel plate's incoming-heal arc (under the health fill, ending
--  at health + heals), shield arc (over it, growing back from the full end, spark on its
--  edge) and the landed-heal animation (green wash and rising pluses on the portrait; the
--  pluses alone across the Ally HUD's health bar).
--  Architecture / how it works:
--    • CM.RadialPlateFX: BuildArcs / PaintArcs / StepArcs, BuildHealFX / BuildBarHeal /
--      PlayHealFX / StopHealFX, Reset.
--    • An arc is the ring's fill art in two halves behind their own rotating half-plane
--      masks (View.lua's BuildRingHalf, handed to BuildArcs).
--    • Heals and shields may be secret and can't be added to health in Lua, so layout does
--      it: unseen status bars (a heal bar chained to the end of a health bar; a shield
--      bar) are MEASURE_SCALE units per radian, and the width of a region on them is a
--      mask angle, read back on a frame scaled up by as much. Bar fills round to whole
--      units, hence the scale. Widths go only to clamping bars, then SetRotation.
--    • The measure bars ease with the engine's interpolation, like the health ring; a
--      new unit or a fresh open snaps (Reset).
--    • The animation is AnimationGroups on textures resting at alpha 0: no per-frame code.
--      Replays within LOOK.gap are ignored (heal over time ticks fire the same event).
--  Does not: Register events or decide what counts as a heal (View.lua, AllyCycle/HUD.lua),
--  or draw health.
--  Related: Core/RadialMenu/View.lua, Core/AllyCycle/HealthBar.lua, Constants/Atlas.lua (the plus and the circle mask).
--  Source: the UI addon's Widgets/PartyRing.lua and PartyHealFX.lua.
---------------------------------------------------------------------------------------
local _, CM = ...
local _G = _G

-- WoW API
local CreateFrame = _G.CreateFrame
local GetTime = _G.GetTime
local UnitGetIncomingHeals = _G.UnitGetIncomingHeals
local UnitGetTotalAbsorbs = _G.UnitGetTotalAbsorbs
local UnitHealth = _G.UnitHealth
local UnitHealthMax = _G.UnitHealthMax

-- Lua stdlib
local ipairs = _G.ipairs
local math = _G.math
local pcall = _G.pcall

local FX = {}
CM.RadialPlateFX = FX

local WHITE = "Interface\\Buttons\\WHITE8X8"
local PLUS_ATLAS = "ui-character-info-icon-add-c60"

local LOOK = {
  heal = { 0.3, 0.68, 0.62 },
  shield = { 0.88, 0.92, 0.96 }, -- near white, so it never reads as mana
  measureScale = 1000, -- units per radian on the measuring bars
  gap = 1.5, -- seconds before a plate plays the heal animation again
  color = { 0.4, 1, 0.5 },
  washAlpha = 0.45,
  washIn = 0.15,
  washOut = 0.65,
  plusIn = 0.15,
  plusHold = 0.35,
  plusOut = 0.3,
  -- size as a fraction of the portrait, delay in seconds
  pluses = {
    { size = 0.26, delay = 0 },
    { size = 0.2, delay = 0.12 },
    { size = 0.22, delay = 0.24 },
    { size = 0.16, delay = 0.36 },
  },
  -- Random starting points from the portrait's centre, as fractions of it: each plus takes
  -- its own slice of -spread..spread, so they never stack.
  spread = 0.32,
  yMin = -0.32,
  yMax = -0.08,
  rise = 0.4, -- of the portrait, over a plus's whole life
  -- On a health bar, in px. size and delay as above; x spread is a fraction of the width.
  bar = {
    pluses = {
      { size = 11, delay = 0 },
      { size = 8, delay = 0.12 },
      { size = 10, delay = 0.24 },
      { size = 7, delay = 0.36 },
    },
    spread = 0.42,
    yMin = -3,
    yMax = 3,
    rise = 16,
  },
}

local function Unsnap(texture)
  if texture.SetSnapToPixelGrid then
    texture:SetSnapToPixelGrid(false)
    texture:SetTexelSnappingBias(0)
  end
end

---------------------------------------------------------------------------------------
-- Arcs
---------------------------------------------------------------------------------------

-- A hidden bar that only holds an angle, to clamp it to its mask's range.
local function NewClamp(plate, lo, hi)
  local bar = CreateFrame("StatusBar", nil, plate)
  bar:SetSize(1, 1)
  bar:SetPoint("CENTER")
  bar:SetStatusBarTexture(WHITE)
  bar:SetAlpha(0)
  bar:SetMinMaxValues(lo, hi)
  return bar
end

local function NewMeasureBar(holder, width)
  local scale = LOOK.measureScale
  local bar = CreateFrame("StatusBar", nil, holder)
  bar:SetSize(width * scale, scale)
  bar:SetStatusBarTexture(WHITE)
  Unsnap(bar:GetStatusBarTexture())
  return bar
end

local function NewReading(holder)
  local reader = CreateFrame("Frame", nil, holder)
  reader:SetScale(LOOK.measureScale)
  local region = reader:CreateTexture()
  Unsnap(region)
  return region
end

local function NewArc(plate, newHalf, sublevel, color)
  local arc = {}
  arc.fillL, arc.maskL = newHalf(plate, 0, 0.5, "LEFT", sublevel)
  arc.fillR, arc.maskR = newHalf(plate, 0.5, 1, "RIGHT", sublevel)
  arc.fillL:SetVertexColor(color[1], color[2], color[3], 1)
  arc.fillR:SetVertexColor(color[1], color[2], color[3], 1)
  return arc
end

-- Under the fill, ending at health + heal. Left angle: (2pi + 2 overshoot)(1 - h) - 2
-- overshoot, a full turn above the fill's own (so never negative). Right angle:
-- (2pi - 2 overshoot)(1 - h) + overshoot. Each is the width a health bar and a heal bar,
-- chained end to end, leave over.
local function BuildHeal(plate, holder, newHalf, over)
  local arc = NewArc(plate, newHalf, 0, LOOK.heal)
  arc.clampL = NewClamp(plate, math.pi - over, 2 * math.pi)
  arc.clampR = NewClamp(plate, over, math.pi)
  local measures = {}
  local function Measure(width, offset)
    local health, heal = NewMeasureBar(holder, width), NewMeasureBar(holder, width)
    health:SetPoint("TOPLEFT", holder, "TOPLEFT")
    heal:SetPoint("TOPLEFT", health:GetStatusBarTexture(), "TOPRIGHT")
    local reading = NewReading(holder)
    reading:SetPoint("TOPLEFT", heal:GetStatusBarTexture(), "TOPRIGHT")
    reading:SetPoint("BOTTOMRIGHT", health, "BOTTOMRIGHT", offset, 0)
    measures[#measures + 1] = { health = health, heal = heal }
    return reading
  end
  arc.readL = Measure(2 * math.pi + 2 * over, -2 * over)
  arc.readR = Measure(2 * math.pi - 2 * over, over)
  arc.Feed = function(unit, interp)
    local maxHealth, health = UnitHealthMax(unit), UnitHealth(unit)
    local heal = UnitGetIncomingHeals(unit)
    for _, measure in ipairs(measures) do
      measure.health:SetMinMaxValues(0, maxHealth)
      measure.health:SetValue(health, interp)
      measure.heal:SetMinMaxValues(0, maxHealth)
      measure.heal:SetValue(heal, interp)
    end
  end
  return arc
end

-- Over the fill, covering [full end - share, full end], so both masks turn to
-- share * 2pi - pi. The reading is that plus a full turn: pi + share * 2pi.
local function BuildShield(plate, holder, newHalf, art)
  local arc = NewArc(plate, newHalf, 3, LOOK.shield)
  arc.clampL = NewClamp(plate, 2 * math.pi, 3 * math.pi)
  arc.clampR = NewClamp(plate, math.pi, 2 * math.pi)
  local bar = NewMeasureBar(holder, 2 * math.pi)
  bar:SetPoint("TOPLEFT", holder, "TOPLEFT")
  local reading = NewReading(holder)
  reading:SetPoint("TOPLEFT", bar, "TOPLEFT", -math.pi, 0)
  reading:SetPoint("BOTTOMRIGHT", bar:GetStatusBarTexture(), "BOTTOMRIGHT")
  arc.readL, arc.readR = reading, reading
  -- The spark marks the shield's edge: share * 2pi is the bar fill's own width.
  arc.spark = plate:CreateTexture(nil, "ARTWORK", nil, 5)
  arc.spark:SetTexture(art .. "health_spark.tga", "CLAMP", "CLAMP")
  arc.spark:SetBlendMode("ADD")
  arc.spark:SetAllPoints()
  arc.spark:Hide()
  arc.readS = NewReading(holder)
  arc.readS:SetPoint("TOPLEFT", bar, "TOPLEFT")
  arc.readS:SetPoint("BOTTOMRIGHT", bar:GetStatusBarTexture(), "BOTTOMRIGHT")
  arc.Feed = function(unit, interp)
    local absorb = UnitGetTotalAbsorbs(unit)
    bar:SetMinMaxValues(0, UnitHealthMax(unit))
    bar:SetValue(absorb, interp)
    -- Alpha takes secrets and clamps to 0..1, so no shield means no spark.
    arc.spark:SetAlpha(absorb)
  end
  return arc
end

--- Adds the arcs to a unit plate. `newHalf(plate, u0, u1, point, sublevel)` makes one half
--- of the ring art and its mask; `art` is the ring art's path prefix, `overshoot` the
--- angle the halves turn past 12 o'clock. A client without an amount's API has no arc.
function FX.BuildArcs(plate, newHalf, art, overshoot)
  local holder = CreateFrame("Frame", nil, plate)
  holder:SetSize(1, 1)
  holder:SetPoint("TOPLEFT")
  holder:SetAlpha(0)
  plate.arcs = {}
  if UnitGetIncomingHeals then
    plate.arcs[#plate.arcs + 1] = BuildHeal(plate, holder, newHalf, overshoot)
  end
  if UnitGetTotalAbsorbs then
    plate.arcs[#plate.arcs + 1] = BuildShield(plate, holder, newHalf, art)
  end
end

-- The readings may be secret: bars and SetRotation only.
local function Turn(arc)
  arc.clampL:SetValue(arc.readL:GetWidth())
  arc.clampR:SetValue(arc.readR:GetWidth())
  arc.maskL:SetRotation(arc.clampL:GetValue())
  arc.maskR:SetRotation(arc.clampR:GetValue())
  if arc.readS then
    arc.spark:SetRotation(arc.readS:GetWidth())
  end
end

local function Feed(arc, unit, eased)
  local interp = _G.Enum and _G.Enum.StatusBarInterpolation
  arc.Feed(unit, interp and (eased and interp.ExponentialEaseOut or interp.Immediate))
  Turn(arc)
end

--- Draws the arcs for `unit` (nil hides them). The same unit glides to the new values.
function FX.PaintArcs(plate, unit)
  for _, arc in ipairs(plate.arcs) do
    local eased = arc.unit == unit
    arc.unit = unit
    arc.active = unit ~= nil and pcall(Feed, arc, unit, eased)
    arc.fillL:SetShown(arc.active)
    arc.fillR:SetShown(arc.active)
    if arc.spark then
      arc.spark:SetShown(arc.active)
    end
  end
end

--- Every frame while shown: layout settles a frame after the values change, and they ease.
function FX.StepArcs(plate)
  for _, arc in ipairs(plate.arcs) do
    if arc.active then
      pcall(Turn, arc)
    end
  end
end

---------------------------------------------------------------------------------------
-- The landed-heal animation
---------------------------------------------------------------------------------------

local function NewTexture(frame, mask, size, sublevel)
  local texture = frame:CreateTexture(nil, "ARTWORK", nil, sublevel)
  texture:SetSize(size, size)
  texture:SetAlpha(0)
  if mask then
    texture:AddMaskTexture(mask)
  end
  return texture
end

local function AddAlpha(group, order, from, to, duration, delay)
  local anim = group:CreateAnimation("Alpha")
  anim:SetOrder(order)
  anim:SetFromAlpha(from)
  anim:SetToAlpha(to)
  anim:SetDuration(duration)
  if delay then
    anim:SetStartDelay(delay)
  end
end

-- Adds the pluses to fx: specs size them (times unit), rise is in px.
local function AddPluses(fx, mask, specs, unit, rise)
  for i, spec in ipairs(specs) do
    local plus = NewTexture(fx.frame, mask, unit * spec.size, 1)
    CM.SetAtlas(plus, PLUS_ATLAS, false)
    fx.pluses[i], fx.order[i] = plus, i

    local fade = plus:CreateAnimationGroup()
    AddAlpha(fade, 1, 0, 1, LOOK.plusIn, spec.delay)
    AddAlpha(fade, 2, 1, 1, LOOK.plusHold)
    AddAlpha(fade, 3, 1, 0, LOOK.plusOut)
    fx.groups[#fx.groups + 1] = fade

    -- A group of its own, so the offset isn't dropped between the fade's steps.
    local move = plus:CreateAnimationGroup()
    local up = move:CreateAnimation("Translation")
    up:SetOffset(0, rise)
    up:SetDuration(LOOK.plusIn + LOOK.plusHold + LOOK.plusOut)
    up:SetStartDelay(spec.delay)
    fx.groups[#fx.groups + 1] = move
  end
end

--- Adds the animation over a plate's portrait (`size` px circle), behind its ring.
function FX.BuildHealFX(plate, size)
  local frame = CreateFrame("Frame", nil, plate)
  frame:SetAllPoints()
  frame:SetFrameLevel(plate:GetFrameLevel() - 1)

  local mask = frame:CreateMaskTexture()
  CM.SetAtlasMask(mask, "CircleMaskScalable")
  mask:SetSize(size, size)
  mask:SetPoint("CENTER")

  local fx = {
    frame = frame,
    spread = size * LOOK.spread,
    yMin = size * LOOK.yMin,
    yMax = size * LOOK.yMax,
    pluses = {},
    order = {},
    groups = {},
  }

  local wash = NewTexture(frame, mask, size, 0)
  wash:SetTexture(WHITE)
  wash:SetVertexColor(LOOK.color[1], LOOK.color[2], LOOK.color[3])
  wash:SetBlendMode("ADD")
  wash:SetPoint("CENTER")
  local flash = wash:CreateAnimationGroup()
  AddAlpha(flash, 1, 0, LOOK.washAlpha, LOOK.washIn)
  AddAlpha(flash, 2, LOOK.washAlpha, 0, LOOK.washOut)
  fx.groups[1] = flash

  AddPluses(fx, mask, LOOK.pluses, size, size * LOOK.rise)
  plate.healFX = fx
end

--- The pluses alone, over a health bar's fill and glow.
function FX.BuildBarHeal(bar, width)
  local look = LOOK.bar
  local frame = CreateFrame("Frame", nil, bar)
  frame:SetAllPoints()
  frame:SetFrameLevel(bar:GetFrameLevel() + 5)
  local fx = {
    frame = frame,
    spread = width * look.spread,
    yMin = look.yMin,
    yMax = look.yMax,
    pluses = {},
    order = {},
    groups = {},
  }
  AddPluses(fx, nil, look.pluses, 1, look.rise)
  bar.healFX = fx
end

-- Deals the slices out in a new order and places each plus somewhere in its own.
local function Scatter(fx)
  local order = fx.order
  for i = #order, 2, -1 do
    local j = math.random(i)
    order[i], order[j] = order[j], order[i]
  end
  local slice = fx.spread * 2 / #order
  for i, plus in ipairs(fx.pluses) do
    local x = -fx.spread + slice * (order[i] - 1 + math.random())
    local y = fx.yMin + (fx.yMax - fx.yMin) * math.random()
    plus:SetPoint("CENTER", fx.frame, "CENTER", x, y)
  end
end

function FX.PlayHealFX(plate)
  local fx = plate.healFX
  local now = GetTime()
  if fx.at and now - fx.at < LOOK.gap then
    return
  end
  fx.at = now
  for _, group in ipairs(fx.groups) do
    group:Stop()
  end
  Scatter(fx)
  for _, group in ipairs(fx.groups) do
    group:Play()
  end
end

--- Stops a running animation and lets the next heal play at once.
function FX.StopHealFX(host)
  host.healFX.at = nil
  for _, group in ipairs(host.healFX.groups) do
    group:Stop()
  end
end

--- A new unit on the plate, or a fresh open: the arcs snap and any animation stops.
function FX.Reset(plate)
  for _, arc in ipairs(plate.arcs) do
    arc.unit = nil
  end
  FX.StopHealFX(plate)
end
