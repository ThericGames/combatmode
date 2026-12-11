---------------------------------------------------------------------------------------
--  Locales/deDE.lua — LOCALES — German strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the deDE client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "deDE", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "deDE" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "Willkommen bei Action Combat Mode!"
L["The configuration panel will open after you close this message."] =
  "Das Konfigurationsfenster öffnet sich, nachdem du diese Meldung geschlossen hast."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Du kannst es jederzeit mit |cff69ccf0/acm|r oder |cff69ccf0/actioncombatmode|r erneut öffnen."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Um deine vorherigen Einstellungen wiederherzustellen, nutze die Schaltfläche |cffff5555Deinstallieren|r im Optionsfenster.|r"
L["Mouse Look"] = "Mausblick"
L["Flip Camera"] = "Kamera spiegeln"
L["Swap Shoulder"] = "Schulter wechseln"
L["Reset Mouse Look"] = "Mausblick zurücksetzen"
L["Ally Cycle Next"] = "Verbündeten wechseln: Nächster"
L["Ally Cycle Previous"] = "Verbündeten wechseln: Vorheriger"
L["Toggle Focus Target"] = "Fokusziel umschalten"
L["Cycle Focus Next"] = "Fokus wechseln: Nächster"
L["Cycle Focus Previous"] = "Fokus wechseln: Vorheriger"
L["Radial Menu"] = "Radialmenü"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "Tastenbelegungsänderung"
L["deferred %s until combat ends."] = "%s bis zum Kampfende verschoben."
L["failed to apply %s: %s"] = "%s konnte nicht angewendet werden: %s"
L["applied deferred binding updates."] = "Verschobene Tastenbelegungen wurden angewendet."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50%s erkannt!|r Drehgeschwindigkeit, Schulter und dynamische Neigung werden übergeben."
L["Cannot uninstall while in combat."] = "Im Kampf kann nicht deinstalliert werden."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "Deine vorherigen Kamera-/Zielerfassungs-Einstellungen und die Standard-Mauskamerabelegung wurden wiederhergestellt, das Addon wurde deaktiviert."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Gib |cff69ccf0/acm|r oder |cff69ccf0/actioncombatmode|r für die Einstellungen ein."
L["camera and targeting CVars restored."] = "Kamera- und Zielerfassungs-CVars wiederhergestellt."
L["Cannot open settings while in combat."] =
  "Die Einstellungen können im Kampf nicht geöffnet werden."
L["Cannot open this editor while in combat."] =
  "Dieser Editor kann im Kampf nicht geöffnet werden."
L["Cannot open editor while in combat."] = "Der Editor kann im Kampf nicht geöffnet werden."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "Die CVars der Zielerfassung per Fadenkreuz können im Kampf nicht bearbeitet werden."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "Die CVars der Zielerfassung per Fadenkreuz können im Kampf nicht zurückgesetzt werden."
L["MOVEANDSTEER unbind"] = "MOVEANDSTEER-Belegung entfernen"
L["restore default mouse camera bindings"] = "Standard-Mauskamerabelegung wiederherstellen"
L["Minimum Zoom"] = "Minimaler Zoom"
L["ally cycle bindings"] = "Verbündeten-Wechsel-Belegungen"
L["radial menu"] = "Radialmenü"
L["target lock keybinding"] = "Belegung für Zielsperre"
L["cycle focus next keybinding"] = "Belegung für Fokus wechseln: Nächster"
L["cycle focus previous keybinding"] = "Belegung für Fokus wechseln: Vorheriger"
L["ally cycle next keybinding"] = "Belegung für Verbündeten wechseln: Nächster"
L["ally cycle previous keybinding"] = "Belegung für Verbündeten wechseln: Vorheriger"
L["radial menu keybinding"] = "Belegung für Radialmenü"
L["reticle interact keybinding"] = "Belegung für Fadenkreuz-Interaktion"
L["mouse look keybinding"] = "Belegung für Mausblick"
L["flip camera keybinding"] = "Belegung für Kamera spiegeln"
L["reset mouse look keybinding"] = "Belegung für Mausblick zurücksetzen"
L["swap shoulder keybinding"] = "Belegung für Schulter wechseln"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "MAUSBLICK"
L["CONTROLS"] = "STEUERUNG"
L["ACTION CAMERA"] = "ACTION-KAMERA"
L["VIGNETTE"] = "VIGNETTE"
L["MOUSE LOOK CONDITIONS"] = "BEDINGUNGEN FÜR MAUSBLICK"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Hält Mausblick an oder aus, solange eine eigene Lua-Bedingung zutrifft."
L["Force Lock Condition"] = "Bedingung zum Erzwingen der Sperre"
L["Force Unlock Condition"] = "Bedingung zum Erzwingen der Freigabe"
L["SPELL RULES"] = "ZAUBERREGELN"
L["MACRO COMPOSER"] = "MAKRO-COMPOSER"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Wähle Zauber, die ohne Fadenkreuz-Zielerfassung, direkt am Fadenkreuz oder über das Gruppenrad gewirkt werden."
L["Camera Features"] = "Kamerafunktionen"
L["Crosshair Target"] = "Fadenkreuzziel"
L["Soft Target"] = "Weiches Ziel"
L["Mouse Look is on"] = "Mausblick ist aktiv"
L["In combat"] = "Im Kampf"
L["Talking to an NPC"] = "Im Gespräch mit einem NPC"
L["Any checked"] = "Beliebige markierte"
L["All checked"] = "Alle markierten"
L["Off"] = "Aus"
L["Control relinquished to %s"] = "Kontrolle an %s abgegeben"
L["Disabled while Motion Sickness Protection is on"] =
  "Deaktiviert, solange der Reisekrankheitsschutz aktiv ist"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Sperrt den Cursor an der Position des Fadenkreuzes und steuert durch Mausbewegung, ohne die rechte Maustaste zu halten."
L["Mouse Look Keybind"] = "Taste für Mausblick"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Tippen: Mausblick umschalten. Halten: Cursor frei."
L["Interact Keybind"] = "Taste für Interaktion"
L["Tap to interact."] = "Antippen zum Interagieren."
L["Players"] = "Spieler"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Ziele eine Sekunde lang auf einen Spieler, dann zeigt das Assist-HUD einen Hinweis. Halte dann die Taste gedrückt, um sein Kontextmenü zu öffnen."
L["NPCs and objects"] = "NPCs und Objekte"
L["Interacts as normal with what you chose in Interact With."] =
  "Interagiert wie gewohnt mit dem, was du unter „Interagieren mit“ gewählt hast."
L["Interact With"] = "Interagieren mit"
L["What the Interact Key acts on."] = "Worauf die Interaktionstaste wirkt."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Nur das, was direkt unter deinem Fadenkreuz ist. Genauer, aber du musst darauf zielen."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Dein Ziel, oder ohne Ziel das, was das Spiel vor dir auswählt. Nachsichtiger, kein genaues Zielen nötig."
L["Flip Camera Keybind"] = "Taste für Kamera drehen"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Tippen dreht die Kamera um, Halten zeigt kurz nach hinten."
L["Fixes a stuck cursor on macOS."] = "Behebt einen festhängenden Mauszeiger unter macOS."
L["Motion Sickness Protection"] = "Reisekrankheitsschutz"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "Lässt Blizzards Reisekrankheitseinstellungen unverändert."
L["Turn Speed"] = "Drehgeschwindigkeit"
L["How fast the camera turns in Mouse Look."] = "Wie schnell sich die Kamera im Mausblick dreht."
L["Closest the camera can zoom in. 0 turns it off."] = "Näher zoomt die Kamera nicht. 0 = aus."
L["Pitch Strength"] = "Neigungsstärke"
L["Shoulder Offset"] = "Schulterversatz"
L["Moves the camera left or right of your character."] =
  "Verschiebt die Kamera links oder rechts vom Charakter."
L["Swap Shoulder Keybind"] = "Taste für Schulterwechsel"
L["Mirrors Shoulder Offset to the other side."] = "Spiegelt den Schulterversatz zur anderen Seite."
L["Remember Last State"] = "Letzten Zustand merken"
L["On"] = "An"
L["Initial Mouse Look State"] = "Anfangszustand des Mausblicks"
L["Mouse Look's state after a loading screen."] = "Zustand des Mausblicks nach dem Ladebildschirm."
L["Vignette Shows When"] = "Vignette erscheint bei"
L["Darkens the screen edges in these situations."] =
  "Dunkelt in diesen Situationen die Bildschirmränder ab."
