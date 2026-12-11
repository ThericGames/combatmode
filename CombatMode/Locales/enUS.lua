---------------------------------------------------------------------------------------
--  Locales/enUS.lua — LOCALES — canonical English strings
---------------------------------------------------------------------------------------
--  What it does: Lists every player-facing string as an `L[<English text>] = true` line.
--  This file is the source of truth for the key set: scripts/check-repo.ps1 requires every
--  string read through L in the addon to be listed here, and every other locale to define
--  exactly these keys.
--  Architecture / how it works:
--    • `true` means "same as the key" (see Locales/Locale.lua `__newindex`).
--    • Group entries under a comment per file or tab; keep placeholders (%s, %d) and colour
--      codes (|cffxxxxxx...|r) as they appear in the code.
--  Does not: Hold translations; those live in the other Locales/xxXX.lua files.
--  Related: Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = true
L["The configuration panel will open after you close this message."] = true
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] = true
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  true
L["Mouse Look"] = true
L["Flip Camera"] = true
L["Swap Shoulder"] = true
L["Reset Mouse Look"] = true
L["Ally Cycle Next"] = true
L["Ally Cycle Previous"] = true
L["Toggle Focus Target"] = true
L["Cycle Focus Next"] = true
L["Cycle Focus Previous"] = true
L["Radial Menu"] = true

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = true
L["deferred %s until combat ends."] = true
L["failed to apply %s: %s"] = true
L["applied deferred binding updates."] = true
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] = true
L["Cannot uninstall while in combat."] = true
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  true
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] = true
L["camera and targeting CVars restored."] = true
L["Cannot open settings while in combat."] = true
L["Cannot open this editor while in combat."] = true
L["Cannot open editor while in combat."] = true
L["cannot edit Reticle Targeting CVars while in combat."] = true
L["cannot reset Reticle Targeting CVars while in combat."] = true
L["MOVEANDSTEER unbind"] = true
L["restore default mouse camera bindings"] = true
L["Minimum Zoom"] = true
L["ally cycle bindings"] = true
L["radial menu"] = true
L["target lock keybinding"] = true
L["cycle focus next keybinding"] = true
L["cycle focus previous keybinding"] = true
L["ally cycle next keybinding"] = true
L["ally cycle previous keybinding"] = true
L["radial menu keybinding"] = true
L["reticle interact keybinding"] = true
L["mouse look keybinding"] = true
L["flip camera keybinding"] = true
L["reset mouse look keybinding"] = true
L["swap shoulder keybinding"] = true

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = true
L["CONTROLS"] = true
L["ACTION CAMERA"] = true
L["VIGNETTE"] = true
L["MOUSE LOOK CONDITIONS"] = true
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] = true
L["Force Lock Condition"] = true
L["Force Unlock Condition"] = true
L["SPELL RULES"] = true
L["MACRO COMPOSER"] = true
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  true
L["Camera Features"] = true
L["Crosshair Target"] = true
L["Soft Target"] = true
L["Mouse Look is on"] = true
L["In combat"] = true
L["Talking to an NPC"] = true
L["Any checked"] = true
L["All checked"] = true
L["Off"] = true
L["Control relinquished to %s"] = true
L["Disabled while Motion Sickness Protection is on"] = true
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  true
L["Mouse Look Keybind"] = true
L["Tap to toggle Mouse Look, hold to free the cursor."] = true
L["Interact Keybind"] = true
L["Tap to interact."] = true
L["Players"] = true
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  true
L["NPCs and objects"] = true
L["Interacts as normal with what you chose in Interact With."] = true
L["Interact With"] = true
L["What the Interact Key acts on."] = true
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] = true
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  true
L["Flip Camera Keybind"] = true
L["Tap to flip the camera, or hold to peek behind you."] = true
L["Fixes a stuck cursor on macOS."] = true
L["Motion Sickness Protection"] = true
L["Leaves Blizzard's Motion Sickness settings untouched."] = true
L["Turn Speed"] = true
L["How fast the camera turns in Mouse Look."] = true
L["Closest the camera can zoom in. 0 turns it off."] = true
L["Pitch Strength"] = true
L["Shoulder Offset"] = true
L["Moves the camera left or right of your character."] = true
L["Swap Shoulder Keybind"] = true
L["Mirrors Shoulder Offset to the other side."] = true
L["Remember Last State"] = true
L["On"] = true
L["Initial Mouse Look State"] = true
L["Mouse Look's state after a loading screen."] = true
L["Vignette Shows When"] = true
L["Darkens the screen edges in these situations."] = true
L["Vignette Match"] = true
L["One situation is enough."] = true
L["Every checked situation at once."] = true
L["How the checked situations combine."] = true

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = true
L["Locked Target Only"] = true
L["Soft Target (Blizzard)"] = true
L["Hidden"] = true
L["Toggle"] = true
L["Switch Target"] = true
L["A UI Reload is required when making this change. Proceed?"] = true
L["Create New Macro"] = true
L["Write a macro that starts with your Reticle Targeting preline."] = true
L["Unavailable in combat."] = true
L["Drag to a button on your action bars to use."] = true
L["Right-click to edit"] = true
L["+%d more in /macro"] = true
L["Reticle Targeting Macros"] = true
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  true
L["Reticle Targeting"] = true
L["Reticle Targeting Behavior"] = true
L["RETICLE TARGETING"] = true
L["TARGETING EDITORS"] = true
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  true
L["Aim at units to target them, instead of Tab."] = true
L["Standard"] = true
L["Strict Crosshair"] = true
L["Tab-targeting as the game normally does it."] = true
L["Switching to or from Off reloads the UI."] = true
L["Click Casting Only"] = true
L["Apply reticle targeting logic only to Click Casting binds."] = true
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  true
L["Start Auto Attack With Abilities"] = true
L["Harmful abilities also start auto attack."] = true
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  true
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] = true
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  true
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  true
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  true
L["Your custom targeting preline is in use"] = true
L["Excluded Spells"] = true
L["Spells that ignore Reticle Targeting."] = true
L["Cast At Crosshair"] = true
L["Ground spells to cast at the crosshair location."] = true
L["TARGET LOCK"] = true
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  true
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  true
L["Target Lock Keybind"] = true
L["Lock the reticle to a target, preventing it from swapping."] = true
L["Cycle Lock - Next"] = true
L["Moves Target Lock to the next nearby target."] = true
L["Cycle Lock - Previous"] = true
L["Moves Target Lock to the previous nearby target."] = true
L["Target Lock Behavior"] = true
L["What the Target Lock key does when you press it."] = true
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] = true
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  true
L["Auto Target Lock"] = true
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  true
L["TARGETING INDICATORS"] = true
L["Visual indicators that highlight targets in the world for easier identification."] = true
L["Target Outline"] = true
L["Show an outline effect on your target."] = true
L["Only available on Retail"] = true
L["Selection Circle"] = true
L["Which target gets Blizzard's selection circle."] = true
L["The circle under whatever you have targeted, enemy or friendly."] = true
L["The circle only under your Target Lock."] = true
L["Leaves it to the game."] = true
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  true
L["No selection circle."] = true

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = true
L["CROSSHAIR"] = true
L["SITUATIONAL CROSSHAIR"] = true
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  true
L["Enable Crosshair"] = true
L["Shows a reactive crosshair while in Mouse Look."] = true
L["Cast Feedback"] = true
L["Crosshair provides visual feedback while casting."] = true
L["Inactive"] = true
L["Scale"] = true
L["Scales the size of the crosshair."] = true
L["Vertical Position"] = true
L["Move the crosshair up or down from screen center."] = true
L["ASSIST HUD"] = true
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  true
L["Next-cast Suggestion"] = true
L["Shows the Assisted Highlight's next spell on your target."] = true
L["Always"] = true
L["Only In Combat"] = true
L["Hold"] = true
L["Interactable Name"] = true
L["Position"] = true
L["Which side of the crosshair the HUD appears on."] = true
L["Left"] = true
L["Right"] = true
L["Scales the size of the HUD."] = true

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = true
L["Modified Blizzard Actions"] = true
L["Blizzard Actions"] = true
L["Base"] = true
L["Shift"] = true
L["Ctrl"] = true
L["Alt"] = true
L["Clear Target"] = true
L["Target Crosshair"] = true
L["Clear Focus"] = true
L["Start Attack"] = true
L["Lock and Attack"] = true
L["Pet Attack"] = true
L["Toggle Focus Enemy"] = true
L["Run MACRO"] = true
L["— none —"] = true
L["Override this click during Mouse Look."] = true
L["Action"] = true
L["Macro"] = true
L["Select a macro"] = true
L["No targeting"] = true
L["Left Click"] = true
L["Right Click"] = true
L["Shift + Left Click"] = true
L["Shift + Right Click"] = true
L["Ctrl + Left Click"] = true
L["Ctrl + Right Click"] = true
L["Alt + Left Click"] = true
L["Alt + Right Click"] = true
L["Click Casting"] = true
L["CLICK CASTING"] = true
L["Assign override actions to left and right clicks that are active during Mouse Look."] = true
L["Account-Wide Binds"] = true
L["Share Click Casting binds across all characters."] = true
L["Click Binds"] = true
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] = true

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = true
L["Forever"] = true
L["Minimal"] = true
L["Clear Slice"] = true
L["Add Action"] = true
L["Make First"] = true
L["Remove Action"] = true
L["A slice holds up to %d actions."] = true
L["Right-click to remove this slice."] = true
L["Right-click to remove this action."] = true
L["Action %d of %d. Scroll to see the others."] = true
L["UI Actions"] = true
L["Emotes"] = true
L["Commands"] = true
L["Markers"] = true
L["Slice"] = true
L["Choose an action"] = true
L["Presets"] = true
L["New Wheel"] = true
L["Wheel"] = true
L["You can have up to %d wheels."] = true
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] = true
L["Replace %s"] = true
L["Click to replace the shown action or manage the slice."] = true
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] = true
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  true
L["Empty Slice"] = true
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  true
L["A wheel needs at least one slice."] = true
L["Click to rename this wheel"] = true
L["Previous wheel"] = true
L["Next wheel"] = true
L["Click to select this wheel, drag to reorder"] = true
L["Add Slice"] = true
L["A wheel holds up to %d slices."] = true
L["Remove Wheel"] = true
L["Deletes this wheel and all of its slices."] = true
L["You need at least one wheel."] = true
L["Remove this wheel and all of its slices?"] = true
L["Add Wheel"] = true
L["Pick a preset wheel or a blank one."] = true
L["Add an action"] = true
L["Click a slice's + (up to %d per slice)."] = true
L["See actions"] = true
L["Scroll over the slice."] = true
L["Replace"] = true
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] = true
L["Reorder"] = true
L["Drag a slice around the wheel."] = true
L["Remove"] = true
L["Right-click."] = true
L["RADIAL MENU"] = true
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] = true
L["Radial Menu Keybind"] = true
L["Hold to open, aim, then release."] = true
L["Radial Menu Style"] = true
L["Choose the appearance of the Radial Menu wheels."] = true
L["Radial Menu Scale"] = true
L["Scales the size of the Radial Menu and Party Wheel."] = true
L["Party Wheel Spells"] = true
L["Helpful spells that open a party targeting wheel while their key is held."] = true
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  true
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  true
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  true
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  true
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  true
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  true
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  true
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  true
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] = true
L["Your normal nameplate settings come back when you leave Support Mode."] = true
L["Flick and release"] = true
L["Casts on that party member."] = true
L["Return to center"] = true
L["Casts on yourself."] = true
L["Tap"] = true
L["Casts on your friendly target, or yourself if none is selected."] = true
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] = true

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = true
L["Bottom"] = true
L["Ally Cycle"] = true
L["ALLY CYCLE"] = true
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  true
L["Ally Cycle - Next"] = true
L["Target the next group member."] = true
L["Ally Cycle - Previous"] = true
L["Target the previous group member."] = true
L["Your Pet"] = true
L["Keep Ally After Harm"] = true
L["Re-targets your ally after a harmful spell."] = true
L["Disabled while Auto Target Lock is on"] = true
L["Show Ally HUD"] = true
L["Scales the size of the Ally HUD."] = true

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = true
L["Support Mode Self-Cast"] = true
L["support mode keybinding"] = true
L["support mode self-cast keybinding"] = true
L["SUPPORT MODE"] = true
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  true
L["Support Mode Keybind"] = true
L["Self-Cast Keybind"] = true
L["Hold to cast helpful click-casts on yourself."] = true
L["Your target and Target Lock don't change."] = true
L["Prioritize Crosshair Target"] = true
L["Favors the ally under your crosshair."] = true
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  true
L["Your selected target comes first."] = true
L["Tap to toggle Support Mode on or off."] = true
L["Support Bar Page"] = true
L["The action bar shown in Support Mode."] = true
L["Don't Swap"] = true
L["Page %d"] = true
L["Requires Reticle Targeting"] = true
L["Support"] = true
L["Nameplates"] = true
L["Which nameplates show in Support Mode."] = true
L["Don't Change"] = true
L["Friendly Only"] = true
L["Friendly and Enemy"] = true
L["Hide All"] = true

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = true
L["AUTO UNLOCK"] = true
L["INTERACTION"] = true
L["Choose how the Interact key behaves on the unit under your crosshair."] = true
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  true
L["Unlock Mounts"] = true
L["While riding one of these mounts, the cursor stays unlocked."] = true
L["Extra Windows"] = true
L["Other windows that free your cursor while open."] = true

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = true
L["SOUNDS"] = true
L["Control the sound cues used by some of the other features."] = true
L["Lua code that keeps Mouse Look on while true."] = true
L["Lock Once"] = true
L["Acts only when the condition first turns true."] = true
L["Lua code that keeps Mouse Look off while true."] = true
L["Unlock Once"] = true
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] = true
L["Edit"] = true
L["Situational Appearance"] = true
L["Crosshair textures used while that condition is true."] = true
L["Situational Condition"] = true
L["Lua code that switches to the Situational Appearance while true."] = true
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  true
L["Warning: editing these values could break Reticle Targeting and Target Lock."] = true
L["Reticle Targeting CVar Editor"] = true
L["Targeting Macro Prelines Editor"] = true

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = true
L["Next"] = true
L["Finish"] = true
L["Skip tour"] = true
L["Learn more about this feature"] = true
L["Assist HUD"] = true
L["Target Lock"] = true
L["Party Wheel"] = true
L["Set a Mouse Look key"] = true
L["Set an Interact key"] = true
L["Set a Target Lock key"] = true
L["Set a Cycle Lock - Next key"] = true
L["Set a Cycle Lock - Previous key"] = true
L["Set a Radial Menu key"] = true
L["Set an Ally Cycle - Next key"] = true
L["Set an Ally Cycle - Previous key"] = true
L["Set a Support Mode key"] = true
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  true
L["Turning Reticle Targeting on or off reloads the UI."] = true
L["Needs Reticle Targeting."] = true
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  true
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  true
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  true
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  true
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  true
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  true
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  true
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  true
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  true
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  true
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  true
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] = true
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  true
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  true
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  true
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  true
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  true
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  true
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  true
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  true
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  true
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  true

