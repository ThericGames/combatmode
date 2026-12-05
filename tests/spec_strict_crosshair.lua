-- tests/spec_strict_crosshair.lua: Strict Crosshair Targeting drops the @anyenemy branch from the
-- default prelines (never from a saved override), and composed macros stay recognised after the
-- preline they were built with has been replaced.
return function(check, CM)
  local savedDB = CM.DB
  local savedUnregistered = CM.RebuildUnregisteredMacros
  CM.RebuildUnregisteredMacros = nil
  CM.DB = { char = { reticleTargeting = true }, global = { composedMacros = {} } }
  local char, global = CM.DB.char, CM.DB.global

  local function has(text, needle)
    return text:find(needle, 1, true) ~= nil
  end

  check(
    "on by default outside Retail",
    CM.Constants.DatabaseDefaults.char.strictCrosshair,
    not CM.IsRetailClient
  )

  for _, autoLock in ipairs({ false, true }) do
    char.autoTargetLockOnAttack = autoLock
    char.strictCrosshair = false
    local loose = CM.GetActiveTargetingPreline()
    check("default keeps anyenemy", has(loose, "@anyenemy"), true)
    for _, on in ipairs({ true, 1 }) do
      char.strictCrosshair = on
      local strict = CM.GetActiveTargetingPreline()
      check("strict drops anyenemy", has(strict, "anyenemy"), false)
      check("strict drops the whole branch", has(strict, "[nomounted]"), false)
      check("strict leaves no empty condition", has(strict, "[]"), false)
      check("strict keeps mouseover", has(strict, "@mouseover,harm,nodead"), true)
      check("strict keeps Target Lock", has(strict, "@focus,harm"), true)
    end
    check("loose macro still recognised", CM.IsComposedMacroBody(loose .. "\n/cast Shot"), true)
  end

  char.autoTargetLockOnAttack = false
  local attack =
    "/tar [@focus,harm];[nomounted,@mouseover,harm,nodead][nomounted,@anyenemy]\n/startattack"
  check(
    "attack action is covered",
    CM.ApplyStrictCrosshair(attack),
    "/tar [@focus,harm];[nomounted,@mouseover,harm,nodead]\n/startattack [harm,nodead]"
  )
  check(
    "pet attack needs a hostile target",
    CM.ApplyStrictCrosshair("/tar [@anyenemy]\n/petattack"),
    "/tar \n/petattack [harm,nodead]"
  )

  global.reticleTargetingCVarOverrides = { SoftTargetEnemy = 3 }
  local function softEnemy()
    return CM.GetEffectiveReticleTargetingCVarValues().SoftTargetEnemy
  end
  char.strictCrosshair = true
  check("strict turns enemy soft targeting off", softEnemy(), 0)
  char.strictCrosshair = false
  check("off keeps the player's value", softEnemy(), 3)
  char.strictCrosshair = true

  global.targetingMacroPrelineEnemyOverride = "/tar [@anyenemy]"
  check("custom preline leaves soft targeting alone", softEnemy(), 3)
  check("saved override wins", CM.GetActiveTargetingPreline(), "/tar [@anyenemy]")
  check("override is reported", CM.HasCustomTargetingPreline(), true)

  -- Saving an untouched field used to store the default itself: that is not a custom preline.
  global.targetingMacroPrelineEnemyOverride = CM.TargetingMacroPrelinesDefaults.enemy
  check("a saved default is not custom", CM.HasCustomTargetingPreline(), false)
  check("strict applies over a saved default", CM.IsStrictCrosshairActive(), true)

  -- Support Mode builds without Auto Target Lock, so it follows the other field.
  char.autoTargetLockOnAttack = true
  global.targetingMacroPrelineEnemyOverride = "/tar [@anyenemy]"
  check("strict follows the field in use", CM.IsStrictCrosshairActive(), true)
  check("support mode follows its own field", CM.IsStrictCrosshairActive(true), false)
  char.autoTargetLockOnAttack = false

  global.targetingMacroPrelineEnemyOverride = nil
  char.reticleTargeting = false
  check("strict needs Reticle Targeting", CM.IsStrictCrosshairActive(), false)
  check("no strict preline without it", has(CM.GetActiveTargetingPreline(), "@anyenemy"), true)
  char.reticleTargeting = true

  -- Custom A is in use, then replaced by custom B, then reset.
  local first = "/tar [@mouseover,harm]"
  local macro = first .. "\n/cast Shot"
  global.targetingMacroPrelineEnemyOverride = first
  CM.RebuildComposedMacros()
  global.targetingMacroPrelineEnemyOverride = "/tar [@mouseover,harm,nodead]"
  CM.RebuildComposedMacros()
  check("recognised after a second edit", CM.IsComposedMacroBody(macro), true)
  global.targetingMacroPrelineEnemyOverride = nil
  CM.RebuildComposedMacros()
  check("recognised after a reset", CM.IsComposedMacroBody(macro), true)
  check("a longer line is not a preline", CM.IsComposedMacroBody(first .. "[help]\n/cast X"), false)

  for i = 1, 30 do
    global.targetingMacroPrelineEnemyOverride = "/tar [@mouseover] " .. i
    CM.RebuildComposedMacros()
  end
  check("history is capped", #global.composedPrelines, 20)

  -- The Reticle Targeting dropdown is a view over reticleTargeting + strictCrosshair.
  global.targetingMacroPrelineEnemyOverride = nil
  for _, mode in ipairs({ "standard", "strict", "off", "standard", "off", "strict" }) do
    CM.StoreReticleTargetingMode(mode)
    check("mode round trip", CM.GetReticleTargetingMode(), mode)
  end
  CM.StoreReticleTargetingMode("off")
  check("off keeps the strict choice", char.strictCrosshair, true)
  check("off turns Reticle Targeting off", char.reticleTargeting, false)

  global.targetingMacroPrelineEnemyOverride = "/tar [@anyenemy]"
  CM.StoreReticleTargetingMode("standard")
  check("custom preline reads as standard", CM.GetReticleTargetingMode(), "standard")
  check("custom preline keeps the strict choice", char.strictCrosshair, true)
  global.targetingMacroPrelineEnemyOverride = nil
  check("strict returns without the preline", CM.GetReticleTargetingMode(), "strict")

  -- Composer macros: attacks need a hostile target, everything else still runs.
  local savedNeeds = CM.SpellNeedsHostileTarget
  CM.SpellNeedsHostileTarget = function(spell)
    return spell == "Smite" or spell == "Shot"
  end
  local function composed(body)
    local pre = CM.GetActiveTargetingPreline()
    return (CM.ComposeMacroText(body):sub(#pre + 2))
  end
  char.strictCrosshair = true
  for _, case in ipairs({
    { "#showtooltip\n/cast Smite", "#showtooltip\n/stopmacro [noharm]\n/cast Smite" },
    {
      "/cast [@player] Heal\n/cast Smite",
      "/cast [@player] Heal\n/stopmacro [noharm]\n/cast Smite",
    },
    { "/startattack\n/cast !Shot", "/stopmacro [noharm]\n/startattack\n/cast !Shot" },
    { "/cast Smite\n/cast [@player] Heal", "/cast [harm] Smite\n/cast [@player] Heal" },
    { "/cast [help] Heal; Smite", "/cast [help] Heal; [harm] Smite" },
    { "/cast [mod] Smite; Heal", "/cast [mod,harm] Smite; Heal" },
    { "/petattack\n/use 13", "/petattack [harm,nodead]\n/use 13" },
    {
      "/castsequence reset=3 Smite, Shot\n/cast Heal",
      "/castsequence [harm] reset=3 Smite, Shot\n/cast Heal",
    },
    { "/cast Heal", "/cast Heal" },
    { "/cast [@mouseover,harm] Smite", "/cast [@mouseover,harm] Smite" },
  }) do
    check("strict composer macro", composed(case[1]), case[2])
  end
  check(
    "budget counts the stop",
    CM.ComposedMacroBodyBudget("/cast Smite"),
    CM.ComposedMacroBodyBudget() - #"/stopmacro [noharm]\n"
  )
  char.strictCrosshair = false
  check("standard leaves the body alone", composed("/cast Smite"), "/cast Smite")
  CM.SpellNeedsHostileTarget = savedNeeds

  CM.DB = savedDB
  CM.RebuildUnregisteredMacros = savedUnregistered
end