L["Vignette Match"] = "Vignette-Bedingung"
L["One situation is enough."] = "Eine Situation genügt."
L["Every checked situation at once."] = "Jede gewählte Situation gleichzeitig."
L["How the checked situations combine."] = "Wie die angehakten Situationen kombiniert werden."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Jedes feste Ziel"
L["Locked Target Only"] = "Nur gesperrtes Ziel"
L["Soft Target (Blizzard)"] = "Weiches Ziel (Blizzard)"
L["Hidden"] = "Ausgeblendet"
L["Toggle"] = "Umschalten"
L["Switch Target"] = "Ziel wechseln"
L["A UI Reload is required when making this change. Proceed?"] =
  "Für diese Änderung ist ein Neuladen der Benutzeroberfläche erforderlich. Fortfahren?"
L["Create New Macro"] = "Neues Makro erstellen"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Schreibe ein Makro, das mit deiner Fadenkreuz-Zielerfassungs-Vorzeile beginnt."
L["Unavailable in combat."] = "Im Kampf nicht verfügbar."
L["Drag to a button on your action bars to use."] =
  "Zum Verwenden auf eine Schaltfläche deiner Aktionsleisten ziehen."
L["Right-click to edit"] = "Rechtsklick zum Bearbeiten"
L["+%d more in /macro"] = "+%d weitere in /macro"
L["Reticle Targeting Macros"] = "Fadenkreuz-Zielerfassungs-Makros"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Eigene Makros erhalten keine Fadenkreuz-Zielerfassung. Erstelle sie hier und ziehe sie dann auf deine Leisten."
L["Reticle Targeting"] = "Fadenkreuz-Zielerfassung"
L["Reticle Targeting Behavior"] = "Verhalten der Zielerfassung"
L["RETICLE TARGETING"] = "FADENKREUZ-ZIELERFASSUNG"
L["TARGETING EDITORS"] = "ZIELERFASSUNGS-EDITOREN"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Ermöglicht zielgerichtete Einheitenauswahl per Fadenkreuz und präzises Platzieren von Bodenzaubern und Flächenfähigkeiten."
L["Aim at units to target them, instead of Tab."] = "Ziele anvisieren statt per Tab auswählen."
L["Standard"] = "Standard"
L["Strict Crosshair"] = "Striktes Fadenkreuz"
L["Tab-targeting as the game normally does it."] = "Zielauswahl per Tab, wie im Spiel üblich."
L["Switching to or from Off reloads the UI."] =
  "Der Wechsel zu oder von „Aus“ lädt die Benutzeroberfläche neu."
L["Click Casting Only"] = "Nur Klick-Zauber"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Zielerfassung nur für Klick-Zauber-Belegungen anwenden."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Aktiviere dies, wenn ein anderes Addon deine Aktionsleisten verwaltet oder die Fadenkreuz-Zielerfassung Kompatibilitätsprobleme verursacht: Deine Tastenbelegungen bleiben dann unberührt. Mit Bartender4, Dominos oder ElvUI aktiviert es sich von selbst."
L["Start Auto Attack With Abilities"] = "Autoangriff mit Fähigkeiten"
L["Harmful abilities also start auto attack."] =
  "Angriffsfähigkeiten starten auch den Autoangriff."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Wenn Ihr eine schädliche Fähigkeit über eine Taste der Fadenkreuz-Zielerfassung benutzt, startet auch der automatische Angriff, selbst wenn die Fähigkeit noch nicht benutzt werden kann."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Automatische Angriffe können Kontrolleffekte wie Kopfnuss oder Verwandlung brechen und die Verstohlenheit beenden."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Ziele mit dem Fadenkreuz auf Einheiten, um sie anzuvisieren, mit etwas Spielraum: Ist nichts darunter, kann das Spiel einen Gegner vor dir wählen (weiche Zielauswahl)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Du musst genau auf Gegner zielen: Es gibt kein Ausweichen, und deine Angriffe bewirken ohne feindliches Ziel nichts."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "Selbst geschriebene Makros erhalten diese Zielerfassung nicht. Erstelle sie mit dem Makro-Composer, der sie für dich hinzufügt."
L["Your custom targeting preline is in use"] = "Deine eigene Zielerfassungs-Vorzeile wird verwendet"
L["Excluded Spells"] = "Ausgeschlossene Zauber"
L["Spells that ignore Reticle Targeting."] = "Zauber, die die Fadenkreuz-Zielerfassung ignorieren."
L["Cast At Crosshair"] = "Auf Fadenkreuz wirken"
L["Ground spells to cast at the crosshair location."] =
  "Bodenzauber, die an der Fadenkreuzposition gewirkt werden."
L["TARGET LOCK"] = "ZIELSPERRE"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Sperre ein Ziel, um versehentliches Wechseln zu verhindern, und wechsle zwischen Einheiten, um bestimmte Ziele zu priorisieren."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Warnung: Die Zielsperre nutzt dein Fokusziel. Alles andere, was deinen Fokus setzt, stört sie."
L["Target Lock Keybind"] = "Taste für Zielsperre"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Sperrt das Fadenkreuz auf ein Ziel, sodass es nicht wechselt."
L["Cycle Lock - Next"] = "Sperre wechseln – Nächstes"
L["Moves Target Lock to the next nearby target."] = "Sperrt das nächste Ziel in der Nähe."
L["Cycle Lock - Previous"] = "Sperre wechseln – Vorheriges"
L["Moves Target Lock to the previous nearby target."] = "Sperrt das vorherige Ziel in der Nähe."
L["Target Lock Behavior"] = "Verhalten der Zielsperre"
L["What the Target Lock key does when you press it."] =
  "Was die Taste für die Zielsperre beim Drücken bewirkt."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Sperrt dein Ziel oder die Einheit unter dem Fadenkreuz. Erneutes Antippen hebt die Sperre auf."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Sperrt die Einheit unter dem Fadenkreuz und ersetzt eine bestehende Sperre. Antippen ohne Einheit unter dem Fadenkreuz hebt die Sperre auf. Zielst du auf die bereits gesperrte Einheit, bleibt die Sperre bestehen."
L["Auto Target Lock"] = "Automatische Zielsperre"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Zieht die Kamera zum gesperrten Ziel und hält es im Fokus. Funktioniert nur bei feindlichen Zielen."
L["TARGETING INDICATORS"] = "ZIELANZEIGEN"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Visuelle Anzeigen, die Ziele in der Welt hervorheben, damit sie leichter zu erkennen sind."
L["Target Outline"] = "Zielumriss"
L["Show an outline effect on your target."] = "Zeigt einen Umrisseffekt um dein Ziel."
L["Only available on Retail"] = "Nur auf Retail verfügbar"
L["Selection Circle"] = "Auswahlkreis"
L["Which target gets Blizzard's selection circle."] = "Welches Ziel Blizzards Auswahlkreis erhält."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "Der Kreis unter allem, was du anvisiert hast, ob Feind oder Freund."
L["The circle only under your Target Lock."] = "Der Kreis nur unter deiner Zielsperre."
L["Leaves it to the game."] = "Überlässt das dem Spiel."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "Blizzard wählt das weiche Ziel aus einem Bogen vor deinem Charaktermodell. Fadenkreuzposition und Schulterversatz werden dabei nicht berücksichtigt."
L["No selection circle."] = "Kein Auswahlkreis."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Fadenkreuz"
L["CROSSHAIR"] = "FADENKREUZ"
L["SITUATIONAL CROSSHAIR"] = "SITUATIONSBEDINGTES FADENKREUZ"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Ein dynamisches Fadenkreuz, das auf Ziele und Kampfzustände reagiert, die Präzision erhöht und die Fadenkreuz-Zielerfassung leitet."
L["Enable Crosshair"] = "Fadenkreuz aktivieren"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Zeigt im Mausblick ein reaktives Fadenkreuz."
L["Cast Feedback"] = "Zauber-Rückmeldung"
L["Crosshair provides visual feedback while casting."] =
  "Das Fadenkreuz gibt beim Zaubern visuelles Feedback."
L["Inactive"] = "Inaktiv"
L["Scale"] = "Skalierung"
L["Scales the size of the crosshair."] = "Skaliert die Größe des Fadenkreuzes."
L["Vertical Position"] = "Vertikale Position"
L["Move the crosshair up or down from screen center."] =
  "Verschiebt das Fadenkreuz nach oben oder unten."
