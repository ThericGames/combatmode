-- tests/spec_lock_crosshair.lua: Target Lock Behavior picks the Target Lock key's two texts, and
-- Toggle (Crosshair Only) never locks the hard target and clears it when nothing is locked.
return function(check, CM)
  local macros = CM.Constants.Macros
  local savedDB = CM.DB
  local savedSetText = CM.SetModeMacroText
  CM.DB = { char = { reticleTargeting = true }, global = {} }

  local normal, support
  CM.SetModeMacroText = function(_, normalText, supportText)
    normal, support = normalText, supportText
  end
  local function apply(behavior)
    CM.DB.char.targetLockBehavior = behavior
    normal, support = nil, nil
    CM.ApplyToggleFocusTargetBinding()
  end
  local function has(text, needle)
    return text:find(needle, 1, true) ~= nil
  end

  apply(nil)
  check("unset behavior is Toggle", normal, macros.CM_ToggleFocusEnemy)
  check("unset behavior is Toggle in Support Mode", support, macros.CM_ToggleFocusSupport)
  apply("toggle")
  check("Toggle enemy text", normal, macros.CM_ToggleFocusEnemy)
  apply("switch")
  check("Switch Target enemy text", normal, macros.CM_SwitchFocusEnemy)
  check("Switch Target support text", support, macros.CM_SwitchFocusSupport)
  apply("crosshair")
  check("Crosshair Only enemy text", normal, macros.CM_CrosshairFocusEnemy)
  check("Crosshair Only support text", support, macros.CM_CrosshairFocusSupport)

  for _, text in ipairs({ normal, support }) do
    check("defined", type(text), "string")
    check("press again unlocks", text:find("/focus [@focus,exists] none; ", 1, true), 1)
    check("never locks the hard target", has(text, "@target"), false)
    check("clears an unlocked target", has(text, "\n/cleartarget [@focus,noexists]\n"), true)
    check("keeps the lock targeted", has(text, "\n/tar [@focus,exists]"), true)
  end
  check("enemy text locks a living enemy", has(normal, "[@mouseover,harm,nodead]"), true)
  check("support text locks an ally", has(support, "[@mouseover,help][@softfriend,help]"), true)
  check("support text never locks an enemy", has(support, "harm"), false)

  CM.SetModeMacroText = savedSetText
  CM.DB = savedDB
end
