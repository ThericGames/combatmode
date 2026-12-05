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

  CM.DB = savedDB
  CM.RebuildUnregisteredMacros = savedUnregistered
end