L["ASSIST HUD"] = "ASSIST-HUD"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "Ein HUD, das die Zauberrotation beim Anvisieren von Gegnern leitet und Interaktionshinweise anzeigt."
L["Next-cast Suggestion"] = "Vorschlag für den nächsten Zauber"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Zeigt den nächsten Zauber der Hervorhebungshilfe am Ziel."
L["Always"] = "Immer"
L["Only In Combat"] = "Nur im Kampf"
L["Hold"] = "Halten"
L["Interactable Name"] = "Name des Objekts"
L["Position"] = "Position"
L["Which side of the crosshair the HUD appears on."] =
  "Auf welcher Seite des Fadenkreuzes das HUD erscheint."
L["Left"] = "Links"
L["Right"] = "Rechts"
L["Scales the size of the HUD."] = "Skaliert die Größe des HUDs."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Geänderte Blizzard-Aktionen"
L["Blizzard Actions"] = "Blizzard-Aktionen"
L["Base"] = "Basis"
L["Shift"] = "Umschalt"
L["Ctrl"] = "Strg"
L["Alt"] = "Alt"
L["Clear Target"] = "Ziel löschen"
L["Target Crosshair"] = "Fadenkreuz anvisieren"
L["Clear Focus"] = "Fokus löschen"
L["Start Attack"] = "Angriff starten"
L["Lock and Attack"] = "Ziel fixieren und angreifen"
L["Pet Attack"] = "Begleiterangriff"
L["Toggle Focus Enemy"] = "Fokus umschalten (Feind)"
L["Run MACRO"] = "MACRO ausführen"
L["— none —"] = "— keine —"
L["Override this click during Mouse Look."] = "Diesen Klick während des Mausblicks überschreiben."
L["Action"] = "Aktion"
L["Macro"] = "Makro"
L["Select a macro"] = "Makro auswählen"
L["No targeting"] = "Keine Zielerfassung"
L["Left Click"] = "Linksklick"
L["Right Click"] = "Rechtsklick"
L["Shift + Left Click"] = "Umschalt + Linksklick"
L["Shift + Right Click"] = "Umschalt + Rechtsklick"
L["Ctrl + Left Click"] = "Strg + Linksklick"
L["Ctrl + Right Click"] = "Strg + Rechtsklick"
L["Alt + Left Click"] = "Alt + Linksklick"
L["Alt + Right Click"] = "Alt + Rechtsklick"
L["Click Casting"] = "Klick-Zauberwirken"
L["CLICK CASTING"] = "KLICK-ZAUBERWIRKEN"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Weise dem Links- und Rechtsklick Aktionen zu, die während des Mausblicks aktiv sind."
L["Account-Wide Binds"] = "Accountweite Belegungen"
L["Share Click Casting binds across all characters."] =
  "Klick-Zauber-Belegungen für alle Charaktere teilen."
L["Click Binds"] = "Klick-Belegungen"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "Basis, Umschalt, Strg und Alt haben jeweils eigene Aktionen für Links- und Rechtsklick."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Radialmenü-Räder"
L["Forever"] = "Forever"
L["Minimal"] = "Minimal"
L["Clear Slice"] = "Segment leeren"
L["Add Action"] = "Aktion hinzufügen"
L["Make First"] = "An den Anfang setzen"
L["Remove Action"] = "Aktion entfernen"
L["A slice holds up to %d actions."] = "Ein Segment fasst bis zu %d Aktionen."
L["Right-click to remove this slice."] = "Rechtsklick entfernt dieses Segment."
L["Right-click to remove this action."] = "Rechtsklick entfernt diese Aktion."
L["Action %d of %d. Scroll to see the others."] =
  "Aktion %d von %d. Mit dem Mausrad siehst du die anderen."
L["UI Actions"] = "UI-Aktionen"
L["Emotes"] = "Emotes"
L["Commands"] = "Befehle"
L["Markers"] = "Markierungen"
L["Slice"] = "Segment"
L["Choose an action"] = "Aktion wählen"
L["Presets"] = "Vorlagen"
L["New Wheel"] = "Neues Rad"
L["Wheel"] = "Rad"
L["You can have up to %d wheels."] = "Du kannst bis zu %d Räder haben."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Das kann nicht auf ein Rad. Verwende einen Zauber, Gegenstand, ein Spielzeug, Reittier oder Makro."
L["Replace %s"] = "%s ersetzen"
L["Click to replace the shown action or manage the slice."] =
  "Klicke, um die angezeigte Aktion zu ersetzen oder das Segment zu verwalten."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Klicke auf das +, um eine weitere Aktion hinzuzufügen, oder ziehe einen Zauber, Gegenstand, ein Spielzeug, Reittier oder Makro hierher."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Fügt diesem Segment eine weitere Aktion hinzu (%d von %d belegt). Ziele bei geöffnetem Rad auf das Segment und wechsle mit dem Mausrad zwischen ihnen."
L["Empty Slice"] = "Leeres Segment"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Ziehe einen Zauber, Gegenstand, ein Spielzeug, Reittier oder Makro hierher oder klicke, um eine Aktion festzulegen. Leere Segmente werden im Rad weggelassen."
L["A wheel needs at least one slice."] = "Ein Rad braucht mindestens ein Segment."
L["Click to rename this wheel"] = "Klicken, um dieses Rad umzubenennen"
L["Previous wheel"] = "Vorheriges Rad"
L["Next wheel"] = "Nächstes Rad"
L["Click to select this wheel, drag to reorder"] =
  "Klicken, um dieses Rad auszuwählen; ziehen zum Umsortieren"
L["Add Slice"] = "Segment hinzufügen"
L["A wheel holds up to %d slices."] = "Ein Rad fasst bis zu %d Segmente."
L["Remove Wheel"] = "Rad entfernen"
L["Deletes this wheel and all of its slices."] = "Löscht dieses Rad und alle seine Segmente."
L["You need at least one wheel."] = "Du brauchst mindestens ein Rad."
L["Remove this wheel and all of its slices?"] = "Dieses Rad und alle seine Segmente entfernen?"
L["Add Wheel"] = "Rad hinzufügen"
L["Pick a preset wheel or a blank one."] = "Wähle ein vorgefertigtes oder ein leeres Rad."
L["Add an action"] = "Aktion hinzufügen"
L["Click a slice's + (up to %d per slice)."] =
  "Klicke auf das + eines Segments (bis zu %d pro Segment)."
L["See actions"] = "Aktionen ansehen"
L["Scroll over the slice."] = "Mausrad über dem Segment."
L["Replace"] = "Ersetzen"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Klicke auf das Segment oder lege einen Zauber, Gegenstand, ein Spielzeug, Reittier oder Makro darauf ab."
L["Reorder"] = "Umsortieren"
L["Drag a slice around the wheel."] = "Ziehe ein Segment um das Rad."
L["Remove"] = "Entfernen"
L["Right-click."] = "Rechtsklick."
L["RADIAL MENU"] = "RADIALMENÜ"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Erstelle Schnellzugriffsräder für Zauber, Gegenstände, Makros, Emotes und Oberflächenkürzel."
L["Radial Menu Keybind"] = "Radialmenü-Tastenbelegung"
L["Hold to open, aim, then release."] = "Halten zum Öffnen, zielen, dann loslassen."
L["Radial Menu Style"] = "Radialmenü-Stil"
L["Choose the appearance of the Radial Menu wheels."] =
  "Wähle das Aussehen der Radialmenü-Räder."