-- Options UI: widgets, panel, search, pickers
L["What's New"] = true
L["See what's new in this version"] = true
L["Link"] = true
L["Copy the %s link (Ctrl+C), then paste it in your browser."] = true
L["Character-specific option."] = true
L["ON"] = true
L["OFF"] = true
L["Are you sure?"] = true
L["> Press key (ESC clears) <"] = true
L["WoW API Documentation"] = true
L["Pick a frame on screen"] = true
L["Pick a frame"] = true
L["Silence Alerts"] = true
L["Debug Mode"] = true
L["Reset to Defaults"] = true
L["Reset all Action Combat Mode settings to defaults and reload?"] = true
L["Uninstall"] = true
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  true
L["View the changelog"] = true
L["Run the setup wizard again?"] = true
L["Run the setup wizard"] = true
L["GitHub Repository"] = true
L["Discord Server"] = true
L["%s · Section"] = true
L["Sidebar"] = true
L["Search options..."] = true
L["No matching options"] = true
L["Section"] = true
L["Tab"] = true
L["Color"] = true
L["All Ranks"] = true
L["Type spell name or ID…"] = true
L["Type mount name or spell ID…"] = true
L["Type a frame name…"] = true
L["Blizzard"] = true
L["Addon"] = true
L["open"] = true
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] = true
L["Line %d: %s"] = true
L["Unknown API: %s - did you mean %s?"] = true
L["Unknown API: %s"] = true
L["%s (+%d more)"] = true
L["Version: %s"] = true
L["Use the button below to open Action Combat Mode options."] = true
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] = true
L["Open Options"] = true

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = true
L["%s (over the macro limit)"] = true
L["Auto Target Lock: %s"] = true
L["Strict Crosshair adds %d characters to your lines."] = true
L["Preline: No Auto Lock"] = true
L["Preline: Auto Lock"] = true
L["Macro Composer"] = true
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  true
L["Macro Name"] = true
L["Enter a macro name"] = true
L["Saved to your general macros."] = true
L["Saved to your character macros."] = true
L["Macro Text"] = true
L["Delete Macro"] = true
L["Delete this macro? Any action bar button using it will be emptied."] = true
L["Save Macro"] = true
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] = true
L["Inactive — Auto Target Lock is OFF"] = true
L["Inactive — Auto Target Lock is ON"] = true
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  true
L["Use %s to reload and pick up edits."] = true
L["Apply Changes"] = true
L["Hostile"] = true
L["NPC"] = true
L["Player"] = true
L["Object"] = true
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  true
L["Reset to Default"] = true
L["Reset All Colors"] = true
L["Show the inactive crosshair"] = true
L["Show the active crosshair"] = true
L["Show the mounted crosshair"] = true
L["Show the disabled crosshair"] = true
L["Hide the inactive crosshair"] = true
L["Hide the active crosshair"] = true
L["Hide the mounted crosshair"] = true
L["Hide the disabled crosshair"] = true
L["Nothing is drawn while you are not aiming at anything."] = true
L["Nothing is drawn while you are aiming at a unit or object."] = true
L["Nothing is drawn while you are mounted."] = true
L["Nothing is drawn while Target Lock holds the reticle."] = true
L["Not aiming at anything"] = true
L["Aiming at a unit or object"] = true
L["While you are mounted"] = true
L["While Target Lock holds"] = true
L["SUPPORT"] = true
L["Use a Support Mode crosshair"] = true
L["Use the normal crosshair in Support Mode"] = true
L["Support Mode keeps your Inactive and Active textures."] = true
L["While Support Mode is on, in place of Inactive and Active"] = true
L["Brings back the texture you had before hiding it."] = true
L["Crosshair Appearance"] = true
L["Reaction Colors"] = true
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] = true
L["INACTIVE"] = true
L["ACTIVE"] = true
L["MOUNTED"] = true
L["DISABLED"] = true
L["PRESETS"] = true
L["ALL TEXTURES"] = true
L["Action Combat Mode (Reticle CVar Editor)"] = true
L["External change (CVAR_UPDATE)"] = true
L["Description"] = true
L["Value"] = true
L["Default Value:"] = true
L["Last Modified By:"] = true
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] = true

