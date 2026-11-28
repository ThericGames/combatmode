-- Radial Menu window actions: Blizzard's own button / command (a secure macro, so the window isn't
-- opened by addon code), or the action is removed. Which buttons work differs per client.
return function(check, CM, env)
  local actions = CM.RadialActions
  local build = select(4, env.GetBuildInfo())
  local isForever = build >= 16000 and build < 20000
  local isModern = isForever or CM.IsRetailClient

  local function text(id)
    return actions.MacroText(actions.byId[id])
  end

  local combined = false
  local saved = {}
  local function define(name, value)
    saved[#saved + 1] = { name, rawget(env, name) }
    rawset(env, name, value)
  end
  local function button()
    return {
      IsObjectType = function(_, kind)
        return kind == "Button"
      end,
    }
  end
  local function frame()
    return {
      IsObjectType = function()
        return false
      end,
    }
  end

  for _, name in ipairs({
    "QuickJoinToastButton",
    "SocialsMicroButton",
    "SpellbookMicroButton",
    "TalentMicroButton",
    "PlayerSpellsMicroButton",
    "WorldMapMicroButton",
    "MainMenuBarBackpackButton",
    "CharacterBag0Slot",
    "CharacterBag1Slot",
    "CharacterBag2Slot",
    "CharacterBag3Slot",
    "CharacterReagentBag0Slot",
    "CharacterFrameTab1",
    "CharacterFrameTab3",
    "CharacterFrameTab4",
    "CharacterFrameTab5",
    "CollectionsMicroButton",
  }) do
    define(name, button())
  end
  define("CharacterFrameTab2", frame())
  define("C_CVar", {
    GetCVarBool = function()
      return combined
    end,
  })
  if not isModern then
    -- Classic has the Social micro button instead. (nil would let the stub client invent one.)
    rawset(env, "QuickJoinToastButton", frame())
  end

  check(
    "social",
    text("social"),
    isModern and "/click QuickJoinToastButton" or "/click SocialsMicroButton"
  )
  check("macros", text("macros"), "/macro")
  for _, id in ipairs({ "gamemenu", "greatvault" }) do
    check(id .. " is gone", actions.byId[id], nil)
    check(id .. " in a save is removed", actions.IsRemoved(id), true)
    check(id .. " is not offered", actions.IsAvailable(id), false)
  end

  -- Another tab goes first: the selected tab is disabled, so "/click" alone can do nothing.
  local function tabs(first, wanted)
    return "/click CharacterFrameTab" .. first .. "\n/click CharacterFrameTab" .. wanted
  end
  local reputation, currency
  if isModern then
    -- Currency is tab 3. Reputation is tab 2, stubbed as a plain frame (Forever's tabs), which
    -- "/click" can't press.
    currency = tabs(1, 3)
  else
    reputation = tabs(1, 3)
    if build >= 40000 then
      currency = tabs(1, 4)
    elseif build >= 30000 then
      currency = tabs(1, 5)
    end
  end
  check("reputation tab", text("reputation"), reputation)
  check("reputation removed without a tab", actions.IsRemoved("reputation"), reputation == nil)
  check("currency tab", text("currency"), currency)
  check("currency removed without a tab", actions.IsRemoved("currency"), currency == nil)

  local toyboxMacro = nil
  if not isForever then
    toyboxMacro = "/click CollectionsMicroButton\n/click CollectionsJournalTab3"
  end
  check("journals aren't routed on Forever", text("toybox"), toyboxMacro)

  if not isModern then
    check("map uses its micro button", text("map"), "/click WorldMapMicroButton")
    check("character uses the window's tabs", text("character"), tabs(3, 1))
    check("group finder has no clickable button", actions.IsRemoved("groupfinder"), true)
  end

  local retail = CM.IsRetailClient and true or false
  for _, id in ipairs({ "talents", "spellbookonly" }) do
    check(id .. " is not on Retail", actions.IsRemoved(id), retail)
  end
  check("combined action is Retail only", actions.IsRemoved("spellbook"), not retail)
  if retail then
    check("talents & spellbook", text("spellbook"), "/click PlayerSpellsMicroButton")
  else
    check("talents skips the last-tab button", text("talents"), "/click TalentMicroButton")
    check("spellbook", text("spellbookonly"), "/click SpellbookMicroButton")
  end
  for _, id in ipairs({ "achievements", "adventureguide" }) do
    check(id .. " is Retail only", actions.IsRemoved(id), not CM.IsRetailClient)
  end

  check("a routed action is kept", actions.IsRemoved("macros"), false)
  check("a non-window action is kept", actions.IsRemoved("acmoptions"), false)
  check("a micro button action is kept", actions.IsRemoved("guild"), false)

  -- A saved slice keeps only what is still offered; a removed 1st action promotes the next.
  local slot = {
    kind = "action",
    id = "gamemenu",
    more = { { kind = "action", id = "macros" }, { kind = "action", id = "greatvault" } },
  }
  local kept = CM.RadialSlotActions(slot)
  check("saved slice: one action left", #kept, 1)
  check("saved slice: the next one leads", kept[1] and kept[1].id, "macros")
  check("saved data is left alone", slot.id, "gamemenu")

  local separate = text("bags")
  check(
    "separate bags: backpack last",
    separate:match("\n/click MainMenuBarBackpackButton$") ~= nil,
    true
  )
  check("separate bags: every bag", select(2, separate:gsub("%[nomodifier%]", "")), 5)
  check("separate bags fit a macro", #separate <= 255, true)
  combined = true
  check("combined bags: one click", text("bags"), "/click MainMenuBarBackpackButton")

  -- A load-on-demand panel that isn't loaded yet only reads as loadable with demandLoaded.
  define("HousingMicroButton", button())
  define("HousingFramesUtil", {})
  define("C_AddOns", {
    IsAddOnLoadable = function(_, _, demandLoaded)
      return demandLoaded == true
    end,
  })
  check("an unloaded panel is still offered", actions.IsAvailable("housing"), true)

  for i = #saved, 1, -1 do
    rawset(env, saved[i][1], saved[i][2])
  end
end