L["Radial Menu Scale"] = "Radialmenü-Skalierung"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Skaliert die Größe des Radialmenüs und des Gruppenrads."
L["Party Wheel Spells"] = "Gruppenrad-Zauber"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Hilfreiche Zauber, die bei gehaltener Taste ein Gruppen-Zielrad öffnen."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Wenn du manuell entsperrst, bleibt der Zeiger frei, bis die Bedingung falsch und dann wieder wahr wird."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Wenn du manuell sperrst, bleibt der Mausblick an, bis die Bedingung falsch und dann wieder wahr wird."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "Gilt, wenn der Zauber den Gegner unter deinem Fadenkreuz trifft. Bei Heilerspezialisierungen standardmäßig an."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "Die dynamische Neigung kippt die Kamera, während du sie bewegst. Niedrigere Werte neigen weniger und halten deinen Charakter höher im Bild."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "Beim Fensterwechsel kann das Spiel den Mauszeiger festhalten. Diese Taste aktiviert den Mausblick kurz und gibt ihn wieder frei."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Scrolle beim Zielen auf ein Segment, um dessen Aktionen durchzuschalten. Scrolle sonst, um das Rad zu wechseln."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "Vor diesen Zaubern wird kein Ziel gewählt. Sie gehen dorthin, wohin das Spiel sie normalerweise schickt, meist auf dein aktuelles Ziel."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Ein Tastendruck setzt den Zauber an deinem Fadenkreuz ab, ohne einen Zielkreis anklicken zu müssen. Füge nur Bodenzauber hinzu."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Lege deine Unterstützungszauber auf diese Seite. Beim Verlassen des Unterstützungsmodus kehrst du zu Seite 1 zurück."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "Beim Verlassen des Unterstützungsmodus gelten wieder deine normalen Namensplaketten-Einstellungen."
L["Flick and release"] = "Wischen und loslassen"
L["Casts on that party member."] = "Wirkt auf dieses Gruppenmitglied."
L["Return to center"] = "Zurück zur Mitte"
L["Casts on yourself."] = "Wirkt auf dich selbst."
L["Tap"] = "Antippen"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Wirkt auf dein freundliches Ziel, oder auf dich, wenn keins gewählt ist."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Bearbeite die Segmente jedes Rads, benenne Räder um und füge Räder hinzu oder entferne sie."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Oben"
L["Bottom"] = "Unten"
L["Ally Cycle"] = "Verbündetenwechsel"
L["ALLY CYCLE"] = "VERBÜNDETENWECHSEL"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Nahtloser Kampf und Support: Hilfreiche Zauber zielen auf Verbündete, schädliche Zauber bleiben auf das feindliche Ziel im Fadenkreuz gerichtet."
L["Ally Cycle - Next"] = "Verbündetenwechsel – Nächster"
L["Target the next group member."] = "Nächstes Gruppenmitglied anvisieren."
L["Ally Cycle - Previous"] = "Verbündetenwechsel – Vorheriger"
L["Target the previous group member."] = "Vorheriges Gruppenmitglied anvisieren."
L["Your Pet"] = "Dein Begleiter"
L["Keep Ally After Harm"] = "Verbündeten nach Schaden behalten"
L["Re-targets your ally after a harmful spell."] =
  "Nach Schadenszaubern wieder den Verbündeten wählen."
L["Disabled while Auto Target Lock is on"] =
  "Deaktiviert, solange Automatische Zielsperre aktiv ist"
L["Show Ally HUD"] = "Verbündeten-HUD anzeigen"
L["Scales the size of the Ally HUD."] = "Skaliert die Größe des Verbündeten-HUD."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Unterstützungsmodus"
L["Support Mode Self-Cast"] = "Unterstützungsmodus: Selbstzauber"
L["support mode keybinding"] = "Belegung für Unterstützungsmodus"
L["support mode self-cast keybinding"] = "Belegung für Unterstützungsmodus-Selbstzauber"
L["SUPPORT MODE"] = "UNTERSTÜTZUNGSMODUS"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Ein unterstützungsorientierter Modus, der im aktiven Zustand deine Hauptaktionsleiste auf die ausgewählte Unterstützungsleistenseite umschaltet. Mit Klick-Zauberwirken können die hilfreichen Zauber auf dieser Seite die freundliche Einheit unter deinem Fadenkreuz anvisieren."
L["Support Mode Keybind"] = "Tastenbelegung für Unterstützungsmodus"
L["Self-Cast Keybind"] = "Tastenbelegung für Selbstzauber"
L["Hold to cast helpful click-casts on yourself."] =
  "Halten, um hilfreiche Klickzauber auf dich selbst zu wirken."
L["Your target and Target Lock don't change."] =
  "Dein Ziel und die Zielsperre bleiben unverändert."
L["Prioritize Crosshair Target"] = "Fadenkreuz-Ziel priorisieren"
L["Favors the ally under your crosshair."] = "Bevorzugt den Verbündeten unter deinem Fadenkreuz."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "Der Verbündete unter deinem Fadenkreuz geht deinem freundlichen Ziel vor, etwa einer Auswahl per Verbündetenwechsel."
L["Your selected target comes first."] = "Dein ausgewähltes Ziel hat Vorrang."
L["Tap to toggle Support Mode on or off."] = "Tippen schaltet den Unterstützungsmodus um."
L["Hold Support Mode Key"] = "Unterstützungsmodus-Taste halten"
L["Support Mode stays on only while you hold its key."] =
  "Der Unterstützungsmodus bleibt nur an, solange du seine Taste hältst."
L["Support Mode turns on when you press the key and off when you release it."] =
  "Der Unterstützungsmodus geht beim Drücken der Taste an und beim Loslassen aus."
L["Each press turns Support Mode on or off."] =
  "Jeder Tastendruck schaltet den Unterstützungsmodus an oder aus."
L["Support Bar Page"] = "Unterstützungsleistenseite"
L["The action bar shown in Support Mode."] = "Aktionsleiste im Unterstützungsmodus."
L["Don't Swap"] = "Nicht wechseln"
L["Page %d"] = "Seite %d"
L["Requires Reticle Targeting"] = "Erfordert Fadenkreuz-Zielerfassung"
L["Support"] = "Support"
L["Nameplates"] = "Namensplaketten"
L["Which nameplates show in Support Mode."] = "Namensplaketten im Unterstützungsmodus."
L["Don't Change"] = "Nicht ändern"
L["Friendly Only"] = "Nur freundliche"
L["Friendly and Enemy"] = "Freundliche und feindliche"
L["Hide All"] = "Alle ausblenden"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Auto-Entsperren"
L["AUTO UNLOCK"] = "AUTO-ENTSPERREN"
L["INTERACTION"] = "INTERAKTION"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Lege fest, wie die Interaktionstaste auf die Einheit unter deinem Fadenkreuz wirkt."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Gibt den Mauszeiger von selbst frei, wenn du ihn brauchst, etwa für offene Fenster, Pings, den Chat oder bestimmte Reittiere."
L["Unlock Mounts"] = "Entsperrende Reittiere"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Solange du eines dieser Reittiere nutzt, bleibt der Cursor freigegeben."
L["Extra Windows"] = "Zusätzliche Fenster"
L["Other windows that free your cursor while open."] =
  "Weitere Fenster, die den Mauszeiger freigeben, solange sie offen sind."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Erweitert"
L["SOUNDS"] = "TÖNE"
L["Control the sound cues used by some of the other features."] =
  "Steuere die Tonsignale, die von einigen anderen Funktionen verwendet werden."
L["Lua code that keeps Mouse Look on while true."] =
  "Lua-Code, der den Mausblick aktiv hält, solange er wahr ist."
L["Lock Once"] = "Einmal sperren"
L["Acts only when the condition first turns true."] =
  "Greift nur, wenn die Bedingung neu wahr wird."
L["Lua code that keeps Mouse Look off while true."] =
  "Lua-Code, der den Mausblick ausgeschaltet lässt, solange er wahr ist."
L["Unlock Once"] = "Einmal entsperren"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Tauscht das Aussehen des Fadenkreuzes aus, solange eine eigene Lua-Bedingung wahr ist."
L["Edit"] = "Bearbeiten"
L["Situational Appearance"] = "Situationsabhängiges Aussehen"
L["Crosshair textures used while that condition is true."] =
  "Fadenkreuz-Texturen, solange diese Bedingung wahr ist."
L["Situational Condition"] = "Situative Bedingung"
L["Lua code that switches to the Situational Appearance while true."] =
  "Lua-Code, der zum situationsabhängigen Aussehen wechselt, solange er wahr ist."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Ändere die Standard-CVars der Fadenkreuz-Zielerfassung und die Zielerfassungs-Makro-Prelines von Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Warnung: Das Ändern dieser Werte kann die Fadenkreuz-Zielerfassung und die Zielsperre beeinträchtigen."
