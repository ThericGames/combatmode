-- tests/spec_composed_macros.lua: composed macro bodies are remembered per character for character
-- macros, so a same-named macro made on another character is never written over.

return function(check, CM, env)
  local savedDB = CM.DB
  CM.DB = {
    char = { reticleTargeting = true, composedMacros = {} },
    global = { composedMacros = { Bolt = "/cast Fireball", Heal = "/cast Rejuvenation" } },
  }
  local pre = CM.GetActiveTargetingPreline()
  env.macros = {
    [121] = { name = "Bolt", body = pre .. "\n/cast Wrath" },
    [122] = { name = "Heal", body = pre .. "\n/cast Rejuvenation" },
  }

  CM.RebuildComposedMacros()
  check("another character's body is not written", env.macros[121].body, pre .. "\n/cast Wrath")
  check("another character's body is not shown", CM.GetEditableMacroBody("Bolt"), "/cast Wrath")
  check("a matching macro is taken over", CM.DB.char.composedMacros.Heal, "/cast Rejuvenation")
  check("a different one is not", CM.DB.char.composedMacros.Bolt, nil)

  -- Changing the preline still rebuilds the character's own macros from their saved body.
  CM.DB.global.targetingMacroPrelineEnemyOverride = "/tar [@anyenemy]"
  CM.DB.global.targetingMacroPrelineAutoLockEnemyOverride = "/tar [@anyenemy]"
  CM.RebuildComposedMacros()
  check("taken over macro follows", env.macros[122].body, "/tar [@anyenemy]\n/cast Rejuvenation")
  check("the other keeps its own text", env.macros[121].body, "/tar [@anyenemy]\n/cast Wrath")

  env.macros = {}
  CM.DB = savedDB
end