-- Radial Menu: actions and preset wheels
L["Character Info"] = true
L["Spellbook"] = true
L["Legacy"] = true
L["Talents & Spellbook"] = true
L["Talents"] = true
L["World Map"] = true
L["All Bags"] = true
L["Professions"] = true
L["Achievements"] = true
L["Quest Log"] = true
L["Guild & Communities"] = true
L["Group Finder"] = true
L["Collections"] = true
L["Housing Dashboard"] = true
L["Adventure Guide"] = true
L["Calendar"] = true
L["Friends & Social"] = true
L["ACM Options"] = true
L["Wave"] = true
L["Dance"] = true
L["Cheer"] = true
L["Bow"] = true
L["Salute"] = true
L["Laugh"] = true
L["Flex"] = true
L["Roar"] = true
L["Thank"] = true
L["Clap"] = true
L["Point"] = true
L["Cry"] = true
L["Sit"] = true
L["Kneel"] = true
L["Reputation"] = true
L["Currency"] = true
L["Mount Journal"] = true
L["Pet Journal"] = true
L["Toy Box"] = true
L["Macros"] = true
L["Hello"] = true
L["Bye"] = true
L["Applaud"] = true
L["Shrug"] = true
L["Yes"] = true
L["No"] = true
L["Kiss"] = true
L["Flirt"] = true
L["Rude"] = true
L["Ready"] = true
L["Victory"] = true
L["Ready Check"] = true
L["Roll (1-100)"] = true
L["Reload UI"] = true
L["Leave Party"] = true
L["Reset Instances"] = true
L["Pull Countdown (10s)"] = true
L["Role Check"] = true
L["Convert to Raid"] = true
L["Summon Random Mount"] = true
L["Take Screenshot"] = true
L["Sheathe / Unsheathe Weapons"] = true
L["Loot Spec: Current Spec"] = true
L["Invite Target"] = true
L["Focus Target"] = true
L["Cancel Form"] = true
L["Follow Target"] = true
L["Duel Target"] = true
L["Inspect Target"] = true
L["Toggle AFK"] = true
L["Toggle Do Not Disturb"] = true
L["Camp (Log Out)"] = true
L["Dismount"] = true
L["Leave Vehicle"] = true
L["Mark Target: %s"] = true
L["Clear Target Mark"] = true
L["World Marker: %s"] = true
L["Clear World Markers"] = true
L["Interface"] = true
L["Misc"] = true
L["Wheel %d"] = true

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = true
L["Your general macro list is full."] = true
L["Cannot delete a macro while in combat."] = true
L["Cannot save a macro while in combat."] = true
L["Enter a macro name."] = true
L["Macro names are limited to %d characters."] = true
L["Enter the macro text to run after the targeting preline."] = true
L["Macro is %d characters over the %d limit."] = true
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  true
L["Click to print URL to chat"] = true

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = true
L["Yourself"] = true
L["Other Players' Pets"] = true
L["Cycle Through"] = true
L["UI panels open"] = true
L["Ping key held"] = true
L["Typing in chat"] = true
L["Unlock When"] = true
L["Interaction Prompts"] = true
L["Always shown"] = true
L["Hidden, hold %s to show"] = true
L["Close windows when toggled on"] = true
L["Sheath weapons"] = true
L["Pulse cursor when toggled off"] = true
L["When Mouse Look Toggles"] = true
L["Tooltips In Mouse Look"] = true
L["Tooltip visibility while in Mouse Look."] = true
L["Enemies"] = true
L["Enemies + allies (Support Mode)"] = true
L["Nearest players"] = true
L["Nearest, including NPCs and pets"] = true
L["Group order"] = true
L["Group order, including pets"] = true
L["Cycle Lock Order"] = true
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  true
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  true
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  true