L["Reticle Targeting CVar Editor"] = "Fadenkreuz-Zielerfassung: CVar-Editor"
L["Targeting Macro Prelines Editor"] = "Editor für Zielerfassungs-Makro-Prelines"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Zurück"
L["Next"] = "Weiter"
L["Finish"] = "Fertig"
L["Skip tour"] = "Tour überspringen"
L["Learn more about this feature"] = "Mehr über diese Funktion erfahren"
L["Assist HUD"] = "Assistenz-HUD"
L["Target Lock"] = "Zielsperre"
L["Party Wheel"] = "Gruppenrad"
L["Set a Mouse Look key"] = "Mausblick-Taste festlegen"
L["Set an Interact key"] = "Interaktionstaste festlegen"
L["Set a Target Lock key"] = "Zielsperre-Taste festlegen"
L["Set a Cycle Lock - Next key"] = "Taste „Sperre wechseln – Nächster“ festlegen"
L["Set a Cycle Lock - Previous key"] = "Taste „Sperre wechseln – Vorheriger“ festlegen"
L["Set a Radial Menu key"] = "Radialmenü-Taste festlegen"
L["Set an Ally Cycle - Next key"] = "Taste „Verbündetenwechsel – Nächster“ festlegen"
L["Set an Ally Cycle - Previous key"] = "Taste „Verbündetenwechsel – Vorheriger“ festlegen"
L["Set a Support Mode key"] = "Taste für den Unterstützungsmodus festlegen"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Ein unterstützungsorientierter Modus, der im aktiven Zustand deine Hauptaktionsleiste auf die ausgewählte {Unterstützungsleistenseite} umschaltet. Mit {Klick-Zauberwirken} können die {hilfreichen Zauber} auf dieser Seite die freundliche Einheit unter deinem Fadenkreuz anvisieren.\n\nLege deine Taste fest."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Das Ein- oder Ausschalten der Fadenkreuz-Zielerfassung lädt die Benutzeroberfläche neu."
L["Needs Reticle Targeting."] = "Benötigt die Fadenkreuz-Zielerfassung."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "So verhalten sich die Tasten:\n• {Tippe} die Mausblick-Taste, um ihn ein- oder auszuschalten\n• {Halte} sie gedrückt, um den Cursor freizugeben, solange du hältst\n• {Tippe} die Interaktionstaste, um mit dem Anvisierten zu interagieren\n• {Halte} sie auf einem Spieler gedrückt, um sein Menü zu öffnen"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "Zusammengesetzte Makros aktualisieren sich automatisch, wenn du deine Zieloptionen änderst.\n\nBeachte, dass Makros auf 255 Zeichen begrenzt sind."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Die Zielsperre nutzt das Fokusziel des Spiels, daher stören andere Addons oder Makros, die einen Fokus setzen.\n• Das Fadenkreuz wird zu einem festen Punkt, und eine Markierung folgt der gesperrten Namensplakette; das Zahnrad neben {Zielsperren-Markierung} verschiebt sie\n• Zauber der Fadenkreuz-Zielerfassung gehen weiter an die gesperrte Einheit\n• {Automatische Zielsperre} sperrt den Gegner, den du angreifst, von selbst; {Feinde + Verbündete (Unterstützungsmodus)} sperrt dort auch den Verbündeten, den du heilst"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "Das Rad zeigt 8 Mitglieder pro Seite mit Porträt, Gesundheit und Rolle; mit dem {Mausrad} wechselst du die Seite. Tote, Offline- und außer Reichweite befindliche Mitglieder sind abgedunkelt, Offline-Mitglieder lassen sich nicht wählen.\n\nZauber, die nicht in dieser Liste stehen, werden wie gewohnt gewirkt. {Esc} oder {Rechtsklick} schließt das Rad, ohne zu zaubern."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Entsperren bei} legt fest, was deinen Cursor freigibt: offene Fenster, eine gehaltene Ping-Taste oder das Tippen im Chat.\n\nZwei Listen lassen dich eigene Einträge hinzufügen:\n• {Entsperrende Reittiere}: Reittiere, die als Händler dienen, damit dein Cursor frei ist, solange du sie nutzt\n• {Zusätzliche Fenster}: jedes andere Fenster; tippe den Namen zum Suchen oder finde es mit der Untersuchen-Schaltfläche\n\nFür völlig eigene Regeln nimmt der Tab Erweitert eine Lua-Bedingung entgegen."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Solange der Modus aktiv ist, geht ein hilfreicher Zauber auf einer Klick-Zauber-Taste an das Erste davon, das existiert:\n• Dein {Zielsperre}-Verbündeter\n• Dein freundliches Ziel (etwa eine {Verbündetenwechsel}-Auswahl)\n• Der Verbündete unter deinem Fadenkreuz\n• Der Verbündete vor dir\n\n{Fadenkreuz-Ziel priorisieren} setzt den Verbündeten am Fadenkreuz vor dein freundliches Ziel. Ohne Verbündeten entscheidet die Selbstwirken-Einstellung des Spiels, ob er auf dich wirkt.\n\nSchädliche Zauber zielen weiter auf Feinde, und {Namensplaketten} legt fest, welche Namensplaketten erscheinen. Alles funktioniert im Kampf."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "Die Fadenkreuz-Zielerfassung wählt nur {Feinde}. Hilfreiche Zauber behalten dein freundliches Ziel, nutze also {Verbündetenwechsel}, {Unterstützungsmodus} oder das {Gruppenrad}, um Verbündete zu erreichen.\n\nGut zu wissen:\n• Zauber auf Makro-Tasten brauchen unten ein Makro aus dem {Makro-Composer}\n• Zauber unter {Ausgeschlossene Zauber} überspringen die Zielerfassungslogik\n• {Automatische Zielsperre} (Tab Zielsperre) sperrt den Feind, den du angreifst, damit das Fadenkreuz nicht mehr wechselt"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Normalerweise deaktiviert ein bodenzielender Zauber, der über die Fadenkreuz-Zielerfassung gewirkt wird, vorübergehend den Mausblick, damit du ihn manuell platzieren kannst. Zauber in dieser Liste werden stattdessen automatisch auf den Boden an der Position deines Fadenkreuzes gewirkt.\n\nTypische Beispiele sind {Schneesturm}, {Heldenhafter Sprung} oder {Tod und Verfall}. Wenn ein Bodenzauber den Mausblick weiterhin stoppt, damit du ihn platzieren kannst, füge ihn hier hinzu."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Belegungen funktionieren nur bei aktivem Mausblick. Bei aktiver Fadenkreuz-Zielerfassung zielt ein belegter Zauber zuerst auf den Feind unter dem Fadenkreuz, und hilfreiche Zauber behalten dein freundliches Ziel.\n\n{Accountweite Belegungen} teilt eine Belegung zwischen all deinen Charakteren."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "Jedes Rad fasst bis zu {8 Segmente} mit je bis zu {5 Aktionen}, und du kannst bis zu {5 Räder} behalten. Im Editor unten:\n• Klicke auf sein {+}, um eine weitere Aktion hinzuzufügen\n• {Klicke} auf das Segment, um ein Kürzel oder Emote zu wählen, das die angezeigte Aktion ersetzt\n• {Ziehe} einen Zauber, Gegenstand, ein Reittier oder Makro darauf, um es hinzuzufügen\n• {Scrolle} darüber, um seine anderen Aktionen zu sehen\n• {Rechtsklick} entfernt die angezeigte Aktion oder das Segment\n• Per Ziehen verschiebst du es\n\n{Esc} oder {Rechtsklick} bei geöffnetem Rad bricht ab, ohne etwas zu benutzen."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Fixiere deinen Cursor in der Bildschirmmitte und steuere durch Mausbewegung, ohne die rechte Maustaste zu halten.\n\nLege eine {Taste zum Umschalten} fest und eine {zum Interagieren} mit dem, worauf du zielst."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Ein reaktives, vollständig anpassbares Fadenkreuz, das sich an dein Ziel und den Kampfstatus anpasst."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Ziele auf einen Feind, und das HUD neben deinem Fadenkreuz schlägt deinen {nächsten Zauber} vor und zeigt dessen Taste.\n\nZiele auf etwas, mit dem du interagieren kannst, und es zeigt stattdessen dessen {Namen} und deine {Interaktionstaste}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Erfasse Feinde allein durch Zielen und platziere Bodenzauber und Flächenfähigkeiten genau dort, wohin dein Fadenkreuz zeigt, ganz ohne Tab-Zielwahl."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Bodenzauber, die an der Position des Fadenkreuzes gewirkt werden sollen.\n\nGib einen {Zaubernamen oder eine ID} ein, um ihn hinzuzufügen."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "Aktionsschaltflächen, die Makros sind, können die Fadenkreuz-Zielerfassung nicht von selbst übernehmen.\n\nDrücke {+}, um den {Makro-Composer} zu öffnen. Schreibe dort dein Makro, und die Zielerfassungslogik wird automatisch ergänzt.\n\nZiehe es dann aus dieser Liste auf deine Aktionsleisten; per {Rechtsklick} auf ein Symbol bearbeitest du es."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Fixiere mit einem Tastendruck ein Ziel, damit das Fadenkreuz nicht mehr wechselt. Solange gesperrt, springen die Wechseltasten zu Feinden in der Nähe, im Unterstützungsmodus zu Verbündeten in der Nähe.\n\n{Verhalten der Zielsperre} legt fest, ob erneutes Drücken entsperrt ({Umschalten}) oder die Sperre auf das verschiebt, was unter dem Fadenkreuz liegt ({Ziel wechseln}).\n\nLege deine Tasten fest."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Verwandle deine Mausklicks im Mausblick in Aktionen, etwa um Zauber deiner Aktionsleiste per {Links- und Rechtsklick} zu wirken.\n\nWähle, was jeder Klick bewirkt, mit oder ohne {Zusatztaste}."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Ein Rad mit deinen {Zaubern, Gegenständen, Makros und Kürzeln}, das auch im Kampf funktioniert.\n\nHalte die Taste, bewege die Maus zu einem Segment und lasse los, um es zu nutzen.\n\n{Scrolle}, um die Aktionen des anvisierten Segments durchzugehen oder zwischen Rädern zu wechseln."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Halte die Taste eines hier aufgelisteten {hilfreichen Zaubers}, um ein Rad deiner Gruppenmitglieder zu öffnen. Bewege dich zu einem und lasse los, um ihn zu wirken, oder kehre in die {Mitte} zurück, um auf dich selbst zu wirken.\n\n{Tippe} die Taste kurz an, um auf dein freundliches Ziel zu wirken, oder auf dich selbst, wenn du keines hast.\n\nGib einen {Zaubernamen oder eine ID} ein, um ihn hinzuzufügen."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Wechsle im Mausblick durch Gruppenmitglieder, sodass {hilfreiche Zauber} den Verbündeten treffen, während {schädliche} weiter deinen Feind treffen.\n\nDas {Verbündeten-HUD} zeigt, wer ausgewählt ist.\n\nLege deine Wechseltasten fest."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "Der Mausblick pausiert, wenn du {Taschen, die Karte oder andere Fenster} öffnest, und läuft danach weiter.\n\nFüge {Reittiere oder zusätzliche Fenster} hinzu, die ihn ebenfalls pausieren sollen."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Neuigkeiten"
L["See what's new in this version"] = "Sieh dir an, was in dieser Version neu ist"
L["Link"] = "Link"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Kopiere den Link zu %s (Strg+C) und füge ihn in deinen Browser ein."
L["Character-specific option."] = "Charakterspezifische Option."
L["ON"] = "AN"
L["OFF"] = "AUS"
L["Are you sure?"] = "Bist du sicher?"
L["> Press key (ESC clears) <"] = "> Taste drücken (ESC löscht) <"
L["WoW API Documentation"] = "WoW-API-Dokumentation"
L["Pick a frame on screen"] = "Ein Fenster auf dem Bildschirm auswählen"
L["Pick a frame"] = "Fenster auswählen"
L["Silence Alerts"] = "Hinweise stummschalten"
L["Debug Mode"] = "Debug-Modus"
L["Reset to Defaults"] = "Auf Standard zurücksetzen"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "Alle Einstellungen von Action Combat Mode auf Standard zurücksetzen und neu laden?"
L["Uninstall"] = "Deinstallieren"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "Action Combat Mode deinstallieren?\n\nDadurch werden deine vorherigen Kamera- und Zieleinstellungen wiederhergestellt, das Addon deaktiviert und die Oberfläche neu geladen."
L["View the changelog"] = "Änderungsprotokoll ansehen"
L["Run the setup wizard again?"] = "Den Einrichtungsassistenten erneut starten?"
L["Run the setup wizard"] = "Einrichtungsassistenten starten"
L["GitHub Repository"] = "GitHub-Repository"
L["Discord Server"] = "Discord-Server"
L["%s · Section"] = "%s · Abschnitt"
L["Sidebar"] = "Seitenleiste"
L["Search options..."] = "Optionen durchsuchen ..."
L["No matching options"] = "Keine passenden Optionen"
L["Section"] = "Abschnitt"
L["Tab"] = "Reiter"
L["Color"] = "Farbe"
L["All Ranks"] = "Alle Ränge"
L["Type spell name or ID…"] = "Zaubernamen oder ID eingeben …"
L["Type mount name or spell ID…"] = "Reittiernamen oder Zauber-ID eingeben …"
L["Type a frame name…"] = "Fensternamen eingeben …"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Addon"
L["open"] = "geöffnet"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Klicke auf ein Fenster, um es zur Liste hinzuzufügen. Rechtsklick oder Esc bricht ab."
L["Line %d: %s"] = "Zeile %d: %s"
L["Unknown API: %s - did you mean %s?"] = "Unbekannte API: %s – meintest du %s?"
L["Unknown API: %s"] = "Unbekannte API: %s"
L["%s (+%d more)"] = "%s (+%d weitere)"
L["Version: %s"] = "Version: %s"
L["Use the button below to open Action Combat Mode options."] =
  "Verwende die Schaltfläche unten, um die Optionen von Action Combat Mode zu öffnen."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "Du kannst auch |cff69ccf0/acm|r oder |cff69ccf0/actioncombatmode|r im Chat eingeben."
