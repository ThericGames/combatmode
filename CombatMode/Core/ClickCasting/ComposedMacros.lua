---------------------------------------------------------------------------------------
--  Core/ClickCasting/ComposedMacros.lua — CLICKCAST — preline + user body WoW macros
---------------------------------------------------------------------------------------
--  What it does: Builds real WoW macros (preline + user-written body) so macros keep reticle
--  targeting without hand-copying the preline. They are dragged to action bars from the
--  Reticle Targeting Macros shelf, or picked in a click-cast Run MACRO slot.
--  Architecture / how it works:
--    • CM.ComposeMacroText(body) — active preline (CM.GetActiveTargetingPreline) + "\n" + body.
--      Under Strict Crosshair the body's attacks need a hostile target: one stop line, or a
--      condition per attack when other casts follow. The saved body stays as typed.
--    • Budget — a plain macro is capped at 255 chars. CM.ComposedMacroBodyBudget(body) = 255 -
--      #preline - newline - strict additions (editor counter and maxLetters).
--    • CM.SaveComposedMacro — create/edit the macro (character macro unless Account-Wide
--      Binds) and remember its body in composedMacros[name]: CM.DB.global for a general macro,
--      CM.DB.char for a character one.
--    • CM.RebuildComposedMacros — re-edits registered macros whose text no longer matches the
--      active preline (Auto Target Lock / Strict Crosshair / preline override changes).
--      Runs from RefreshClickCastMacros and at login; skipped in combat.
--      Prelines that were in use are remembered (CM.DB.global.composedPrelines, newest last),
--      so saved macros are still recognised after a custom preline is edited again or reset.
--      Hand-written macros are never rewritten on the strength of that history.
--      Other macros opening with an older ACM preline get only that part swapped
--      (CM.RebuildUnregisteredMacros).
--    • CM.EnumerateMacros / CM.IsComposedMacroBody feed the Click Casting macro dropdown
--      (icon + whether a macro opens with an ACM targeting preline); CM.EnumerateComposedMacros
--      lists only those, for the draggable Reticle Targeting Macros shelf.
--  Does not: Build click-cast proxy macrotext (TargetingMacroBuilder) or draw the editor UI.
--  Related: Core/ClickCasting/TargetingMacroBuilder.lua, Core/ClickCasting/BindingOverrides.lua,
--  UI/Editors/ComposedMacroEditor.lua, UI/Options/Tabs/TabReticleTargeting.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local CreateMacro = _G.CreateMacro
local DeleteMacro = _G.DeleteMacro
local EditMacro = _G.EditMacro
local GetMacroBody = _G.GetMacroBody
local GetMacroInfo = _G.GetMacroInfo
local GetNumMacros = _G.GetNumMacros
local InCombatLockdown = _G.InCombatLockdown

-- Lua stdlib
local format = _G.string.format
local ipairs = _G.ipairs
local pairs = _G.pairs
local strtrim = _G.strtrim
local tremove = _G.table.remove
local type = _G.type

local MACRO_MAX = 255
local MACRO_NAME_MAX = 16
local QUESTION_MARK_ICON = 134400 -- lets #showtooltip drive the icon
local DEFAULT_MAX_ACCOUNT_MACROS = 120
local DEFAULT_MAX_CHARACTER_MACROS = 18
local PRELINE_HISTORY_MAX = 20
local PRELINE_OVERRIDE_KEYS = {
  "targetingMacroPrelineEnemyOverride",
  "targetingMacroPrelineAutoLockEnemyOverride",
}

CM.ComposedMacroNameMax = MACRO_NAME_MAX

local function Say(msg)
  print(CM.Constants.BasePrintMsg .. "|cff909090: " .. msg .. "|r")
end

local function Preline()
  return CM.GetActiveTargetingPreline and CM.GetActiveTargetingPreline() or ""
end

