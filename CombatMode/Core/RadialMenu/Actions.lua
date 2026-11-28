---------------------------------------------------------------------------------------
--  Core/RadialMenu/Actions.lua — RADIALMENU — UI actions a slice can run (map, bags, panels)
---------------------------------------------------------------------------------------
--  What it does: Registry of curated UI actions (CM.RadialActions). A slice of kind "action" runs a
--  secure macro: Blizzard's own button or slash command for windows, "/click
--  CombatModeRadialAct_<id>" (a plain Button running `run`) for what opens no window.
--  Architecture / how it works:
--    • CM.RadialActions.list (ordered, for the editor picker) and .byId[id] = { id, label, icon,
--      window?, click?, macro?, run?, group? }. `run` resolves its function at click time (names
--      differ by patch); a missing function simply does nothing.
--    • Secure routes: `window` actions are never opened by addon Lua (the window stays tainted and
--      breaks Blizzard's UI). `secure()` returns their macro text; without one the action is removed
--      (CM.RadialActions.IsRemoved: not offered, saved slices skip it). `retailOnly` and
--      `notRetail` actions are removed the same way on the other clients.
--    • Proxy buttons are created once at load (CM.InitializeRadialActions is not needed): a button
--      created out of combat is clickable by secure macros forever.
--  `group = "emote"` (DoEmote tokens), `"command"` and `"marker"` entries are listed under their own
--  sections in the editor. Entries with `macro = "/cmd"` (commands, raid / world markers) skip the proxy
--  Button: the slice runs that text as its own secure macro.
--  Icons: Blizzard radial menu icon art (radial_art_*.tga; UI panels draw it alone via the `art` field,
--  commands show it inside the circle slot),
--  Assist HUD cursor art (atlas/cursor/crosshair_*_64.tga): drawn alone for the UI panels Pet Journal,
--  Housing and Currency, inside the circle slot for the Duel command, the emote name written inside
--  the circle for emotes,
--  the addon logo for Action Combat Mode options, and "portrait" (the player's 2D portrait, drawn by
--  CM.RadialSetIcon) for Character Info.
--  Client availability: `click = {buttons}` (micro buttons; the first one that exists is clicked, as a
--  secure /click so Blizzard's own handler runs) or `requires = "Global"`; Housing, Achievements and the
--  journals also need their Blizzard addon loadable (`loads`) and maybe a global (`needs`), because some
--  clients have the micro button without the panel; CM.RadialActions.IsAvailable
--  hides what the client lacks from the editor and the default wheels, and a saved slice for a missing
--  action is skipped by the wheel. CM.RadialActions.IsLocked (an action's `locked()` or a disabled micro
--  button: level / progression gates) makes the wheel draw the slice greyed and ignore its release.
--  Does not: Own the wheel, draw anything, or touch bindings.
--  Related: Core/RadialMenu/Data.lua (CM.RadialEntrySecure), UI/Options/Tabs/TabRadialMenu.lua
---------------------------------------------------------------------------------------
local _, CM = ...
local L = CM.L
local _G = _G

-- WoW API
local CreateFrame = _G.CreateFrame

-- Lua stdlib
local concat = _G.table.concat
local format = _G.string.format
local type = _G.type
local unpack = _G.unpack

local function Call(name, ...)
  local fn = _G[name]
  if type(fn) == "function" then
    fn(...)
    return true
  end
  return false
end

local function Icon(path)
  return "Interface\\Icons\\" .. path
end

-- Emotes have no art: their slice shows the emote name inside the circle (sentinel icon "text").
local TEXT_ICON = "text"

local DEFINITIONS = {
  {
    id = "character",
    label = L["Character Info"],
    icon = "portrait",
    click = { "CharacterMicroButton" },
  },
  {
    -- Retail has one button for both, which reopens whichever tab was used last.
    id = "spellbook",
    label = L["Talents & Spellbook"],
    click = { "PlayerSpellsMicroButton" },
    retailOnly = true,
  },
  {
    id = "talents",
    label = L["Talents"],
    click = { "TalentMicroButton" },
    notRetail = true,
    -- Blizzard's micro button knows the level talents unlock at (Forever lowers it with Legacy ranks).
    locked = function()
      local button = _G.PlayerSpellsMicroButton
      if button and button.GetTalentUnlockLevel then
        return _G.UnitLevel("player") < button:GetTalentUnlockLevel()
      end
      return false
    end,
  },
  {
    id = "spellbookonly",
    label = L["Spellbook"],
    click = { "SpellbookMicroButton" },
    notRetail = true,
  },
  {
    -- Forever's Legacy system panel (opens only once the Legacy reward track has renown).
    id = "legacy",
    label = L["Legacy"],
    window = true,
    requires = "ToggleLegacySystemUI",
    -- Blizzard's panel silently stays closed until the Legacy reward track has renown.
    locked = function()
      local factions = _G.C_MajorFactions
      local legacy = _G.Constants and _G.Constants.LegacyConsts
      if not (factions and factions.GetCurrentRenownLevel and legacy) then
        return false
      end
      return (factions.GetCurrentRenownLevel(legacy.LEGACY_REWARD_TRACK_FACTION_ID) or 0) <= 0
    end,
  },
  {
    id = "map",
    label = L["World Map"],
    icon = Icon("INV_Misc_Map_01"),
    window = true,
    requires = "ToggleWorldMap",
  },
  {
    id = "bags",
    label = L["All Bags"],
    icon = Icon("INV_Misc_Bag_08"),
    window = true,
    requires = "ToggleAllBags",
  },
  {
    id = "professions",
    label = L["Professions"],
    click = { "ProfessionMicroButton" },
  },
  {
    id = "achievements",
    label = L["Achievements"],
    click = { "AchievementMicroButton" },
    retailOnly = true, -- Forever's are in the Legacy panel
  },
  {
    id = "questlog",
    label = L["Quest Log"],
    click = { "QuestLogMicroButton" },
  },
  {
    id = "guild",
    label = L["Guild & Communities"],
    click = { "GuildMicroButton" },
  },
  {
    id = "groupfinder",
    label = L["Group Finder"],
    click = { "LFDMicroButton", "LFGMicroButton" },
  },
  {
    id = "collections",
    label = L["Collections"],
    click = { "CollectionsMicroButton" },
  },
  {
    id = "housing",
    label = L["Housing Dashboard"],
    click = { "HousingMicroButton" },
  },
  {
    id = "adventureguide",
    label = L["Adventure Guide"],
    click = { "EJMicroButton" },
    retailOnly = true,
  },
  {
    id = "calendar",
    label = L["Calendar"],
    icon = Icon("INV_Misc_Note_06"),
    click = { "GameTimeFrame" },
  },
  {
    id = "social",
    label = L["Friends & Social"],
    icon = Icon("INV_Letter_15"),
    window = true,
    requires = "ToggleFriendsFrame",
  },
  {
    id = "acmoptions",
    label = L["ACM Options"],
    icon = CM.Constants.Logo,
    run = function()
      if CM.OpenOptions then
        CM.OpenOptions()
      end
    end,
  },
  {
    id = "emote_wave",
    label = L["Wave"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "WAVE")
    end,
  },
  {
    id = "emote_dance",
    label = L["Dance"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "DANCE")
    end,
  },
  {
    id = "emote_cheer",
    label = L["Cheer"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "CHEER")
    end,
  },
  {
    id = "emote_bow",
    label = L["Bow"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "BOW")
    end,
  },
  {
    id = "emote_salute",
    label = L["Salute"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "SALUTE")
    end,
  },
  {
    id = "emote_laugh",
    label = L["Laugh"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "LAUGH")
    end,
  },
  {
    id = "emote_flex",
    label = L["Flex"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "FLEX")
    end,
  },
  {
    id = "emote_roar",
    label = L["Roar"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "ROAR")
    end,
  },
  {
    id = "emote_thank",
    label = L["Thank"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "THANK")
    end,
  },
  {
    id = "emote_clap",
    label = L["Clap"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "CLAP")
    end,
  },
  {
    id = "emote_point",
    label = L["Point"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "POINT")
    end,
  },
  {
    id = "emote_cry",
    label = L["Cry"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "CRY")
    end,
  },
  {
    id = "emote_sit",
    label = L["Sit"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "SIT")
    end,
  },
  {
    id = "emote_kneel",
    label = L["Kneel"],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", "KNEEL")
    end,
  },
}

-- More UI panels, opened by Blizzard's own buttons (see the secure routes below).
local function Panel(id, label, icon)
  DEFINITIONS[#DEFINITIONS + 1] = { id = id, label = label, icon = icon, window = true }
end

Panel("reputation", L["Reputation"], Icon("Achievement_Reputation_01"))
Panel("currency", L["Currency"], Icon("INV_Misc_Coin_01"))
Panel("mounts", L["Mount Journal"], Icon("Ability_Mount_RidingHorse"))
Panel("petjournal", L["Pet Journal"], Icon("INV_Pet_BattlePetTraining"))
Panel("toybox", L["Toy Box"], Icon("INV_Misc_Toy_10"))
Panel("macros", L["Macros"], Icon("INV_Scroll_03"))

-- More emotes (DoEmote is not protected).
for _, emote in ipairs({
  { "hello", L["Hello"], "HELLO" },
  { "bye", L["Bye"], "BYE" },
  { "applaud", L["Applaud"], "APPLAUD" },
  { "shrug", L["Shrug"], "SHRUG" },
  { "yes", L["Yes"], "YES" },
  { "no", L["No"], "NO" },
  { "kiss", L["Kiss"], "KISS" },
  { "flirt", L["Flirt"], "FLIRT" },
  { "rude", L["Rude"], "RUDE" },
  { "ready", L["Ready"], "READY" },
  { "victory", L["Victory"], "VICTORY" },
}) do
  DEFINITIONS[#DEFINITIONS + 1] = {
    id = "emote_" .. emote[1],
    label = emote[2],
    group = "emote",
    icon = TEXT_ICON,
    run = function()
      Call("DoEmote", emote[3])
    end,
  }
end

-- Slash commands run as the slice's own secure macro text (`macro`), so they work in combat as far as
-- the command allows. No proxy button is made for these.
local function Command(id, label, group, icon, macro, noCombat, needsGroup)
  DEFINITIONS[#DEFINITIONS + 1] = {
    id = id,
    label = label,
    group = group,
    icon = icon,
    macro = macro,
    noCombat = noCombat,
    needsGroup = needsGroup, -- shown as unusable on the wheel while not in a group
  }
end

Command(
  "readycheck",
  L["Ready Check"],
  "command",
  Icon("Achievement_Dungeon_ClassicDungeonMaster"),
  "/readycheck"
)
Command("roll", L["Roll (1-100)"], "command", Icon("INV_Misc_Dice_02"), "/roll")
Command("reloadui", L["Reload UI"], "command", Icon("INV_Misc_Gear_01"), "/reload")
-- Not protected, so the proxy button can run them (also in combat, where the game allows it).
DEFINITIONS[#DEFINITIONS + 1] = {
  id = "leaveparty",
  label = L["Leave Party"],
  group = "command",
  icon = Icon("Spell_Shadow_Teleport"),
  needsGroup = true,
  run = function()
    local partyInfo = _G.C_PartyInfo
    if partyInfo and partyInfo.LeaveParty then
      partyInfo.LeaveParty()
    else
      Call("LeaveParty")
    end
  end,
}
-- Unprotected API calls through the proxy button. `fns` lists { table-or-nil, name } candidates;
-- the first that exists is called with `...` (new C_ namespace first, old global as fallback).
local function CallApi(candidates, ...)
  for _, candidate in ipairs(candidates) do
    local owner = candidate[1] and _G[candidate[1]] or _G
    local fn = type(owner) == "table" and owner[candidate[2]]
    if type(fn) == "function" then
      fn(...)
      return true
    end
  end
  return false
end

local function ApiCommand(id, label, icon, candidates, args, needsGroup)
  DEFINITIONS[#DEFINITIONS + 1] = {
    id = id,
    label = label,
    group = "command",
    icon = icon,
    needsGroup = needsGroup,
    run = function()
      CallApi(candidates, unpack(args or {}))
    end,
  }
end

ApiCommand(
  "resetinstances",
  L["Reset Instances"],
  Icon("INV_Misc_PocketWatch_01"),
  { { nil, "ResetInstances" } }
)
ApiCommand(
  "countdown",
  L["Pull Countdown (10s)"],
  Icon("INV_Misc_PocketWatch_02"),
  { { "C_PartyInfo", "DoCountdown" } },
  { 10 },
  true
)
ApiCommand(
  "rolepoll",
  L["Role Check"],
  Icon("Ability_Warrior_Challange"),
  { { nil, "InitiateRolePoll" } },
  nil,
  true
)
ApiCommand(
  "converttoraid",
  L["Convert to Raid"],
  Icon("Achievement_Dungeon_GloryoftheRaider"),
  { { "C_PartyInfo", "ConvertToRaid" }, { nil, "ConvertToRaid" } },
  nil,
  true
)
ApiCommand(
  "mount",
  L["Summon Random Mount"],
  Icon("Ability_Mount_RidingHorse"),
  { { "C_MountJournal", "SummonByID" } },
  { 0 }
)
ApiCommand(
  "screenshot",
  L["Take Screenshot"],
  Icon("INV_Misc_Spyglass_02"),
  { { nil, "Screenshot" } }
)
ApiCommand(
  "togglesheath",
  L["Sheathe / Unsheathe Weapons"],
  Icon("INV_Sword_04"),
  { { nil, "ToggleSheath" } }
)
ApiCommand(
  "lootspec",
  L["Loot Spec: Current Spec"],
  Icon("INV_Misc_Bag_10"),
  { { nil, "SetLootSpecialization" } },
  { 0 }
)

-- Invite the player you target (the name goes straight to the API, never compared: it can be secret).
DEFINITIONS[#DEFINITIONS + 1] = {
  id = "invitetarget",
  label = L["Invite Target"],
  group = "command",
  icon = Icon("Spell_Holy_PrayerOfHealing"),
  run = function()
    if _G.UnitIsPlayer("target") then
      CallApi(
        { { "C_PartyInfo", "InviteUnit" }, { nil, "InviteUnit" } },
        _G.GetUnitName("target", true)
      )
    end
  end,
}

-- Secure slash commands, so they also work in combat as far as the command allows.
Command("focus", L["Focus Target"], "command", Icon("Ability_TrueShot"), "/focus")
Command("clearfocus", L["Clear Focus"], "command", Icon("Ability_Rogue_Disguise"), "/clearfocus")
Command("cancelform", L["Cancel Form"], "command", Icon("Ability_Druid_CatForm"), "/cancelform")
Command("follow", L["Follow Target"], "command", Icon("Ability_Tracking"), "/follow")
Command("duel", L["Duel Target"], "command", Icon("Ability_Dualwield"), "/duel")
Command("inspect", L["Inspect Target"], "command", Icon("INV_Misc_Spyglass_03"), "/inspect")
Command("afk", L["Toggle AFK"], "command", Icon("Spell_Nature_Sleep"), "/afk")
Command("dnd", L["Toggle Do Not Disturb"], "command", Icon("Spell_Holy_SealOfProtection"), "/dnd")
Command("camp", L["Camp (Log Out)"], "command", Icon("INV_Misc_Bedroll_01"), "/camp", true)
Command("dismount", L["Dismount"], "command", Icon("Ability_Mount_Dreadsteed"), "/dismount")
Command(
  "leavevehicle",
  L["Leave Vehicle"],
  "command",
  Icon("Ability_Vehicle_LoadSelfCatapult"),
  "/leavevehicle"
)

local MARKERS = {
  _G.RAID_TARGET_1 or "Star",
  _G.RAID_TARGET_2 or "Circle",
  _G.RAID_TARGET_3 or "Diamond",
  _G.RAID_TARGET_4 or "Triangle",
  _G.RAID_TARGET_5 or "Moon",
  _G.RAID_TARGET_6 or "Square",
  _G.RAID_TARGET_7 or "Cross",
  _G.RAID_TARGET_8 or "Skull",
}
local function MarkerIcon(index)
  return "Interface\\TargetingFrame\\UI-RaidTargetingIcon_" .. index
end
for index, name in ipairs(MARKERS) do
  Command(
    "tm" .. index,
    format(L["Mark Target: %s"], name),
    "marker",
    MarkerIcon(index),
    "/tm " .. index
  )
end
Command("tm0", L["Clear Target Mark"], "marker", Icon("Ability_Rogue_Disguise"), "/tm 0")
for index, name in ipairs(MARKERS) do
  Command(
    "wm" .. index,
    format(L["World Marker: %s"], name),
    "marker",
    MarkerIcon(index),
    "/wm " .. index,
    nil,
    true
  )
end
Command(
  "cwm",
  L["Clear World Markers"],
  "marker",
  Icon("Ability_Rogue_Disguise"),
  "/cwm all",
  nil,
  true
)

local build = _G.GetBuildInfo and select(4, _G.GetBuildInfo()) or 0
local IS_FOREVER = type(build) == "number" and build >= 16000 and build < 20000
-- Retail and Forever share the modern interface; everything else is a Classic client.
local IS_MODERN = IS_FOREVER or CM.IsRetailClient

-- Classic's Character and Group Finder micro buttons work from OnMouseDown / Up behind an
-- IsMouseOver() check, so "/click" does nothing on them: they need a route like any other window.
if not IS_MODERN then
  for _, def in ipairs(DEFINITIONS) do
    if def.id == "character" or def.id == "groupfinder" then
      def.click = nil
      def.window = true
    end
  end
end

-- Secure routes. A window opened by addon Lua stays tainted, and Blizzard's UI errors later in the
-- session (blocked PetActionBar, secret cooldown compares on the totem bar). A route is Blizzard's
-- own button or slash command, run by the slice's secure macro. `def.secure()` returns that macro
-- text, or nil where the client has no route: such a `window` action is removed (registry.IsRemoved).
do
  local function IsButton(name)
    local frame = _G[name]
    return frame ~= nil and frame.IsObjectType ~= nil and not not frame:IsObjectType("Button")
  end

  -- "/click" on the first of these buttons the client has.
  local function ClickRoute(...)
    local names = { ... }
    return function()
      for _, name in ipairs(names) do
        if IsButton(name) then
          return "/click " .. name
        end
      end
      return nil
    end
  end

  -- The modern minimap's zone name opens the world map, but has no global name for "/click": a
  -- secure button of ours forwards the click to it. Classic has a micro button for the map.
  local MAP_CLICK = "CombatModeRadialClick_map"
  local zoneText = IS_MODERN and _G.MinimapCluster and _G.MinimapCluster.ZoneTextButton
  if zoneText then
    local forward = CreateFrame("Button", MAP_CLICK, _G.UIParent, "SecureActionButtonTemplate")
    forward:RegisterForClicks("AnyUp")
    forward:SetAttribute("useOnKeyDown", false)
    forward:SetAttribute("type", "click")
    forward:SetAttribute("clickbutton", zoneText)
  end

  -- With separate bags each bag button toggles one bag. The backpack goes last (closing it closes
  -- every bag). A held modifier makes any bag button toggle them all, so only the backpack runs then.
  local SEPARATE_BAGS = {
    "CharacterReagentBag0Slot",
    "CharacterBag3Slot",
    "CharacterBag2Slot",
    "CharacterBag1Slot",
    "CharacterBag0Slot",
  }
  local function BagsRoute()
    if not IsButton("MainMenuBarBackpackButton") then
      return nil
    end
    local lines = {}
    local cvars = _G.C_CVar
    if not (cvars and cvars.GetCVarBool and cvars.GetCVarBool("combinedBags")) then
      for _, name in ipairs(SEPARATE_BAGS) do
        if IsButton(name) then
          lines[#lines + 1] = "/click [nomodifier] " .. name
        end
      end
    end
    lines[#lines + 1] = "/click MainMenuBarBackpackButton"
    return concat(lines, "\n")
  end

  -- Character window tabs are numbered per client (on Classic, tab 2 is the Pet tab). Forever's are
  -- plain frames, which "/click" can't press. Classic Era and TBC have no Currency tab.
  local reputationTab, currencyTab = 3, nil
  if IS_MODERN then
    reputationTab, currencyTab = 2, 3
  elseif build >= 40000 then
    currencyTab = 4
  elseif build >= 30000 then
    currencyTab = 5
  end

  -- Blizzard disables a window's selected tab (the 1st is selected from login), and "/click" does
  -- nothing on a disabled button. Clicking another tab first leaves the wanted one enabled. This
  -- opens (or switches to) the tab; it doesn't close the window.
  local function TabRoute(tab)
    local wanted = "CharacterFrameTab" .. tab
    local other = "CharacterFrameTab" .. (tab == 1 and reputationTab or 1)
    return function()
      if IsButton(wanted) and IsButton(other) then
        return "/click " .. other .. "\n/click " .. wanted
      end
      return nil
    end
  end

  local ROUTES = {
    character = TabRoute(1),
    map = ClickRoute(IS_MODERN and MAP_CLICK or "WorldMapMicroButton"),
    bags = BagsRoute,
    social = ClickRoute("QuickJoinToastButton", "SocialsMicroButton"),
    legacy = ClickRoute("LegacyMicroButton"),
    reputation = TabRoute(reputationTab),
    currency = currencyTab and TabRoute(currencyTab) or nil,
    macros = function()
      return "/macro"
    end,
  }
  -- Not Forever, whose journal tabs are plain frames. The tabs exist once the journal loads, which
  -- the micro button on the first line does.
  if not IS_FOREVER then
    for tab, id in ipairs({ "mounts", "petjournal", "toybox" }) do
      ROUTES[id] = function()
        return IsButton("CollectionsMicroButton")
            and ("/click CollectionsMicroButton\n/click CollectionsJournalTab" .. tab)
          or nil
      end
    end
  end
  for _, def in ipairs(DEFINITIONS) do
    def.secure = ROUTES[def.id]
  end
end

-- Client availability: panels and commands that the running client doesn't have (Classic / Forever
-- lack many Retail windows) are hidden from the editor and skipped by the wheel. `click` lists micro
-- buttons (first one that exists is clicked); `requires` names a global the action needs.
local PANEL_REQUIRES = {
  reputation = "ToggleCharacter",
  currency = "ToggleCharacter",
  mounts = "ToggleCollectionsJournal",
  petjournal = "ToggleCollectionsJournal",
  toybox = "ToggleCollectionsJournal",
  macros = "ShowMacroFrame",
  cwm = "PlaceRaidMarker",
}
for index = 1, 8 do
  PANEL_REQUIRES["wm" .. index] = "PlaceRaidMarker"
end
for _, def in ipairs(DEFINITIONS) do
  def.requires = def.requires or PANEL_REQUIRES[def.id]
end

-- Panels whose micro button exists on a client that can't open them (Forever ships the Retail micro
-- buttons but not the Housing Dashboard; Classic Era has the Collections button without the
-- journals), so a click would error inside Blizzard's handler. `loads` = the load-on-demand Blizzard
-- addon the panel needs (must be loadable), `needs` = a global it uses that must exist. Both are
-- checked on top of `click` / `requires`.
local PANEL_CLIENT_CHECKS = {
  housing = { loads = "Blizzard_HousingDashboard", needs = "HousingFramesUtil" },
  achievements = { loads = "Blizzard_AchievementUI", needs = "ToggleAchievementFrame" },
  mounts = { loads = "Blizzard_Collections" },
  petjournal = { loads = "Blizzard_Collections" },
  toybox = { loads = "Blizzard_Collections" },
}
for _, def in ipairs(DEFINITIONS) do
  local check = PANEL_CLIENT_CHECKS[def.id]
  if check then
    def.loads = check.loads
    def.needs = check.needs
  end
end

--- True when a load-on-demand Blizzard addon is loaded or can be loaded on this client.
local function AddOnUsable(name)
  local addons = _G.C_AddOns
  if not (addons and addons.IsAddOnLoadable) then
    return true -- cannot tell: assume it works
  end
  if addons.IsAddOnLoaded and addons.IsAddOnLoaded(name) then
    return true
  end
  -- demandLoaded = true: without it a load-on-demand addon that isn't loaded yet reads as unloadable.
  local ok, loadable = pcall(addons.IsAddOnLoadable, name, nil, true)
  return not ok or loadable == true
end

local registry = { list = {}, byId = {} }
CM.RadialActions = registry

--- First existing button of a `click` list (nil when the client has none).
local function ClickButton(def)
  for _, name in ipairs(def.click) do
    if _G[name] then
      return name
    end
  end
  return nil
end

--- Macro text of the action's secure route (Blizzard's own button or command), or nil.
local function SecureText(def)
  return def.secure and def.secure() or nil
end

--- True for an action that is never offered, so saved slices skip it: a window this client has no
--- secure way to open, a `retailOnly` / `notRetail` action on the wrong client, or an id the addon
--- no longer has.
function registry.IsRemoved(def)
  if type(def) == "string" then
    def = registry.byId[def]
  end
  if not def then
    return true
  end
  if (def.retailOnly and not CM.IsRetailClient) or (def.notRetail and CM.IsRetailClient) then
    return true
  end
  return def.window == true and SecureText(def) == nil
end

--- True when the running client offers this action.
function registry.IsAvailable(def)
  if type(def) == "string" then
    def = registry.byId[def]
  end
  if registry.IsRemoved(def) then
    return false
  end
  if def.loads and not AddOnUsable(def.loads) then
    return false
  end
  if def.needs and _G[def.needs] == nil then
    return false
  end
  if def.click then
    return ClickButton(def) ~= nil
  end
  return def.requires == nil or _G[def.requires] ~= nil
end

--- True when the client has the action but this character can't use it yet (a level or progression
--- lock): the action's own `locked()` check, or a disabled Blizzard micro button.
function registry.IsLocked(def)
  if type(def) == "string" then
    def = registry.byId[def]
  end
  if not def then
    return false
  end
  if def.locked then
    local ok, locked = pcall(def.locked)
    if ok and locked == true then
      return true
    end
  end
  if def.click then
    local button = _G[ClickButton(def) or ""]
    if button and button.IsEnabled and button:IsEnabled() == false then
      return true
    end
  end
  return false
end

--- Secure macro text a slice runs for this action, or nil when the client lacks it.
function registry.MacroText(def)
  if registry.IsRemoved(def) then
    return nil
  end
  if def.click then
    local name = ClickButton(def)
    return name and ("/click " .. name) or nil
  end
  return SecureText(def) or def.macro or ("/click " .. def.button)
end

-- Blizzard's radial menu icon art (Assets/radial/radial_art_<name>[_disabled].tga): UI panels draw it on
-- its own in place of the circle slot; commands (`group`) show it inside the circle as their icon. The
-- picker lists the same art as the entry icon.
local ART = {
  character = "character",
  spellbook = "talents",
  talents = "talents",
  spellbookonly = "spellbook",
  legacy = "legacy",
  map = "fullmap",
  bags = "bags",
  professions = "professions",
  achievements = "legacy",
  questlog = "quests",
  guild = "guild",
  groupfinder = "groupfinder",
  collections = "collections",
  adventureguide = "adventureguide",
  calendar = "calendar",
  social = "chat",
  reputation = "viewbuffs",
  mounts = "collections",
  toybox = "editradials",
  clearfocus = "targeting_disabled", -- always the grey art
  macros = "macros",
  readycheck = "gamemenu",
  reloadui = "editcrossbars",
  inspect = "inspecthud",
  invitetarget = "group",
  leaveparty = "cancel",
  cancelform = "cancel",
  countdown = "stopwatch",
  resetinstances = "clock",
  focus = "targeting",
}
for _, def in ipairs(DEFINITIONS) do
  local art = ART[def.id]
  if art then
    -- Only UI panels (no group) draw the art alone; commands put it inside the circle slot as their icon.
    if not def.group then
      def.art = art
    end
    def.icon = "Interface\\AddOns\\CombatMode\\Assets\\radial\\radial_art_" .. art .. ".tga"
  end
end
-- Assist HUD cursor art (Assets/atlas/cursor), drawn alone like the other plain icons.
local CURSOR_ICON = {
  duel = "missions",
  petjournal = "petting",
  housing = "broom",
  currency = "lootall",
}
for _, def in ipairs(DEFINITIONS) do
  local cursor = CURSOR_ICON[def.id]
  if cursor then
    def.icon = "Interface\\AddOns\\CombatMode\\Assets\\atlas\\cursor\\crosshair_"
      .. cursor
      .. "_64.tga"
  end
end
-- Icon files drawn alone (no circle slot, no padded art pair).
local PLAIN_ICON = {
  acmoptions = true,
  petjournal = true,
  housing = true,
  currency = true,
}
for _, def in ipairs(DEFINITIONS) do
  if PLAIN_ICON[def.id] then
    def.art = def.icon
  end
end

for _, def in ipairs(DEFINITIONS) do
  if def.icon == TEXT_ICON then
    def.iconText = def.label
  end
  if not (def.macro or def.click or def.window) then
    def.button = "CombatModeRadialAct_" .. def.id
    local proxy = CreateFrame("Button", def.button, _G.UIParent)
    proxy:RegisterForClicks("AnyUp", "AnyDown")
    proxy:SetScript("OnClick", function(_, _, down)
      -- "/click" sends an up and a down: run once per click.
      if down == false or down == nil then
        def.run()
      end
    end)
  end
  registry.list[#registry.list + 1] = def
  registry.byId[def.id] = def
end