L["Open Options"] = "Optionen öffnen"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d Zeichen"
L["%s (over the macro limit)"] = "%s (über dem Makro-Limit)"
L["Auto Target Lock: %s"] = "Automatische Zielsperre: %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "Das strikte Fadenkreuz fügt deinen Zeilen %d Zeichen hinzu."
L["Preline: No Auto Lock"] = "Vorzeile: keine automatische Sperre"
L["Preline: Auto Lock"] = "Vorzeile: automatische Sperre"
L["Macro Composer"] = "Makro-Composer"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "Die zu deinen aktuellen Einstellungen der Fadenkreuz-Zielerfassung passende Zielvorzeile wird automatisch vor deinen Zeilen eingefügt, als hervorgehobener Teil des Makros. Um sie zu ändern, nutze den Vorzeilen-Editor unter %s."
L["Macro Name"] = "Makroname"
L["Enter a macro name"] = "Makronamen eingeben"
L["Saved to your general macros."] = "Wird in deinen allgemeinen Makros gespeichert."
L["Saved to your character macros."] = "Wird in deinen Charaktermakros gespeichert."
L["Macro Text"] = "Makrotext"
L["Delete Macro"] = "Makro löschen"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "Dieses Makro löschen? Jede Aktionsleisten-Taste, die es verwendet, wird geleert."
L["Save Macro"] = "Makro speichern"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "Die Vorzeile darf höchstens %d Zeichen lang sein (Platz für /click unter dem Makro-Limit von 255)."
L["Inactive — Auto Target Lock is OFF"] = "Inaktiv — Automatische Zielsperre ist AUS"
L["Inactive — Auto Target Lock is ON"] = "Inaktiv — Automatische Zielsperre ist AN"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Passe die Zielvorzeilen an, die vor jede Fähigkeit eingefügt werden, wenn die Fadenkreuz-Zielerfassung aktiv ist.\n\n• Nur die Vorzeile, die zu deinen aktuellen Einstellungen %s passt, ist aktiv.\n• Maximal %s Zeichen pro Vorzeile — SecureActionButton-Makros sind auf %s begrenzt; der Rest ist für die abschließende Zeile %s reserviert."
L["Use %s to reload and pick up edits."] =
  "Nutze %s, um neu zu laden und Änderungen zu übernehmen."
L["Apply Changes"] = "Änderungen anwenden"
L["Hostile"] = "Feindlich"
L["NPC"] = "NPC"
L["Player"] = "Spieler"
L["Object"] = "Objekt"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Wähle einen Reiter, um Farbe und Transparenz des Fadenkreuzes für verschiedene Einheitentypen anzupassen.\n\n• Die Animationen von %s und %s verwenden die Farbe für Feindlich.\n• Inaktive Fadenkreuz-Zustände verwenden den Basis-Stil."
L["Reset to Default"] = "Auf Standard zurücksetzen"
L["Reset All Colors"] = "Alle Farben zurücksetzen"
L["Show the inactive crosshair"] = "Inaktives Fadenkreuz anzeigen"
L["Show the active crosshair"] = "Aktives Fadenkreuz anzeigen"
L["Show the mounted crosshair"] = "Fadenkreuz beim Reiten anzeigen"
L["Show the disabled crosshair"] = "Deaktiviertes Fadenkreuz anzeigen"
L["Hide the inactive crosshair"] = "Inaktives Fadenkreuz ausblenden"
L["Hide the active crosshair"] = "Aktives Fadenkreuz ausblenden"
L["Hide the mounted crosshair"] = "Fadenkreuz beim Reiten ausblenden"
L["Hide the disabled crosshair"] = "Deaktiviertes Fadenkreuz ausblenden"
L["Nothing is drawn while you are not aiming at anything."] =
  "Solange du auf nichts zielst, wird nichts angezeigt."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "Solange du auf eine Einheit oder ein Objekt zielst, wird nichts angezeigt."