--- Keeps `pre` among the prelines macros may still open with.
local function RememberPreline(pre)
  if type(pre) ~= "string" or strtrim(pre) == "" then
    return
  end
  pre = strtrim(pre)
  local global = CM.DB.global
  global.composedPrelines = global.composedPrelines or {}
  local history = global.composedPrelines
  for i = #history, 1, -1 do
    if history[i] == pre then
      tremove(history, i)
    end
  end
  history[#history + 1] = pre
  while #history > PRELINE_HISTORY_MAX do
    tremove(history, 1)
  end
end

--- Remembers the saved overrides and the active preline (last, so it is dropped last).
local function RememberPrelines()
  for _, key in ipairs(PRELINE_OVERRIDE_KEYS) do
    RememberPreline(CM.DB.global[key])
  end
  RememberPreline(Preline())
end

local CAST_COMMANDS = {
  ["/cast"] = true,
  ["/use"] = true,
  ["/castsequence"] = true,
  ["/castrandom"] = true,
}
local ATTACK_COMMANDS = { ["/startattack"] = true, ["/petattack"] = true }

--- How a [condition] block relates to the target: "harm" (already needs a hostile one),
--- "aimed" (names another unit, or wants something else) or "open".
local function BlockKind(block)
  local kind = "open"
  for token in block:sub(2, -2):gmatch("[^,]+") do
    token = strtrim(token):lower()
    local unit = token:match("^@(.*)") or token:match("^target%s*=(.*)")
    if (unit and strtrim(unit) ~= "target") or token == "help" then
      return "aimed"
    elseif token == "noharm" or token == "noexists" then
      return "aimed"
    elseif token == "harm" then
      kind = "harm"
    end
  end
  return kind
end

--- True when every spell listed in a /cast clause needs a hostile target.
local function SpellsNeedHostileTarget(command, text)
  if command == "/castsequence" then
    text = text:gsub("^reset=%S+", "")
  end
  local found = false
  for entry in text:gmatch("[^,]+") do
    local spell = strtrim((strtrim(entry):gsub("^!", "")))
    if spell ~= "" then
      if not CM.SpellNeedsHostileTarget(spell) then
        return false
      end
      found = true
    end
  end
  return found
end

--- One ";" clause of a command: its text with the hostile condition added where it is missing,
--- whether anything was added, and whether stopping the macro would change nothing for it.
local function GateClause(command, clause)
  local blocks, rest = {}, strtrim(clause)
  while true do
    local block, after = rest:match("^(%b[])%s*(.*)$")
    if not block then
      break
    end
    blocks[#blocks + 1] = block
    rest = after
  end
  local attack = ATTACK_COMMANDS[command]
  if attack then
    if rest ~= "" then
      return clause, false, false -- a named unit
    end
  elseif not SpellsNeedHostileTarget(command, rest) then
    return clause, false, rest == ""
  end
  local condition = attack and "harm,nodead" or "harm"
  if #blocks == 0 then
    local gated = "[" .. condition .. "]"
    return rest == "" and gated or (gated .. " " .. rest), true, true
  end
  local changed, stopSafe = false, true
  for i, block in ipairs(blocks) do
    local kind = BlockKind(block)
    if kind == "aimed" then
      stopSafe = false
    elseif kind == "open" then
      local inner = strtrim(block:sub(2, -2))
      blocks[i] = "[" .. (inner == "" and condition or (inner .. "," .. condition)) .. "]"
      changed = true
    end
  end
  local gated = table.concat(blocks)
  return rest == "" and gated or (gated .. " " .. rest), changed, stopSafe
end

--- A body line: the gated version, whether it differs, and whether a stop ahead of it is safe.
local function GateLine(line)
  local command, args = line:match("^%s*(/%a+)(.*)$")
  command = command and command:lower()
  if not (command and (CAST_COMMANDS[command] or ATTACK_COMMANDS[command])) then
    return line, false, true
  end
  local clauses, changed, stopSafe = {}, false, true
  for clause in (args .. ";"):gmatch("([^;]*);") do
    local text, added, safe = GateClause(command, clause)
    clauses[#clauses + 1] = strtrim(text)
    changed = changed or added
    stopSafe = stopSafe and safe
  end
  if not changed then
    return line, false, stopSafe
  end
  return strtrim(command .. " " .. table.concat(clauses, "; ")), true, stopSafe
end

--- `body` as Strict Crosshair Targeting runs it (unchanged while that is off): a stop ahead of the
--- first attack when everything after it attacks too, else a hostile condition on each attack, so
--- heals, buffs and casts aimed at another unit still run.
local function StrictBody(body)
  if body == "" or not CM.IsStrictCrosshairActive() then
    return body
  end
  local lines, gated = {}, {}
  local first, canStop = nil, true
  for line in (body .. "\n"):gmatch("([^\n]*)\n") do
    local text, changed, stopSafe = GateLine(line)
    lines[#lines + 1] = line
    gated[#gated + 1] = text
    if changed and not first then
      first = #lines
    end
    if first and not stopSafe then
      canStop = false
    end
  end
  if not first then
    return body
  end
  if not canStop then
    return table.concat(gated, "\n")
  end
  table.insert(lines, first, CM.StrictStopLine)
  return table.concat(lines, "\n")
end

function CM.ComposeMacroText(body)
  body = StrictBody(body or "")
  local pre = Preline()
  if pre == "" then
    return body
  end
  return pre .. "\n" .. body
end

--- Characters Strict Crosshair Targeting adds to `body`.
function CM.ComposedMacroStrictLength(body)
  return #StrictBody(body or "") - #(body or "")
end

--- Characters left for the user's body after the preline, the joining newline and whatever
--- Strict Crosshair Targeting adds to `body`.
function CM.ComposedMacroBodyBudget(body)
  local pre = Preline()
  local used = pre ~= "" and (#pre + 1) or 0
  return MACRO_MAX - used - CM.ComposedMacroStrictLength(body)
end

local function NormalizeBody(body)
  return strtrim((body or ""):gsub("\r\n?", "\n"))
end

--- Registry of composed macros: name -> the body the player typed after the preline. General
--- macros are remembered account-wide, character macros per character, so two characters can use
--- the same name.
local function Registry(perCharacter)
  local db = perCharacter and CM.DB.char or CM.DB.global
  db.composedMacros = db.composedMacros or {}
  return db.composedMacros
end

local function AccountMax()
  return _G.MAX_ACCOUNT_MACROS or DEFAULT_MAX_ACCOUNT_MACROS
end

--- Slot index of the macro called `name` (general 1..n, character from MAX_ACCOUNT_MACROS + 1),
--- or nil. Scans by index so it never depends on name lookups in GetMacroInfo / EditMacro.
--- `perCharacter` true or false searches only that list; nil searches general, then character.
local function MacroIndex(name, perCharacter)
  if not name or name == "" then
    return nil
  end
  local globalCount, charCount = GetNumMacros()
  local accountMax = AccountMax()
  if perCharacter ~= true then
    for i = 1, globalCount do
      if GetMacroInfo(i) == name then
        return i
      end
    end
  end
  if perCharacter ~= false then
    for i = accountMax + 1, accountMax + charCount do
      if GetMacroInfo(i) == name then
        return i
      end
    end
  end
  return nil
end

--- Body saved for a composed macro (nil when the macro was not made by the composer).
function CM.GetComposedMacroBody(name)
  local index = CM.DB and MacroIndex(name)
  if not index then
    return nil
  end
  return Registry(index > AccountMax())[name]
end

--- Edits `editing` in place (renaming it when `name` differs), else creates a new macro.
local function WriteMacro(name, body, text, editing, onDone)
  local index = MacroIndex(editing or name)
  local perCharacter
  if index then
    perCharacter = index > AccountMax()
    EditMacro(index, name, nil, text)
    if editing and editing ~= name then
      Registry(perCharacter)[editing] = nil
    end
  else
    local globalCount, charCount = GetNumMacros()
    perCharacter = not CM.DB.char.useGlobalBindings
    local limit, count
    if perCharacter then
      limit, count = _G.MAX_CHARACTER_MACROS or DEFAULT_MAX_CHARACTER_MACROS, charCount
    else
      limit, count = _G.MAX_ACCOUNT_MACROS or DEFAULT_MAX_ACCOUNT_MACROS, globalCount
    end
    if count >= limit then
      Say(
        perCharacter and L["Your character macro list is full."]
          or L["Your general macro list is full."]
      )
      return
    end
    CreateMacro(name, QUESTION_MARK_ICON, text, perCharacter)
  end
  Registry(perCharacter)[name] = body
  RememberPrelines()
  if onDone then
    onDone()
  end
end

--- Deletes the macro `name` (and its remembered body). Action bar slots holding it go empty.
function CM.DeleteComposedMacro(name, onDone)
  if InCombatLockdown() then
    Say(L["Cannot delete a macro while in combat."])
    return false
  end
  local index = MacroIndex(name)
  if index then
    DeleteMacro(index)
    Registry(index > AccountMax())[name] = nil
  end
  if onDone then
    onDone()
  end
  return true
end

--- Creates or updates the macro (preline + body) and remembers the body for auto-rebuild.
--- `editing` is the name of the macro being edited (nil for a new one): it is updated in place
--- and renamed when `name` differs, instead of creating a second macro.
function CM.SaveComposedMacro(name, body, onDone, editing)
  if InCombatLockdown() then
    Say(L["Cannot save a macro while in combat."])
    return false
  end
  name = strtrim(name or "")
  body = NormalizeBody(body)
  if name == "" then
    Say(L["Enter a macro name."])
    return false
  end
  if #name > MACRO_NAME_MAX then
    Say(format(L["Macro names are limited to %d characters."], MACRO_NAME_MAX))
    return false
  end
  if body == "" then
    Say(L["Enter the macro text to run after the targeting preline."])
    return false
  end
  local text = CM.ComposeMacroText(body)
  if #text > MACRO_MAX then
    Say(format(L["Macro is %d characters over the %d limit."], #text - MACRO_MAX, MACRO_MAX))
    return false
  end

  if editing and not MacroIndex(editing) then
    editing = nil -- deleted since the editor opened: save as a new macro
  end
  -- Taking the name of a different macro needs confirmation (the one being edited is fine).
  if name ~= editing and MacroIndex(name) then
    CM.UI.Confirm('A macro named "' .. name .. '" already exists. Overwrite it?', function()
      WriteMacro(name, body, text, nil, onDone)
    end)
    return true
  end
  WriteMacro(name, body, text, editing, onDone)
  return true
end

local MatchingPreline -- defined below

local overflowWarned = {} -- session-only; avoids spamming the same warning

--- Before 5.6.1 every composed body was saved account-wide. A character macro takes over the
--- entry of its name only while it still holds that body: otherwise the entry is another
--- character's.
local function AdoptCharacterMacros()
  local own = Registry(true)
  for name, body in pairs(Registry(false)) do
    local index = own[name] == nil and MacroIndex(name, true)
    local current = index and GetMacroBody(index)
    if current then
      local pre = MatchingPreline(current)
      local tail = pre and strtrim(current:sub(#pre + 1))
      if
        current == CM.ComposeMacroText(body)
        or (tail and (tail == body or tail == StrictBody(body)))
      then
        own[name] = body
      end
    end
  end
end

--- Re-edits composed macros whose body no longer matches the active preline.
function CM.RebuildComposedMacros()
  if not CM.DB then
    return
  end
  RememberPrelines()
  AdoptCharacterMacros()
  if InCombatLockdown() then
    return
  end
  for _, perCharacter in ipairs({ false, true }) do
    for name, body in pairs(Registry(perCharacter)) do
      local index = MacroIndex(name, perCharacter)
      local current = index and GetMacroBody(index)
      -- Skip macros the player deleted, or rewrote so they no longer open with a preline.
      if current and CM.IsComposedMacroBody(current) then
        local text = CM.ComposeMacroText(body)
        if #text > MACRO_MAX then
          if not overflowWarned[name] then
            overflowWarned[name] = true
            Say(
              format(
                L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."],
                name
              )
            )
          end
        else
          overflowWarned[name] = nil
          if current ~= text then
            EditMacro(index, nil, nil, text)
          end
        end
      end
    end
  end
  if CM.RebuildUnregisteredMacros then
    CM.RebuildUnregisteredMacros()
  end
end

--- Every macro the player owns (general + character) as { name, icon, body }, sorted by name.
function CM.EnumerateMacros()
  local list, seen = {}, {}
  local globalCount, charCount = GetNumMacros()
  local accountMax = _G.MAX_ACCOUNT_MACROS or DEFAULT_MAX_ACCOUNT_MACROS
  local function Add(index)
    local name, icon, body = GetMacroInfo(index)
    if name and not seen[name] then
      seen[name] = true
      list[#list + 1] = { name = name, icon = icon, body = body or "" }
    end
  end
  for i = 1, globalCount do
    Add(i)
  end
  for i = accountMax + 1, accountMax + charCount do
    Add(i)
  end
  table.sort(list, function(a, b)
    return a.name:lower() < b.name:lower()
  end)
  return list
end

--- True when `body` is `pre`, or opens with it followed by a line break. The line break keeps a
--- shorter preline (Strict Crosshair) from matching the first part of a longer line.
local function OpensWith(body, pre)
  if pre == "" or body:sub(1, #pre) ~= pre then
    return false
  end
  local after = body:sub(#pre + 1, #pre + 1)
  return after == "" or after == "\n" or after == "\r"
end

--- The preline `body` opens with, among Action Combat Mode's targeting prelines (the active one,
--- defaults, saved overrides and, unless `skipHistory`, previously used ones), or nil.
function MatchingPreline(body, skipHistory)
  if type(body) ~= "string" or body == "" then
    return nil
  end
  local candidates = { Preline() }
  for _, pre in pairs(CM.TargetingMacroPrelinesDefaults or {}) do
    candidates[#candidates + 1] = pre
  end
  local global = CM.DB and CM.DB.global
  if global then
    for _, key in ipairs(PRELINE_OVERRIDE_KEYS) do
      if type(global[key]) == "string" then
        candidates[#candidates + 1] = strtrim(global[key])
      end
    end
    for _, pre in ipairs(not skipHistory and global.composedPrelines or {}) do
      candidates[#candidates + 1] = pre
    end
  end
  -- Longest match wins: one preline can be the first lines of another.
  local best
  for _, pre in ipairs(candidates) do
    if OpensWith(body, pre) and (not best or #pre > #best) then
      best = pre
    end
  end
  return best
end

--- Macros that open with an older ACM preline but were never saved by the composer (so they
--- are not in the registry): swap just the leading preline for the active one.
function CM.RebuildUnregisteredMacros()
  local active = Preline()
  if active == "" then
    return
  end
  local globalCount, charCount = GetNumMacros()
  local accountMax = AccountMax()
  local function Swap(index, registry)
    local name, _, body = GetMacroInfo(index)
    -- Not the history: an old custom preline can be an everyday line the player typed here.
    local pre = MatchingPreline(body, true)
    if pre and pre ~= active and registry[name] == nil then
      local text = active .. body:sub(#pre + 1)
      if #text <= MACRO_MAX then
        EditMacro(index, nil, nil, text)
      end
    end
  end
  for i = 1, globalCount do
    Swap(i, Registry(false))
  end
  for i = accountMax + 1, accountMax + charCount do
    Swap(i, Registry(true))
  end
end

function CM.IsComposedMacroBody(body)
  return MatchingPreline(body) ~= nil
end

--- The player's part of a macro (what the composer shows below the locked preline): the saved
--- body for composer-made macros, else the live macro text minus its leading preline.
function CM.GetEditableMacroBody(name)
  local saved = CM.GetComposedMacroBody(name)
  if saved then
    return saved
  end
  local index = MacroIndex(name)
  local body = index and GetMacroBody(index)
  local pre = MatchingPreline(body)
  if not pre then
    return nil
  end
  return strtrim(body:sub(#pre + 1))
end

--- Macros (general + character) that open with an ACM targeting preline, sorted by name.
function CM.EnumerateComposedMacros()
  local list = {}
  for _, macro in ipairs(CM.EnumerateMacros()) do
    if CM.IsComposedMacroBody(macro.body) then
      list[#list + 1] = macro
    end
  end
  return list
end
