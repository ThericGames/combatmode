-- tests/spec_lock_attack.lua: the Lock and Attack click-cast action (Support Mode only attacks),
-- and a slot that is off clearing the override we had set on its key.
return function(check, CM)
  local savedDB = CM.DB
  local savedSetText = CM.SetModeMacroText
  local savedReset = CM.ResetBindingOverride
  CM.DB = { char = { reticleTargeting = true }, global = {} }

  local normal, support
  CM.SetModeMacroText = function(_, normalText, supportText)
    normal, support = normalText, supportText
  end
  local cleared = 0
  CM.ResetBindingOverride = function(settings)
    cleared = cleared + 1
    savedReset(settings)
  end

  local slot = { enabled = true, key = "SHIFT-BUTTON1", value = "LOCKANDATTACK" }
  CM.SetNewBinding(slot)
  local head = "/clearfocus [@focus,dead]\n/cleartarget [dead,harm]\n"
    .. "/tar [@mouseover,harm,nodead][@focus,harm,nodead]"
  local tail = "\n/focus [harm,nodead]\n/startattack [harm,nodead]"
  check("Standard falls back to the game's pick", normal, head .. "[@anyenemy]" .. tail)
  check("Support Mode only attacks", support, CM.Constants.Macros.CM_StartAttack)

  CM.DB.char.strictCrosshair = true
  CM.SetNewBinding(slot)
  check("Strict Crosshair drops the game's pick", normal, head .. tail)
  check(
    "Support Mode honors Strict Crosshair",
    support,
    CM.ApplyStrictCrosshair(CM.Constants.Macros.CM_StartAttack)
  )

  slot.enabled = false
  CM.SetNewBinding(slot)
  check("a slot turned off clears its override", cleared, 1)
  CM.SetNewBinding(slot)
  check("a key we don't override is left alone", cleared, 1)

  CM.ResetBindingOverride = savedReset
  CM.SetModeMacroText = savedSetText
  CM.DB = savedDB
end