L["Nothing is drawn while you are mounted."] = "Solange du reitest, wird nichts angezeigt."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "Solange die Zielsperre das Fadenkreuz hält, wird nichts angezeigt."
L["Not aiming at anything"] = "Zielt auf nichts"
L["Aiming at a unit or object"] = "Zielt auf eine Einheit oder ein Objekt"
L["While you are mounted"] = "Solange du reitest"
L["While Target Lock holds"] = "Solange die Zielsperre aktiv ist"
L["SUPPORT"] = "SUPPORT"
L["Use a Support Mode crosshair"] = "Ein Fadenkreuz für den Unterstützungsmodus verwenden"
L["Use the normal crosshair in Support Mode"] =
  "Im Unterstützungsmodus das normale Fadenkreuz verwenden"
L["Support Mode keeps your Inactive and Active textures."] =
  "Der Unterstützungsmodus behält deine Texturen für Inaktiv und Aktiv."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Solange der Unterstützungsmodus an ist, anstelle von Inaktiv und Aktiv"
L["Brings back the texture you had before hiding it."] =
  "Stellt die Textur wieder her, die du vor dem Ausblenden hattest."
L["Crosshair Appearance"] = "Fadenkreuz-Darstellung"
L["Reaction Colors"] = "Reaktionsfarben"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Wähle einen Zustand und dann unten eine Textur, oder wende eine Vorlage für ein abgestimmtes Aussehen an."
L["INACTIVE"] = "INAKTIV"
L["ACTIVE"] = "AKTIV"
L["MOUNTED"] = "BERITTEN"
L["DISABLED"] = "DEAKTIVIERT"
L["PRESETS"] = "VORLAGEN"
L["ALL TEXTURES"] = "ALLE TEXTUREN"
L["Action Combat Mode (Reticle CVar Editor)"] = "Action Combat Mode (Fadenkreuz-CVar-Editor)"
L["External change (CVAR_UPDATE)"] = "Externe Änderung (CVAR_UPDATE)"
L["Description"] = "Beschreibung"
L["Value"] = "Wert"
L["Default Value:"] = "Standardwert:"
L["Last Modified By:"] = "Zuletzt geändert von:"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Doppelklicke auf eine Zeile, um sie zu bearbeiten. Überschreibungen gelten für den gesamten Account und ersetzen die Standardwerte von CombatMode."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Charakter"
L["Spellbook"] = "Zauberbuch"
L["Legacy"] = "Vermächtnis"
L["Talents & Spellbook"] = "Talente & Zauberbuch"
L["Talents"] = "Talente"
L["World Map"] = "Weltkarte"
L["All Bags"] = "Alle Taschen"
L["Professions"] = "Berufe"
L["Achievements"] = "Erfolge"
L["Quest Log"] = "Questlog"
L["Guild & Communities"] = "Gilde & Gemeinschaften"
L["Group Finder"] = "Gruppensuche"
L["Collections"] = "Sammlungen"
L["Housing Dashboard"] = "Wohnungsübersicht"
L["Adventure Guide"] = "Abenteuerführer"
L["Calendar"] = "Kalender"
L["Friends & Social"] = "Freunde & Soziales"
L["ACM Options"] = "ACM-Optionen"
L["Wave"] = "Winken"
L["Dance"] = "Tanzen"
L["Cheer"] = "Jubeln"
L["Bow"] = "Verbeugen"
L["Salute"] = "Salutieren"
L["Laugh"] = "Lachen"
L["Flex"] = "Muskeln zeigen"
L["Roar"] = "Brüllen"
L["Thank"] = "Danken"
L["Clap"] = "Klatschen"
L["Point"] = "Zeigen"
L["Cry"] = "Weinen"
L["Sit"] = "Hinsetzen"
L["Kneel"] = "Knien"
L["Reputation"] = "Ruf"
L["Currency"] = "Währung"
L["Mount Journal"] = "Reittierkatalog"
L["Pet Journal"] = "Haustierjournal"
L["Toy Box"] = "Spielzeugkiste"
L["Macros"] = "Makros"
L["Hello"] = "Hallo"
L["Bye"] = "Tschüss"
L["Applaud"] = "Applaudieren"
L["Shrug"] = "Achselzucken"
L["Yes"] = "Ja"
L["No"] = "Nein"
L["Kiss"] = "Küssen"
L["Flirt"] = "Flirten"
L["Rude"] = "Unhöflich"
L["Ready"] = "Bereit"
L["Victory"] = "Sieg"
L["Ready Check"] = "Bereitschaftscheck"
L["Roll (1-100)"] = "Würfeln (1-100)"
L["Reload UI"] = "UI neu laden"
L["Leave Party"] = "Gruppe verlassen"
L["Reset Instances"] = "Instanzen zurücksetzen"
L["Pull Countdown (10s)"] = "Pull-Countdown (10 s)"
L["Role Check"] = "Rollenabfrage"
L["Convert to Raid"] = "In Schlachtzug umwandeln"
L["Summon Random Mount"] = "Zufälliges Reittier rufen"
L["Take Screenshot"] = "Screenshot aufnehmen"
L["Sheathe / Unsheathe Weapons"] = "Waffen ziehen / wegstecken"
L["Loot Spec: Current Spec"] = "Beutespezialisierung: aktuelle"
L["Invite Target"] = "Ziel einladen"
L["Focus Target"] = "Fokusziel setzen"
L["Cancel Form"] = "Gestalt abbrechen"
L["Follow Target"] = "Ziel folgen"
L["Duel Target"] = "Ziel herausfordern"
L["Inspect Target"] = "Ziel untersuchen"
L["Toggle AFK"] = "AFK umschalten"
L["Toggle Do Not Disturb"] = "Nicht stören umschalten"
L["Camp (Log Out)"] = "Lager (Ausloggen)"
L["Dismount"] = "Absitzen"
L["Leave Vehicle"] = "Fahrzeug verlassen"
L["Mark Target: %s"] = "Ziel markieren: %s"
L["Clear Target Mark"] = "Zielmarkierung entfernen"
L["World Marker: %s"] = "Weltmarkierung: %s"
L["Clear World Markers"] = "Weltmarkierungen entfernen"
L["Interface"] = "Menüs"
L["Misc"] = "Sonstiges"
L["Wheel %d"] = "Rad %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "Deine Charaktermakroliste ist voll."
L["Your general macro list is full."] = "Deine allgemeine Makroliste ist voll."
L["Cannot delete a macro while in combat."] = "Makros können im Kampf nicht gelöscht werden."
L["Cannot save a macro while in combat."] = "Makros können im Kampf nicht gespeichert werden."
L["Enter a macro name."] = "Gib einen Makronamen ein."
L["Macro names are limited to %d characters."] = "Makronamen sind auf %d Zeichen begrenzt."
L["Enter the macro text to run after the targeting preline."] =
  "Gib den Makrotext ein, der nach der Zielvorzeile ausgeführt werden soll."
