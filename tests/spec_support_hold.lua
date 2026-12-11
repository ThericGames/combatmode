-- tests/spec_support_hold.lua: the Support Mode key's secure snippet run against plain tables: a
-- toggle by default, a hold (on while the key is down) with Hold Support Mode Key.
return function(check, CM)
  local changes = 0
  local attrs = { sm = 0, smenter = "ENTER", smexit = "EXIT", useOnKeyDown = true }
  -- Stands in for both the handler (`owner`) and the key button (`self`).
  local frame = {}
  function frame:GetAttribute(name)
    return attrs[name]
  end
  function frame:SetAttribute(name, value)
    attrs[name] = value
  end
  function frame:GetFrameRef()
    return nil
  end
  function frame:CallMethod(name)
    if name == "SupportModeChanged" then
      changes = changes + 1
    end
  end

  local click = assert(loadstring("local self, button, down = ...\n" .. CM.SupportModeKeySnippet))
  local function press()
    return click(frame, "LeftButton", true)
  end
  local function release()
    return click(frame, "LeftButton", false)
  end

  -- Toggle (default): each press flips the mode, the release is dropped.
  check("toggle: a press runs the click", press(), nil)
  check("toggle: a press enters", attrs.sm, 1)
  check("toggle: enter macro", attrs.macrotext, "ENTER")
  check("toggle: the release is dropped", release(), false)
  check("toggle: the release keeps the mode", attrs.sm, 1)
  press()
  check("toggle: the next press leaves", attrs.sm, 0)
  check("toggle: exit macro", attrs.macrotext, "EXIT")
  check("toggle: macro still runs on the press", attrs.useOnKeyDown, true)
  check("toggle: two changes reported", changes, 2)

  -- Hold: on while the key is down; the release runs the exit macro.
  attrs.smhold = 1
  check("hold: a press runs the click", press(), nil)
  check("hold: a press enters", attrs.sm, 1)
  check("hold: enter macro", attrs.macrotext, "ENTER")
  check("hold: the press runs the macro on key down", attrs.useOnKeyDown, true)
  check("hold: a press with the mode on is dropped", press(), false)
  check("hold: the release runs the click", release(), nil)
  check("hold: the release leaves", attrs.sm, 0)
  check("hold: exit macro", attrs.macrotext, "EXIT")
  check("hold: the release runs the macro on key up", attrs.useOnKeyDown, false)
  check("hold: a second release is dropped", release(), false)
  check("hold: four changes reported", changes, 4)

  -- The option turned on with the mode already on: the press changes nothing, the release leaves.
  attrs.sm = 1
  check("hold: stale mode, press dropped", press(), false)
  check("hold: stale mode kept by the press", attrs.sm, 1)
  release()
  check("hold: stale mode left on release", attrs.sm, 0)
end