-- Distance sliders.
L["Distance"] = true
L["Distance between the HUD and the crosshair."] = true
L["Distance between the Ally HUD and the crosshair."] = true

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = true
L["Turning Mouse Look on and off."] = true
L["Setting, clearing and cycling a Target Lock."] = true
L["Aiming and picking on Radial Menu wheels."] = true
L["Ally Cycle moving to another ally."] = true
L["Who else Ally Cycle can stop on besides your group."] = true
L["Includes you in the cycle."] = true
L["Includes your own pet, after the group."] = true
L["Includes the pets of everyone else in your party or raid, after the group."] = true
L["Shows a unit frame for the selected group member."] = true
L["Where the Ally HUD sits relative to the crosshair."] = true
L["Shows a prompt when you aim at something interactable."] = true
L["NPCs"] = true
L["Objects"] = true
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] = true
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] = true
L["Release the cursor automatically in these situations."] = true
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] = true
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] = true
L["Releases the cursor while you type in chat."] = true
L["How much the camera tilts. 0 keeps it level."] = true
L["Extra actions when Mouse Look turns on or off."] = true
L["Closes every open window when Mouse Look turns on."] = true
L["Sheaths your weapons together with Mouse Look."] = true
L["Flashes the cursor when Mouse Look turns off."] = true
L["Locks targets you attack or heal."] = true
L["Target Lock only engages when you press its key."] = true
L["Switching between Off and the other options reloads the UI."] = true
L["Locks the enemy you attack."] = true
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] = true
L["How the Cycle Lock keys pick the next ally in Support Mode."] = true
L["The closest players."] = true
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] = true
L["The closest friendly units, including NPCs and pets."] = true
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  true
L["Group order, with pets after the group."] = true

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = true
L["Hold the Interact Key on a player for their menu."] = true
L["Shows the prompt after aiming at a player for one second."] = true
L["Apply Shoulder Offset"] = true
L["Whether the offset stays on when Mouse Look is off."] = true
L["Shoulder Offset stays constant at all times."] = true
L["Only In Mouse Look"] = true
L["Shoulder Offset eases to 0 when Mouse Look turns off."] = true
L["Pull camera to target"] = true
L["Hide Blizzard focus frame"] = true
L["While Locked"] = true
L["Optional extras that go with Target Lock."] = true
L["Marks the locked target's nameplate."] = true
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] = true
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] = true

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = true
L["Marker Position"] = true
L["Drag the marker to where you want it to show on your locked target's nameplate."] = true
L["Locked Target"] = true
L["X: %d   Y: %d"] = true

-- TabTargetLock.lua: Target Lock Behavior, Toggle (Crosshair Only)
L["Toggle (Crosshair Only)"] = true
L["Locks only the unit under the crosshair. Tap again to unlock. With no lock and nothing under the crosshair, it clears your target."] =
  true
