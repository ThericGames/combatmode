-- tests/spec_start_attack.lua: Start Auto Attack With Abilities and Strict Crosshair Targeting in
-- a bar key's macro: a harmful melee spell (no range) is gated, one cast around you (War Stomp) is
-- not, helpful spells get neither line.
return function(check, CM, env)
  local spells = env.C_Spell
  local spellBook = env.C_SpellBook
  local saved = {}
  local function swap(owner, key, value)
    saved[#saved + 1] = { owner, key, owner[key] }
    owner[key] = value
  end
  local harmful = true
  local function nothing()
    return nil
  end
  swap(env, "IsAutoRepeatSpell", false)
  swap(spells, "IsAutoRepeatSpell", function()
    return false
  end)
  swap(spells, "IsSpellHarmful", function()
    return harmful
  end)
  swap(spells, "IsSpellHelpful", function()
    return not harmful
  end)
  swap(spells, "GetSpellInfo", function()
    return { name = "Sinister Strike", minRange = 0, maxRange = 0, spellID = 1752 }
  end)
  local rangeText = "Melee Range"
  swap(env, "MELEE_RANGE", "Melee Range")
  swap(env, "C_TooltipInfo", {
    GetSpellByID = function()
      return { lines = { { leftText = "Sinister Strike" }, { rightText = rangeText } } }
    end,
  })
  swap(spells, "GetSpellSubtext", function()
    return ""
  end)
  swap(spellBook, "FindBaseSpellByID", nothing)
  swap(spellBook, "FindSpellOverrideByID", nothing)
  swap(CM, "GetDisplayedActionSlotInfo", function()
    return "spell", 1752
  end)
  swap(CM, "DB", { char = { reticleTargeting = true }, global = {} })
  local char = CM.DB.char

  local function build()
    return CM.BuildClickCastMacroText("ACTIONBUTTON1")
  end
  local function at(text, needle)
    return text:find(needle, 1, true)
  end

  check("off adds no attack", at(build(), "/startattack"), nil)
  check("off adds no stop", at(build(), "/stopmacro"), nil)

  char.startAttackWithAbilities = true
  local text = build()
  check("attack is conditioned", at(text, "\n/startattack [harm]\n/click") ~= nil, true)
  check("attack alone adds no stop", at(text, "/stopmacro"), nil)

  char.strictCrosshair = true
  text = build()
  check(
    "stop, then attack, then cast",
    at(text, "\n/stopmacro [noharm]\n/startattack\n/click") ~= nil,
    true
  )
  check("secure macro limit", #text <= 255, true)
  check("a composer melee attack is held back", CM.SpellNeedsHostileTarget("Sinister Strike"), true)

  rangeText = nil
  text = build()
  check("no target needed, no stop", at(text, "/stopmacro"), nil)
  check(
    "no target needed, conditioned attack",
    at(text, "\n/startattack [harm]\n/click") ~= nil,
    true
  )
  check("composer leaves it alone", CM.SpellNeedsHostileTarget("War Stomp"), false)
  swap(env, "MELEE_RANGE", nil)
  check("unreadable range stays held back", at(build(), "/stopmacro [noharm]") ~= nil, true)
  env.MELEE_RANGE = "Melee Range"
  rangeText = "Melee Range"

  -- The longest default preline (Auto Target Lock) on a main bar key still has room for it.
  char.autoTargetLockOnAttack = true
  for _, strict in ipairs({ false, true }) do
    char.strictCrosshair = strict
    text = build()
    check("auto lock keeps the auto attack", at(text, "\n/startattack") ~= nil, true)
    check("auto lock within the limit", #text <= 255, true)
    check("a short line keeps the dead-focus clear", at(text, "/clearfocus") ~= nil, true)
  end

  -- ElvUI with key-down casting is the longest /click line: the dead-focus clear gives way, not
  -- the auto attack or the strict stop.
  swap(env, "ElvUI_Bar1Button10", {
    IsShown = function()
      return true
    end,
  })
  swap(env.C_CVar, "GetCVar", function(name)
    return name == "ActionButtonUseKeyDown" and "1" or nil
  end)
  for _, strict in ipairs({ false, true }) do
    char.strictCrosshair = strict
    text = CM.BuildClickCastMacroText("ACTIONBUTTON10")
    check("long line uses the addon bar", at(text, "ElvUI_Bar1Button10 LeftButton 1") ~= nil, true)
    check("long line keeps the auto attack", at(text, "\n/startattack") ~= nil, true)
    check("long line keeps the strict stop", at(text, "/stopmacro [noharm]") ~= nil, strict)
    check("long line drops the dead-focus clear", at(text, "/clearfocus"), nil)
    check("long line still locks", at(text, "\n/focus [nodead,harm]\n") ~= nil, true)
    check("long line within the limit", #text <= 255, true)
  end

  harmful = false
  text = build()
  check("helpful spell gets no attack", at(text, "/startattack"), nil)
  check("helpful spell gets no stop", at(text, "/stopmacro"), nil)

  for i = #saved, 1, -1 do
    local entry = saved[i]
    entry[1][entry[2]] = entry[3]
  end
end