L["Macro is %d characters over the %d limit."] = "Das Makro ist %d Zeichen über dem Limit von %d."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "Das Makro „%s“ passt mit der aktuellen Vorzeile nicht mehr; bearbeite es unter Fadenkreuz-Zielerfassungs-Makros."
L["Click to print URL to chat"] = "Klicken, um die URL im Chat auszugeben"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Töne abspielen für"
L["Yourself"] = "Du selbst"
L["Other Players' Pets"] = "Begleiter anderer Spieler"
L["Cycle Through"] = "Wechseln durch"
L["UI panels open"] = "Oberflächenfenster geöffnet"
L["Ping key held"] = "Ping-Taste gehalten"
L["Typing in chat"] = "Beim Schreiben im Chat"
L["Unlock When"] = "Entsperren bei"
L["Interaction Prompts"] = "Interaktionshinweise"
L["Always shown"] = "Immer angezeigt"
L["Hidden, hold %s to show"] = "Ausgeblendet, %s halten zum Anzeigen"
L["Close windows when toggled on"] = "Fenster beim Einschalten schließen"
L["Sheath weapons"] = "Waffen wegstecken"
L["Pulse cursor when toggled off"] = "Cursor beim Ausschalten pulsieren lassen"
L["When Mouse Look Toggles"] = "Beim Umschalten des Mausblicks"
L["Tooltips In Mouse Look"] = "Tooltips im Mausblick"
L["Tooltip visibility while in Mouse Look."] = "Sichtbarkeit von Tooltips im Mausblick."
L["Enemies"] = "Feinde"
L["Enemies + allies (Support Mode)"] = "Feinde + Verbündete (Unterstützungsmodus)"
L["Nearest players"] = "Nächste Spieler"
L["Nearest, including NPCs and pets"] = "Nächste, inklusive NPCs und Begleiter"
L["Group order"] = "Gruppenreihenfolge"
L["Group order, including pets"] = "Gruppenreihenfolge, inklusive Begleiter"
L["Cycle Lock Order"] = "Reihenfolge Sperre wechseln"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Es erscheint nur bei aktivem Mausblick, und seine Farbe folgt dem Anvisierten. {Zauber-Rückmeldung} lässt es beim Zaubern reagieren.\n\nDas Zahnrad neben {Fadenkreuz aktivieren} ändert Texturen und {Reaktionsfarben}.\n\nBei aktiver Zielsperre wird es zu einem festen Punkt, und der Unterstützungsmodus nutzt eine eigene Textur."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Ziele eine Sekunde lang auf einen Spieler, dann zeigen ihn die {Interaktionshinweise}; Interaktionstaste halten öffnet sein Menü.\n\nSind dort {NSCs} und {Objekte} beide angehakt, werden Blizzards eigene Interaktionssymbole ausgeblendet, damit du sie nicht doppelt siehst."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "Der Wechsel überspringt Offline-Mitglieder und solche in einer anderen Zone.\n• {Wechseln durch} fügt dich selbst und Begleiter zum Wechsel hinzu\n• {Verbündeten nach Schaden behalten} behält den Verbündeten, nachdem du einen schädlichen Zauber gewirkt hast\n• {Verbündeten-HUD} zeigt zusätzlich Gesundheit und Rolle\n\nIm Unterstützungsmodus hat der gewählte Verbündete Vorrang vor dem unter deinem Fadenkreuz, außer {Fadenkreuz-Ziel priorisieren} ist aktiv."

-- Distance sliders.
L["Distance"] = "Abstand"
L["Distance between the HUD and the crosshair."] = "Abstand zwischen HUD und Fadenkreuz."
L["Distance between the Ally HUD and the crosshair."] =
  "Abstand zwischen Verbündeten-HUD und Fadenkreuz."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "Wähle, welche Funktionen Signaltöne abspielen."
L["Turning Mouse Look on and off."] = "Mausblick ein- und ausschalten."
L["Setting, clearing and cycling a Target Lock."] = "Eine Zielsperre setzen, aufheben und wechseln."
L["Aiming and picking on Radial Menu wheels."] = "Zielen und Auswählen auf Radialmenü-Rädern."
L["Ally Cycle moving to another ally."] =
  "Der Verbündetenwechsel springt zu einem anderen Verbündeten."
L["Who else Ally Cycle can stop on besides your group."] =
  "Wen der Wechsel außer der Gruppe noch ansteuert."
L["Includes you in the cycle."] = "Nimmt dich in den Wechsel auf."
L["Includes your own pet, after the group."] = "Nimmt deinen eigenen Begleiter nach der Gruppe auf."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Nimmt die Begleiter aller anderen in deiner Gruppe oder deinem Schlachtzug nach der Gruppe auf."
L["Shows a unit frame for the selected group member."] =
  "Zeigt einen Rahmen für das gewählte Mitglied."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Wo das Verbündeten-HUD relativ zum Fadenkreuz sitzt."
L["Shows a prompt when you aim at something interactable."] =
  "Zeigt einen Hinweis, wenn du Benutzbares anvisierst."
L["NPCs"] = "NSCs"
L["Objects"] = "Objekte"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Zeigt den Hinweis für Händler, Questgeber, Leichen und andere Kreaturen."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Zeigt den Hinweis für Kräuter, Erze, Truhen, Briefkästen und andere Objekte."
L["Release the cursor automatically in these situations."] =
  "Gibt den Cursor in diesen Situationen automatisch frei."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Gibt den Cursor frei, solange ein Spielfenster geöffnet ist, und setzt den Mausblick fort, wenn es sich schließt."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Gibt den Cursor frei, solange eine Ping-Taste gehalten wird, damit du einen Ping frei platzieren kannst."
L["Releases the cursor while you type in chat."] =
  "Gibt den Cursor frei, während du im Chat schreibst."
L["How much the camera tilts. 0 keeps it level."] =
  "Wie stark sich die Kamera neigt. 0 hält sie waagerecht."
L["Extra actions when Mouse Look turns on or off."] =
  "Extras beim Ein- und Ausschalten des Mausblicks."
L["Closes every open window when Mouse Look turns on."] =
  "Schließt alle offenen Fenster, wenn der Mausblick eingeschaltet wird."
L["Sheaths your weapons together with Mouse Look."] =
  "Steckt deine Waffen zusammen mit dem Mausblick weg."
L["Flashes the cursor when Mouse Look turns off."] =
  "Lässt den Cursor aufblitzen, wenn der Mausblick ausgeschaltet wird."
L["Locks targets you attack or heal."] = "Sperrt Ziele, die du angreifst oder heilst."
L["Target Lock only engages when you press its key."] =
  "Die Zielsperre greift nur, wenn du ihre Taste drückst."
L["Switching between Off and the other options reloads the UI."] =
  "Das Wechseln zwischen „Aus“ und den anderen Optionen lädt die Oberfläche neu."
L["Locks the enemy you attack."] = "Sperrt den Feind, den du angreifst."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "Sperrt im Unterstützungsmodus auch den Verbündeten, den du heilst. Schädliche Zauber sperren dort nie automatisch."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Wie die Wechseltasten den nächsten Verbündeten wählen."
L["The closest players."] = "Die nächstgelegenen Spieler."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Solange NPCs und Begleiter ausgelassen werden, sind die Namensplaketten befreundeter Begleiter ausgeblendet."
L["The closest friendly units, including NPCs and pets."] =
  "Die nächstgelegenen befreundeten Einheiten, inklusive NPCs und Begleiter."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "Die Reihenfolge deiner Gruppe oder deines Schlachtzugs. Der erste Tastendruck sperrt das erste Mitglied (Nächstes) oder das letzte (Vorheriges)."
L["Group order, with pets after the group."] = "Gruppenreihenfolge, mit Begleitern nach der Gruppe."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Halten für Spielermenü"
L["Hold the Interact Key on a player for their menu."] =
  "Interaktionstaste auf Spieler halten: Menü."
L["Shows the prompt after aiming at a player for one second."] =
  "Zeigt den Hinweis, nachdem du eine Sekunde lang auf einen Spieler gezielt hast."
L["Apply Shoulder Offset"] = "Schulterversatz anwenden"
L["Whether the offset stays on when Mouse Look is off."] =
  "Ob der Versatz auch bei ausgeschaltetem Mausblick bleibt."
L["Shoulder Offset stays constant at all times."] = "Der Schulterversatz bleibt immer gleich."
L["Only In Mouse Look"] = "Nur im Mausblick"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "Der Schulterversatz geht sanft auf 0 zurück, wenn der Mausblick ausgeschaltet wird."
L["Pull camera to target"] = "Kamera zum Ziel ziehen"
L["Hide Blizzard focus frame"] = "Blizzard-Fokusrahmen ausblenden"
L["While Locked"] = "Während der Sperre"
L["Optional extras that go with Target Lock."] = "Optionale Extras zur Zielsperre."
L["Marks the locked target's nameplate."] = "Markiert die Plakette des gesperrten Ziels."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Benötigt die Fadenkreuz-Zielerfassung. Deaktiviert, solange der Reisekrankheitsschutz aktiv ist"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Blendet das Fokusfenster von Blizzard aus. Dein Fokus und die Zielsperre bleiben erhalten."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Zielsperren-Markierung"
L["Marker Position"] = "Markerposition"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Zieh die Markierung an die Stelle, an der sie auf der Namensplakette deines fixierten Ziels erscheinen soll."
L["Locked Target"] = "Fixiertes Ziel"
L["X: %d   Y: %d"] = "X: %d   Y: %d"
