-- tests/spec_cycle_acquire.lua: the Cycle Lock keys store a second text for a press with nothing
-- locked, and Strict Crosshair Targeting leaves the game's pick out of it.
return function(check, CM)
  local savedDB = CM.DB
  local savedSetText = CM.SetModeMacroText
  CM.DB = { char = { reticleTargeting = true }, global = {} }
  local char = CM.DB.char

  local buttons = {}
  CM.SetModeMacroText = function(frame)
    buttons[#buttons + 1] = frame
  end
  CM.ApplyCycleFocusBindings()
  check("both cycle keys get their texts", #buttons, 2)

  local stored = {}
  local savedSetAttribute = {}
  for i = 1, 2 do
    local button = buttons[i]
    savedSetAttribute[i] = rawget(button, "SetAttribute")
    rawset(button, "SetAttribute", function(_, name, value)
      if name == "lockacquire" then
        stored[i] = value
      end
    end)
  end

  local function apply()
    CM.ApplyCycleFocusBindings()
    check("both keys acquire alike", stored[1], stored[2])
    return stored[1]
  end
  local function has(text, needle)
    return text:find(needle, 1, true) ~= nil
  end

  local loose = apply()
  check("aimed enemy comes first", has(loose, "/tar [@mouseover,harm,nodead][@anyenemy"), true)
  check("locks the target", has(loose, "\n/focus [@target,harm,nodead]"), true)
  check("does not cycle", has(loose, "/targetenemy"), false)

  char.strictCrosshair = true
  local strict = apply()
  check("strict drops the game's pick", has(strict, "anyenemy"), false)
  check("strict keeps the crosshair", has(strict, "/tar [@mouseover,harm,nodead]\n"), true)
  check("strict locks the target", has(strict, "\n/focus [@target,harm,nodead]"), true)

  for i = 1, 2 do
    rawset(buttons[i], "SetAttribute", savedSetAttribute[i])
  end
  CM.SetModeMacroText = savedSetText
  CM.DB = savedDB
end
