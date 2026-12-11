---------------------------------------------------------------------------------------
--  Locales/itIT.lua — LOCALES — Italian strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the itIT client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "itIT", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "itIT" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "Benvenuto in Action Combat Mode!"
L["The configuration panel will open after you close this message."] =
  "Il pannello di configurazione si aprirà dopo aver chiuso questo messaggio."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Puoi riaprirlo in qualsiasi momento con |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Per ripristinare le impostazioni precedenti, usa il pulsante |cffff5555Disinstalla|r nel pannello delle opzioni.|r"
L["Mouse Look"] = "Visuale con mouse"
L["Flip Camera"] = "Inverti telecamera"
L["Swap Shoulder"] = "Cambia spalla"
L["Reset Mouse Look"] = "Reimposta visuale con mouse"
L["Ally Cycle Next"] = "Ciclo alleati: successivo"
L["Ally Cycle Previous"] = "Ciclo alleati: precedente"
L["Toggle Focus Target"] = "Attiva/disattiva bersaglio focus"
L["Cycle Focus Next"] = "Ciclo focus: successivo"
L["Cycle Focus Previous"] = "Ciclo focus: precedente"
L["Radial Menu"] = "Menu radiale"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "modifica dell'assegnazione tasti"
L["deferred %s until combat ends."] = "%s rimandato fino alla fine del combattimento."
L["failed to apply %s: %s"] = "impossibile applicare %s: %s"
L["applied deferred binding updates."] =
  "applicati gli aggiornamenti rimandati delle assegnazioni tasti."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50%s rilevato!|r Cessione di velocità di rotazione, spalla e inclinazione dinamica."
L["Cannot uninstall while in combat."] = "Impossibile disinstallare in combattimento."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "ripristinate le tue impostazioni precedenti di telecamera/bersaglio e le assegnazioni predefinite della telecamera con mouse; addon disattivato."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Digita |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r per aprire le impostazioni."
L["camera and targeting CVars restored."] = "CVar di telecamera e bersaglio ripristinate."
L["Cannot open settings while in combat."] = "Impossibile aprire le impostazioni in combattimento."
L["Cannot open this editor while in combat."] = "Impossibile aprire questo editor in combattimento."
L["Cannot open editor while in combat."] = "Impossibile aprire l'editor in combattimento."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "impossibile modificare le CVar del puntamento con mirino in combattimento."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "impossibile reimpostare le CVar del puntamento con mirino in combattimento."
L["MOVEANDSTEER unbind"] = "rimozione dell'assegnazione MOVEANDSTEER"
L["restore default mouse camera bindings"] =
  "ripristino delle assegnazioni predefinite della telecamera con mouse"
L["Minimum Zoom"] = "Zoom minimo"
L["ally cycle bindings"] = "assegnazioni del ciclo alleati"
L["radial menu"] = "menu radiale"
L["target lock keybinding"] = "assegnazione del blocco bersaglio"
L["cycle focus next keybinding"] = "assegnazione del ciclo focus: successivo"
L["cycle focus previous keybinding"] = "assegnazione del ciclo focus: precedente"
L["ally cycle next keybinding"] = "assegnazione del ciclo alleati: successivo"
L["ally cycle previous keybinding"] = "assegnazione del ciclo alleati: precedente"
L["radial menu keybinding"] = "assegnazione del menu radiale"
L["reticle interact keybinding"] = "assegnazione dell'interazione con il mirino"
L["mouse look keybinding"] = "assegnazione della visuale con mouse"
L["flip camera keybinding"] = "assegnazione di inverti telecamera"
L["reset mouse look keybinding"] = "assegnazione di reimposta visuale con mouse"
L["swap shoulder keybinding"] = "assegnazione di cambia spalla"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "VISTA CON MOUSE"
L["CONTROLS"] = "CONTROLLI"
L["ACTION CAMERA"] = "TELECAMERA D'AZIONE"
L["VIGNETTE"] = "VIGNETTATURA"
L["MOUSE LOOK CONDITIONS"] = "CONDIZIONI: VISUALE CON MOUSE"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Tiene Visuale con mouse attivo o disattivo finché una condizione Lua personalizzata è vera."
L["Force Lock Condition"] = "Condizione di blocco forzato"
L["Force Unlock Condition"] = "Condizione di sblocco forzato"
L["SPELL RULES"] = "REGOLE DEGLI INCANTESIMI"
L["MACRO COMPOSER"] = "COMPOSITORE DI MACRO"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Scegli incantesimi da escludere dal puntamento a mirino, lanciare sul mirino o mirare con la ruota del gruppo."
L["Camera Features"] = "Funzioni della telecamera"
L["Crosshair Target"] = "Bersaglio del mirino"
L["Soft Target"] = "Bersaglio flessibile"
L["Mouse Look is on"] = "La vista con mouse è attiva"
L["In combat"] = "In combattimento"
L["Talking to an NPC"] = "Dialogo con un PNG"
L["Any checked"] = "Una qualsiasi selezionata"
L["All checked"] = "Tutte quelle selezionate"
L["Off"] = "Disattivato"
L["Control relinquished to %s"] = "Controllo ceduto a %s"
L["Disabled while Motion Sickness Protection is on"] =
  "Disattivato mentre la protezione dal mal di movimento è attiva"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Blocca il cursore sulla posizione del mirino e consente di orientarsi muovendo il mouse senza tenere premuto il tasto destro."
L["Mouse Look Keybind"] = "Tasto vista con mouse"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Premi per alternare, tieni per il cursore."
L["Interact Keybind"] = "Tasto interazione"
L["Tap to interact."] = "Premi per interagire."
L["Players"] = "Giocatori"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Mira un giocatore per un secondo e l'HUD di assistenza mostra un suggerimento. Tieni premuto il tasto per aprire il suo menu contestuale."
L["NPCs and objects"] = "PNG e oggetti"
L["Interacts as normal with what you chose in Interact With."] =
  "Interagisce normalmente con ciò che hai scelto in Interagisci con."
L["Interact With"] = "Interagisci con"
L["What the Interact Key acts on."] = "Su cosa agisce il tasto Interagisci."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Solo ciò che si trova sotto il mirino. Più preciso, ma devi mirarlo."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Il tuo bersaglio o, se non ne hai, ciò che il gioco sceglie davanti a te. Più permissivo, senza mira precisa."
L["Flip Camera Keybind"] = "Tasto inversione telecamera"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Premi per girare la visuale, tieni per sbirciare."
L["Fixes a stuck cursor on macOS."] = "Sblocca il cursore rimasto bloccato su macOS."
L["Motion Sickness Protection"] = "Protezione dal mal di movimento"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "Non tocca le opzioni Blizzard sul mal di movimento."
L["Turn Speed"] = "Velocità di rotazione"
L["How fast the camera turns in Mouse Look."] = "Velocità di rotazione nella visuale con mouse."
L["Closest the camera can zoom in. 0 turns it off."] =
  "Zoom più vicino consentito. 0 lo disattiva."
L["Pitch Strength"] = "Intensità di inclinazione"
L["Shoulder Offset"] = "Offset spalla"
L["Moves the camera left or right of your character."] =
  "Sposta la telecamera a sinistra o a destra."
L["Swap Shoulder Keybind"] = "Tasto scambio spalla"
L["Mirrors Shoulder Offset to the other side."] = "Sposta l'offset spalla sull'altro lato."
L["Remember Last State"] = "Ricorda ultimo stato"
L["On"] = "Attivo"
L["Initial Mouse Look State"] = "Stato iniziale di Mouse Look"
L["Mouse Look's state after a loading screen."] = "Stato di Mouse Look dopo il caricamento."
L["Vignette Shows When"] = "La vignettatura appare quando"
L["Darkens the screen edges in these situations."] =
  "Scurisce i bordi dello schermo in queste situazioni."
L["Vignette Match"] = "Corrispondenza vignettatura"
L["One situation is enough."] = "Basta una situazione."
L["Every checked situation at once."] = "Ogni situazione selezionata insieme."
L["How the checked situations combine."] = "Come si combinano le situazioni selezionate."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Qualsiasi bersaglio fisso"
L["Locked Target Only"] = "Solo bersaglio bloccato"
L["Soft Target (Blizzard)"] = "Bersaglio morbido (Blizzard)"
L["Hidden"] = "Nascosto"
L["Toggle"] = "Attiva/disattiva"
L["Switch Target"] = "Cambia bersaglio"
L["A UI Reload is required when making this change. Proceed?"] =
  "Questa modifica richiede il ricaricamento dell'interfaccia. Procedere?"
L["Create New Macro"] = "Crea nuova macro"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Scrivi una macro che inizia con la tua preriga di Puntamento a mirino."
L["Unavailable in combat."] = "Non disponibile in combattimento."
L["Drag to a button on your action bars to use."] =
  "Trascinala su un pulsante delle barre azioni per usarla."
L["Right-click to edit"] = "Clic destro per modificare"
L["+%d more in /macro"] = "+%d altre in /macro"
L["Reticle Targeting Macros"] = "Macro di puntamento a mirino"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Le tue macro non hanno il Puntamento a mirino. Creale qui, poi trascinale sulle tue barre."
L["Reticle Targeting"] = "Puntamento a mirino"
L["Reticle Targeting Behavior"] = "Comportamento del mirino"
L["RETICLE TARGETING"] = "PUNTAMENTO A MIRINO"
L["TARGETING EDITORS"] = "EDITOR DI PUNTAMENTO"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Abilita la selezione delle unità mirando e il posizionamento preciso di incantesimi a terra e abilità ad area."
L["Aim at units to target them, instead of Tab."] = "Mira le unità per sceglierle, senza Tab."
L["Standard"] = "Standard"
L["Strict Crosshair"] = "Mirino rigoroso"
L["Tab-targeting as the game normally does it."] = "Selezione con il tasto Tab, come nel gioco."
L["Switching to or from Off reloads the UI."] =
  "Passare a Disattivato, o uscirne, ricarica l’interfaccia."
L["Click Casting Only"] = "Solo lancio con clic"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Usa il puntamento solo per i lanci con clic."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Attiva questa opzione se un altro addon gestisce le barre delle azioni o se il puntamento a mirino causa problemi di compatibilità: i tuoi tasti restano così invariati. Con Bartender4, Dominos o ElvUI si attiva da sola."
L["Start Auto Attack With Abilities"] = "Attacco automatico con abilità"
L["Harmful abilities also start auto attack."] = "Le abilità offensive avviano l'autoattacco."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Usare un'abilità offensiva da un tasto di selezione con mirino avvia anche l'attacco automatico, anche se l'abilità non è ancora utilizzabile."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Gli attacchi automatici possono interrompere effetti di controllo come Tramortimento o Metamorfosi, e la furtività."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Punta il mirino sulle unità per selezionarle, con un certo margine: se sotto non c’è nulla, il gioco può scegliere un nemico davanti a te (selezione morbida)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Devi mirare con precisione ai nemici: non c’è ripiego e i tuoi attacchi non fanno nulla senza un bersaglio ostile."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "Le macro che scrivi tu non ricevono questo puntamento. Creale con il Compositore di macro, che lo aggiunge per te."
L["Your custom targeting preline is in use"] =
  "È in uso la tua preriga di puntamento personalizzata"
L["Excluded Spells"] = "Incantesimi esclusi"
L["Spells that ignore Reticle Targeting."] = "Incantesimi che ignorano il Puntamento a mirino."
L["Cast At Crosshair"] = "Lancia sul mirino"
L["Ground spells to cast at the crosshair location."] =
  "Incantesimi a terra da lanciare nella posizione del mirino."
L["TARGET LOCK"] = "BLOCCO BERSAGLIO"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Blocca un bersaglio per evitare cambi accidentali e passa da un'unità all'altra per dare priorità a unità specifiche."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Attenzione: il Blocco bersaglio usa il tuo bersaglio focus. Qualsiasi altra cosa che imposta il focus interferirà."
L["Target Lock Keybind"] = "Tasto blocco bersaglio"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Blocca il mirino su un bersaglio impedendo che cambi."
L["Cycle Lock - Next"] = "Cicla blocco - Successivo"
L["Moves Target Lock to the next nearby target."] = "Blocca il bersaglio vicino successivo."
L["Cycle Lock - Previous"] = "Cicla blocco - Precedente"
L["Moves Target Lock to the previous nearby target."] = "Blocca il bersaglio vicino precedente."
L["Target Lock Behavior"] = "Comportamento blocco bersaglio"
L["What the Target Lock key does when you press it."] =
  "Cosa fa il tasto di blocco bersaglio quando lo premi."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Blocca il tuo bersaglio o l'unità sotto il mirino. Premi di nuovo per sbloccare."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Blocca l'unità sotto il mirino sostituendo qualsiasi blocco attuale. Premi senza nulla sotto il mirino per sbloccare. Mirare l'unità già bloccata mantiene il blocco."
L["Auto Target Lock"] = "Blocco bersaglio automatico"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Attira la telecamera verso il bersaglio bloccato, mantenendolo a fuoco. Funziona solo con bersagli ostili."
L["TARGETING INDICATORS"] = "INDICATORI DEL BERSAGLIO"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Indicatori visivi che evidenziano i bersagli nel mondo per riconoscerli più facilmente."
L["Target Outline"] = "Contorno del bersaglio"
L["Show an outline effect on your target."] = "Mostra un effetto contorno sul tuo bersaglio."
L["Only available on Retail"] = "Disponibile solo su Retail"
L["Selection Circle"] = "Cerchio di selezione"
L["Which target gets Blizzard's selection circle."] = "Quale bersaglio ha il cerchio di Blizzard."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "Il cerchio sotto qualsiasi bersaglio selezionato, nemico o amichevole."
L["The circle only under your Target Lock."] = "Il cerchio solo sotto il tuo bersaglio bloccato."
L["Leaves it to the game."] = "Lascia fare al gioco."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "Blizzard sceglie il bersaglio morbido da un arco davanti al modello del personaggio. Non tiene conto della posizione del mirino né dell'offset spalla."
L["No selection circle."] = "Nessun cerchio di selezione."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Mirino"
L["CROSSHAIR"] = "MIRINO"
L["SITUATIONAL CROSSHAIR"] = "MIRINO SITUAZIONALE"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Un mirino dinamico che reagisce a bersagli e stati di combattimento, migliora la precisione e guida il puntamento a mirino."
L["Enable Crosshair"] = "Attiva mirino"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Mostra un mirino reattivo nella visuale con mouse."
L["Cast Feedback"] = "Feedback di lancio"
L["Crosshair provides visual feedback while casting."] =
  "Il mirino fornisce un feedback visivo durante il lancio."
L["Inactive"] = "Inattivo"
L["Scale"] = "Scala"
L["Scales the size of the crosshair."] = "Ridimensiona il mirino."
L["Vertical Position"] = "Posizione verticale"
L["Move the crosshair up or down from screen center."] =
  "Alza o abbassa il mirino rispetto al centro."
L["ASSIST HUD"] = "HUD DI ASSISTENZA"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "Un HUD che guida la rotazione degli incantesimi quando punti i nemici e mostra suggerimenti di interazione."
L["Next-cast Suggestion"] = "Suggerimento del prossimo incantesimo"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Mostra il prossimo incantesimo dell'evidenziazione assistita."
L["Always"] = "Sempre"
L["Only In Combat"] = "Solo in combattimento"
L["Hold"] = "Tieni"
L["Interactable Name"] = "Nome del bersaglio"
L["Position"] = "Posizione"
L["Which side of the crosshair the HUD appears on."] = "Su quale lato del mirino compare l'HUD."
L["Left"] = "Sinistra"
L["Right"] = "Destra"
L["Scales the size of the HUD."] = "Ridimensiona l'HUD."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Azioni Blizzard modificate"
L["Blizzard Actions"] = "Azioni Blizzard"
L["Base"] = "Base"
L["Shift"] = "Maiusc"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "Cancella bersaglio"
L["Target Crosshair"] = "Bersaglia il mirino"
L["Clear Focus"] = "Cancella focus"
L["Start Attack"] = "Inizia attacco"
L["Lock and Attack"] = "Blocca il bersaglio e attacca"
L["Pet Attack"] = "Attacco del famiglio"
L["Toggle Focus Enemy"] = "Attiva/disattiva focus (nemico)"
L["Run MACRO"] = "Esegui MACRO"
L["— none —"] = "— nessuna —"
L["Override this click during Mouse Look."] = "Sostituisce questo clic durante la vista con mouse."
L["Action"] = "Azione"
L["Macro"] = "Macro"
L["Select a macro"] = "Seleziona una macro"
L["No targeting"] = "Nessun puntamento"
L["Left Click"] = "Clic sinistro"
L["Right Click"] = "Clic destro"
L["Shift + Left Click"] = "Maiusc + Clic sinistro"
L["Shift + Right Click"] = "Maiusc + Clic destro"
L["Ctrl + Left Click"] = "Ctrl + Clic sinistro"
L["Ctrl + Right Click"] = "Ctrl + Clic destro"
L["Alt + Left Click"] = "Alt + Clic sinistro"
L["Alt + Right Click"] = "Alt + Clic destro"
L["Click Casting"] = "Lancio con clic"
L["CLICK CASTING"] = "LANCIO CON CLIC"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Assegna azioni sostitutive ai clic sinistro e destro, attive durante la vista con mouse."
L["Account-Wide Binds"] = "Assegnazioni per tutto l'account"
L["Share Click Casting binds across all characters."] =
  "Condivide i lanci con clic tra i personaggi."
L["Click Binds"] = "Assegnazioni dei clic"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "Base, Maiusc, Ctrl e Alt hanno ciascuno le proprie azioni di clic sinistro e destro."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Ruote del menu radiale"
L["Forever"] = "Forever"
L["Minimal"] = "Minimale"
L["Clear Slice"] = "Svuota spicchio"
L["Add Action"] = "Aggiungi azione"
L["Make First"] = "Metti per prima"
L["Remove Action"] = "Rimuovi azione"
L["A slice holds up to %d actions."] = "Uno spicchio contiene fino a %d azioni."
L["Right-click to remove this slice."] = "Clic destro per rimuovere questo spicchio."
L["Right-click to remove this action."] = "Clic destro per rimuovere questa azione."
L["Action %d of %d. Scroll to see the others."] =
  "Azione %d di %d. Usa la rotellina per vedere le altre."
L["UI Actions"] = "Azioni dell'interfaccia"
L["Emotes"] = "Emote"
L["Commands"] = "Comandi"
L["Markers"] = "Segnalini"
L["Slice"] = "Spicchio"
L["Choose an action"] = "Scegli un'azione"
L["Presets"] = "Preimpostazioni"
L["New Wheel"] = "Nuova ruota"
L["Wheel"] = "Ruota"
L["You can have up to %d wheels."] = "Puoi avere fino a %d ruote."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Non può andare su una ruota. Usa un incantesimo, un oggetto, un giocattolo, una cavalcatura o una macro."
L["Replace %s"] = "Sostituisci %s"
L["Click to replace the shown action or manage the slice."] =
  "Clicca per sostituire l'azione mostrata o gestire lo spicchio."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Clicca sul + per aggiungere un'altra azione, oppure trascina qui un incantesimo, oggetto, giocattolo, cavalcatura o macro."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Aggiunge un'altra azione a questo spicchio (%d di %d occupate). A ruota aperta, mira allo spicchio e usa la rotellina per passare dall'una all'altra."
L["Empty Slice"] = "Spicchio vuoto"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Trascina qui un incantesimo, un oggetto, un giocattolo, una cavalcatura o una macro, oppure clicca per impostare un'azione. Gli spicchi vuoti vengono omessi dalla ruota."
L["A wheel needs at least one slice."] = "Una ruota ha bisogno di almeno uno spicchio."
L["Click to rename this wheel"] = "Clicca per rinominare questa ruota"
L["Previous wheel"] = "Ruota precedente"
L["Next wheel"] = "Ruota successiva"
L["Click to select this wheel, drag to reorder"] =
  "Clicca per selezionare questa ruota, trascina per riordinare"
L["Add Slice"] = "Aggiungi spicchio"
L["A wheel holds up to %d slices."] = "Una ruota contiene fino a %d spicchi."
L["Remove Wheel"] = "Rimuovi ruota"
L["Deletes this wheel and all of its slices."] = "Elimina questa ruota e tutti i suoi spicchi."
L["You need at least one wheel."] = "Serve almeno una ruota."
L["Remove this wheel and all of its slices?"] = "Rimuovere questa ruota e tutti i suoi spicchi?"
L["Add Wheel"] = "Aggiungi ruota"
L["Pick a preset wheel or a blank one."] = "Scegli una ruota predefinita o una vuota."
L["Add an action"] = "Aggiungere un'azione"
L["Click a slice's + (up to %d per slice)."] =
  "Clicca sul + di uno spicchio (fino a %d per spicchio)."
L["See actions"] = "Vedere le azioni"
L["Scroll over the slice."] = "Usa la rotellina sullo spicchio."
L["Replace"] = "Sostituire"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Clicca sullo spicchio, oppure rilasciaci un incantesimo, oggetto, giocattolo, cavalcatura o macro."
L["Reorder"] = "Riordinare"
L["Drag a slice around the wheel."] = "Trascina uno spicchio lungo la ruota."
L["Remove"] = "Rimuovere"
L["Right-click."] = "Clic destro."
L["RADIAL MENU"] = "MENU RADIALE"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Crea ruote di accesso rapido per incantesimi, oggetti, macro, emote e scorciatoie dell'interfaccia."
L["Radial Menu Keybind"] = "Tasto del menu radiale"
L["Hold to open, aim, then release."] = "Tieni premuto per aprire, mira e rilascia."
L["Radial Menu Style"] = "Stile del menu radiale"
L["Choose the appearance of the Radial Menu wheels."] =
  "Scegli l'aspetto delle ruote del menu radiale."
L["Radial Menu Scale"] = "Scala del menu radiale"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Ridimensiona il menu radiale e la ruota del gruppo."
L["Party Wheel Spells"] = "Incantesimi della ruota di gruppo"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Incantesimi benefici che aprono una ruota di bersagli del gruppo finché il tasto è premuto."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Se sblocchi a mano, resta sbloccato finché la condizione diventa falsa e poi di nuovo vera."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Se blocchi a mano, resta bloccato finché la condizione diventa falsa e poi di nuovo vera."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "Vale quando l'incantesimo colpisce il nemico sotto il mirino. Attivo di base per le specializzazioni da guaritore."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "L'inclinazione dinamica inclina la visuale mentre la muovi. Valori bassi la inclinano meno e tengono il personaggio più in alto sullo schermo."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "Cambiando finestra, il gioco può trattenere il cursore. Questo tasto attiva e rilascia la visuale con mouse per liberarlo."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Scorri mentre miri uno spicchio per alternarne le azioni. Scorri altrove per cambiare ruota."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "Prima di questi incantesimi non viene scelto alcun bersaglio: vanno dove il gioco li manderebbe di norma, di solito sul bersaglio attuale."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Con una sola pressione l'incantesimo cade sul mirino, senza cerchio di puntamento da confermare. Aggiungi solo incantesimi a terra."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Metti gli incantesimi di supporto in questa pagina. Uscendo dalla modalità supporto torni alla pagina 1."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "Uscendo dalla modalità supporto tornano le normali impostazioni delle targhette."
L["Flick and release"] = "Sposta e rilascia"
L["Casts on that party member."] = "Lancia su quel membro del gruppo."
L["Return to center"] = "Torna al centro"
L["Casts on yourself."] = "Lancia su di te."
L["Tap"] = "Tocco"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Lancia sul tuo bersaglio amico, o su di te se non ne hai uno."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Modifica gli spicchi di ogni ruota, rinomina le ruote e aggiungi o rimuovi ruote."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Alto"
L["Bottom"] = "Basso"
L["Ally Cycle"] = "Ciclo alleati"
L["ALLY CYCLE"] = "CICLO ALLEATI"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Combattimento e supporto fluidi: gli incantesimi benefici bersagliano gli alleati, mentre quelli dannosi restano sul nemico sotto il mirino."
L["Ally Cycle - Next"] = "Ciclo alleati – Successivo"
L["Target the next group member."] = "Bersaglia il membro del gruppo successivo."
L["Ally Cycle - Previous"] = "Ciclo alleati – Precedente"
L["Target the previous group member."] = "Bersaglia il membro del gruppo precedente."
L["Your Pet"] = "Il tuo famiglio"
L["Keep Ally After Harm"] = "Mantieni alleato dopo danno"
L["Re-targets your ally after a harmful spell."] =
  "Riseleziona l'alleato dopo un incantesimo dannoso."
L["Disabled while Auto Target Lock is on"] =
  "Disattivato finché il Blocco bersaglio automatico è attivo"
L["Show Ally HUD"] = "Mostra HUD alleato"
L["Scales the size of the Ally HUD."] = "Scala le dimensioni dell'HUD alleato."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Modalità supporto"
L["Support Mode Self-Cast"] = "Modalità supporto: lancio su di sé"
L["support mode keybinding"] = "assegnazione della modalità supporto"
L["support mode self-cast keybinding"] =
  "assegnazione del lancio su di sé della modalità supporto"
L["SUPPORT MODE"] = "MODALITÀ SUPPORTO"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Una modalità orientata al supporto che, quando è attiva, porta la barra delle azioni principale sulla pagina scelta in Pagina della barra di supporto. Con Lancio con clic, gli incantesimi benefici di quella pagina possono bersagliare l'unità amica sotto il mirino."
L["Support Mode Keybind"] = "Tasto della modalità supporto"
L["Self-Cast Keybind"] = "Tasto di lancio su di sé"
L["Hold to cast helpful click-casts on yourself."] =
  "Tieni premuto: i clic benefici vanno su di te."
L["Your target and Target Lock don't change."] = "Il bersaglio e il blocco bersaglio non cambiano."
L["Prioritize Crosshair Target"] = "Dai priorità al bersaglio del mirino"
L["Favors the ally under your crosshair."] = "Dà la precedenza all'alleato sotto il mirino."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "L'alleato sotto il mirino precede il bersaglio amichevole, per esempio uno scelto con il ciclo alleati."
L["Your selected target comes first."] = "Viene prima il bersaglio selezionato."
L["Tap to toggle Support Mode on or off."] =
  "Premi per attivare o disattivare la Modalità supporto."
L["Hold Support Mode Key"] = "Tieni premuto il tasto della modalità supporto"
L["Support Mode stays on only while you hold its key."] =
  "La Modalità supporto resta attiva solo finché tieni premuto il suo tasto."
L["Support Mode turns on when you press the key and off when you release it."] =
  "La Modalità supporto si attiva quando premi il tasto e si disattiva quando lo rilasci."
L["Each press turns Support Mode on or off."] =
  "Ogni pressione attiva o disattiva la Modalità supporto."
L["Support Bar Page"] = "Pagina della barra di supporto"
L["The action bar shown in Support Mode."] = "La barra delle azioni mostrata in modalità supporto."
L["Don't Swap"] = "Non cambiare"
L["Page %d"] = "Pagina %d"
L["Requires Reticle Targeting"] = "Richiede Puntamento a mirino"
L["Support"] = "Supporto"
L["Nameplates"] = "Targhette"
L["Which nameplates show in Support Mode."] = "Quali targhette compaiono in modalità supporto."
L["Don't Change"] = "Non modificare"
L["Friendly Only"] = "Solo amiche"
L["Friendly and Enemy"] = "Amiche e nemiche"
L["Hide All"] = "Nascondi tutte"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Sblocco automatico"
L["AUTO UNLOCK"] = "SBLOCCO AUTOMATICO"
L["INTERACTION"] = "INTERAZIONE"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Scegli come si comporta il tasto di interazione sull'unità sotto il mirino."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Libera il cursore quando ti serve, per esempio con finestre aperte, ping, chat o certe cavalcature."
L["Unlock Mounts"] = "Cavalcature che sbloccano"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Finché cavalchi una di queste cavalcature, il cursore resta sbloccato."
L["Extra Windows"] = "Finestre aggiuntive"
L["Other windows that free your cursor while open."] =
  "Altre finestre che liberano il cursore finché sono aperte."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Avanzate"
L["SOUNDS"] = "SUONI"
L["Control the sound cues used by some of the other features."] =
  "Controlla i segnali sonori usati da alcune altre funzioni."
L["Lua code that keeps Mouse Look on while true."] =
  "Codice Lua che tiene attiva la visuale con mouse finché è vero."
L["Lock Once"] = "Blocca una volta"
L["Acts only when the condition first turns true."] =
  "Agisce solo quando la condizione diventa vera."
L["Lua code that keeps Mouse Look off while true."] =
  "Codice Lua che tiene disattivata la visuale con mouse finché è vero."
L["Unlock Once"] = "Sblocca una volta"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Cambia l'aspetto del mirino finché una condizione Lua personalizzata è vera."
L["Edit"] = "Modifica"
L["Situational Appearance"] = "Aspetto situazionale"
L["Crosshair textures used while that condition is true."] =
  "Texture del mirino usate finché la condizione è vera."
L["Situational Condition"] = "Condizione situazionale"
L["Lua code that switches to the Situational Appearance while true."] =
  "Codice Lua che passa all'aspetto situazionale finché è vero."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Modifica le CVar predefinite del puntamento a mirino e le prelinee delle macro di puntamento di Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Attenzione: modificare questi valori potrebbe compromettere il puntamento a mirino e il blocco bersaglio."
L["Reticle Targeting CVar Editor"] = "Editor CVar del puntamento a mirino"
L["Targeting Macro Prelines Editor"] = "Editor delle prelinee delle macro di puntamento"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Indietro"
L["Next"] = "Avanti"
L["Finish"] = "Fine"
L["Skip tour"] = "Salta il tour"
L["Learn more about this feature"] = "Scopri di più su questa funzione"
L["Assist HUD"] = "HUD assistente"
L["Target Lock"] = "Blocco bersaglio"
L["Party Wheel"] = "Ruota del gruppo"
L["Set a Mouse Look key"] = "Imposta un tasto per la vista con mouse"
L["Set an Interact key"] = "Imposta un tasto di interazione"
L["Set a Target Lock key"] = "Imposta un tasto per il blocco bersaglio"
L["Set a Cycle Lock - Next key"] = "Imposta un tasto Ciclo blocco – Successivo"
L["Set a Cycle Lock - Previous key"] = "Imposta un tasto Ciclo blocco – Precedente"
L["Set a Radial Menu key"] = "Imposta un tasto per il menu radiale"
L["Set an Ally Cycle - Next key"] = "Imposta un tasto Ciclo alleati – Successivo"
L["Set an Ally Cycle - Previous key"] = "Imposta un tasto Ciclo alleati – Precedente"
L["Set a Support Mode key"] = "Imposta un tasto Modalità supporto"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Una modalità orientata al supporto che, quando è attiva, porta la barra delle azioni principale sulla pagina scelta in {Pagina della barra di supporto}. Con {Lancio con clic}, gli {incantesimi benefici} di quella pagina possono bersagliare l'unità amica sotto il mirino.\n\nImposta il tuo tasto."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Attivare o disattivare il puntamento a mirino ricarica l'interfaccia."
L["Needs Reticle Targeting."] = "Richiede il puntamento a mirino."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "Come funzionano i tasti:\n• {Premi} il tasto Mouse Look per attivarlo o disattivarlo\n• {Tienilo premuto} per liberare il cursore finché lo tieni\n• {Premi} il tasto di interazione per interagire con ciò che miri\n• {Tienilo premuto} su un giocatore per aprirne il menu"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "Le macro composte si aggiornano da sole quando cambi le opzioni di puntamento.\n\nRicorda che le macro sono limitate a 255 caratteri."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Il blocco bersaglio usa il bersaglio focus del gioco, quindi altri addon o macro che impostano un focus possono interferire.\n• Il mirino diventa un punto fisso e un indicatore segue la targhetta bloccata; l'ingranaggio accanto a {Indicatore di blocco bersaglio} lo sposta\n• I lanci del puntamento a mirino continuano ad andare all'unità bloccata\n• {Blocco bersaglio automatico} blocca da solo il nemico che attacchi; {Nemici + alleati (Modalità supporto)} blocca anche l'alleato che curi in quella modalità"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "La ruota mostra 8 membri per pagina con ritratto, salute e ruolo; usa la {rotellina} per cambiare pagina. I membri morti, offline o fuori portata sono attenuati e quelli offline non si possono scegliere.\n\nGli incantesimi che non sono in questo elenco si lanciano come al solito. {Esc} o il {clic destro} chiude la ruota senza lanciare nulla."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Sblocca quando} decide cosa libera il cursore: finestre aperte, un tasto ping tenuto premuto o la scrittura in chat.\n\nDue elenchi ti permettono di aggiungere i tuoi:\n• {Cavalcature che sbloccano}: cavalcature che fungono da venditore, così il cursore resta libero mentre le usi\n• {Finestre aggiuntive}: qualsiasi altra finestra; digita il nome per cercarla, o usa il pulsante di ispezione per trovarla\n\nPer regole del tutto personalizzate, la scheda Avanzate accetta una condizione Lua."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Finché la modalità è attiva, un incantesimo benefico su un pulsante di lancio con clic va al primo di questi che esiste:\n• L'alleato del tuo {Blocco bersaglio}\n• Il tuo bersaglio amico (ad esempio una scelta di {Ciclo alleati})\n• L'alleato sotto il mirino\n• L'alleato davanti a te\n\n{Dai priorità al bersaglio del mirino} mette l'alleato del mirino davanti al tuo bersaglio amico. Senza alleato, l'impostazione di auto-lancio del gioco decide se ricade su di te.\n\nGli incantesimi dannosi continuano a mirare ai nemici, e {Targhette} sceglie quali targhette mostrare. Tutto funziona in combattimento."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "Il puntamento a mirino sceglie solo {nemici}. Gli incantesimi benefici mantengono il tuo bersaglio amico, quindi usa {Ciclo alleati}, la {Modalità supporto} o la {Ruota del gruppo} per raggiungere gli alleati.\n\nDa sapere:\n• Gli incantesimi sui pulsanti macro richiedono una macro del {Compositore di macro} qui sotto\n• Quelli in {Incantesimi esclusi} saltano la logica di puntamento\n• {Blocco bersaglio automatico}, nella scheda Blocco bersaglio, blocca il nemico che attacchi così il mirino smette di cambiare"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Di norma un incantesimo a terra lanciato con il puntamento a mirino disattiva temporaneamente la visuale con mouse per permetterti di posizionarlo manualmente. Gli incantesimi di questo elenco vengono invece lanciati automaticamente a terra nella posizione del mirino.\n\nEsempi tipici sono {Bufera di neve}, {Balzo eroico} o {Morte e Decomposizione}. Se un incantesimo a terra interrompe ancora Mouse Look per farti posizionarlo, aggiungilo qui."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Le assegnazioni funzionano solo con la visuale con mouse attiva. Con il puntamento a mirino attivo, un incantesimo assegnato mira prima al nemico sotto il mirino, e quelli benefici mantengono il tuo bersaglio amico.\n\n{Assegnazioni per tutto l'account} condivide un solo insieme di assegnazioni tra tutti i tuoi personaggi."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "Ogni ruota contiene fino a {8 sezioni} con un massimo di {5 azioni} ciascuna, e puoi tenere fino a {5 ruote}. Nell'editor qui sotto:\n• Clicca sul suo {+} per aggiungere un'altra azione\n• {Clicca} sullo spicchio per scegliere una scorciatoia o un'emote che sostituisce l'azione mostrata\n• {Trascina} sopra un incantesimo, oggetto, cavalcatura o macro per aggiungerlo\n• {Usa la rotellina} sopra di essa per vedere le altre azioni\n• {Clic destro} per rimuovere l'azione mostrata o la sezione\n• Trascinala per spostarla\n\n{Esc} o {clic destro} a ruota aperta annulla senza usare nulla."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Blocca il cursore al centro dello schermo e orientati muovendo il mouse, senza tenere premuto il clic destro.\n\nImposta un {tasto per attivarla} e {uno per interagire} con ciò che stai mirando."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Un mirino reattivo e completamente personalizzabile che si adatta al bersaglio e allo stato di combattimento."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Mira un nemico e l'HUD accanto al mirino suggerisce il tuo {prossimo incantesimo} e ne mostra il tasto.\n\nMira qualcosa con cui puoi interagire e mostra invece il suo {nome} e il tuo {tasto di interazione}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Bersaglia i nemici semplicemente mirandoli e lancia incantesimi a terra e abilità ad area proprio dove punta il mirino, senza il puntamento con Tab."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Incantesimi a terra che devono essere lanciati nel punto del mirino.\n\nDigita il {nome o l'ID di un incantesimo} per aggiungerlo."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "I pulsanti azione che sono macro non possono ereditare da soli il puntamento a mirino.\n\nPremi {+} per aprire il {Compositore di macro}, scrivi lì la tua macro e la logica di puntamento verrà aggiunta per te.\n\nPoi trascinala da questo elenco sulle barre delle azioni; {clic destro} su un'icona per modificarla."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Blocca un bersaglio con un tocco così il mirino smette di cambiare. Mentre è bloccato, i tasti di ciclo passano ai nemici vicini, o agli alleati vicini in modalità supporto.\n\n{Comportamento blocco bersaglio} decide se premere di nuovo sblocca ({Attiva/disattiva}) o sposta il blocco su ciò che è sotto il mirino ({Cambia bersaglio}).\n\nImposta i tuoi tasti."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Trasforma i clic del mouse in azioni durante la vista con mouse, ad esempio lanciare gli incantesimi della barra delle azioni con {clic sinistro e destro}.\n\nScegli cosa fa ogni clic, con o senza un {tasto modificatore}."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Una ruota di {incantesimi, oggetti, macro e scorciatoie} utilizzabile in combattimento.\n\nTieni premuto il suo tasto, sposta il mouse verso una fetta e rilascia per usarla.\n\n{Scorri} per sfogliare le azioni della fetta puntata o per cambiare ruota."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Tieni premuto il tasto di un {incantesimo benefico} elencato qui per aprire una ruota dei membri del gruppo. Spostati verso uno e rilascia per lanciarlo su di lui, oppure torna al {centro} per lanciarlo su di te.\n\n{Tocca} il tasto per lanciarlo sul bersaglio amico, o su te stesso se non ne hai uno.\n\nDigita il {nome o l'ID di un incantesimo} per aggiungerlo."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Scorri i membri del gruppo con la vista con mouse così gli {incantesimi benefici} vanno all'alleato mentre quelli {dannosi} continuano a colpire il nemico.\n\nL'{HUD alleato} mostra chi è selezionato.\n\nImposta i tasti di ciclo."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "La vista con mouse si mette in pausa quando apri {borse, mappa o altre finestre}, poi riprende.\n\nAggiungi {cavalcature o finestre extra} che devono metterla in pausa."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Novità"
L["See what's new in this version"] = "Scopri le novità di questa versione"
L["Link"] = "link"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Copia il link a %s (Ctrl+C), poi incollalo nel browser."
L["Character-specific option."] = "Opzione specifica del personaggio."
L["ON"] = "ON"
L["OFF"] = "OFF"
L["Are you sure?"] = "Sei sicuro?"
L["> Press key (ESC clears) <"] = "> Premi un tasto (ESC cancella) <"
L["WoW API Documentation"] = "Documentazione dell'API di WoW"
L["Pick a frame on screen"] = "Scegli un frame sullo schermo"
L["Pick a frame"] = "Scegli un frame"
L["Silence Alerts"] = "Silenzia gli avvisi"
L["Debug Mode"] = "Modalità debug"
L["Reset to Defaults"] = "Ripristina predefiniti"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "Ripristinare tutte le impostazioni di Action Combat Mode e ricaricare?"
L["Uninstall"] = "Disinstalla"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "Disinstallare Action Combat Mode?\n\nVerranno ripristinate le precedenti impostazioni di telecamera e puntamento, l'addon verrà disattivato e l'interfaccia ricaricata."
L["View the changelog"] = "Visualizza il registro delle modifiche"
L["Run the setup wizard again?"] = "Eseguire di nuovo la configurazione guidata?"
L["Run the setup wizard"] = "Esegui la configurazione guidata"
L["GitHub Repository"] = "Repository GitHub"
L["Discord Server"] = "Server Discord"
L["%s · Section"] = "%s · Sezione"
L["Sidebar"] = "Barra laterale"
L["Search options..."] = "Cerca opzioni..."
L["No matching options"] = "Nessuna opzione corrispondente"
L["Section"] = "Sezione"
L["Tab"] = "Scheda"
L["Color"] = "Colore"
L["All Ranks"] = "Tutti i gradi"
L["Type spell name or ID…"] = "Digita il nome o l'ID dell'incantesimo…"
L["Type mount name or spell ID…"] = "Digita il nome della cavalcatura o l'ID dell'incantesimo…"
L["Type a frame name…"] = "Digita il nome di un frame…"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Addon"
L["open"] = "aperto"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Clicca un frame per aggiungerlo all'elenco. Clic destro o Esc per annullare."
L["Line %d: %s"] = "Riga %d: %s"
L["Unknown API: %s - did you mean %s?"] = "API sconosciuta: %s – intendevi %s?"
L["Unknown API: %s"] = "API sconosciuta: %s"
L["%s (+%d more)"] = "%s (+%d altri)"
L["Version: %s"] = "Versione: %s"
L["Use the button below to open Action Combat Mode options."] =
  "Usa il pulsante qui sotto per aprire le opzioni di Action Combat Mode."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "Puoi anche digitare |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r in chat."
L["Open Options"] = "Apri opzioni"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d caratteri"
L["%s (over the macro limit)"] = "%s (oltre il limite della macro)"
L["Auto Target Lock: %s"] = "Blocco bersaglio automatico: %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "Il mirino rigoroso aggiunge %d caratteri alle tue righe."
L["Preline: No Auto Lock"] = "Preriga: senza blocco automatico"
L["Preline: Auto Lock"] = "Preriga: blocco automatico"
L["Macro Composer"] = "Compositore di macro"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "La preriga di puntamento corrispondente alle tue impostazioni attuali di puntamento a mirino viene aggiunta automaticamente prima delle tue righe, come parte evidenziata della macro. Per modificarla, usa l'editor di prerighe in %s."
L["Macro Name"] = "Nome della macro"
L["Enter a macro name"] = "Inserisci un nome per la macro"
L["Saved to your general macros."] = "Salvata tra le tue macro generali."
L["Saved to your character macros."] = "Salvata tra le macro del tuo personaggio."
L["Macro Text"] = "Testo della macro"
L["Delete Macro"] = "Elimina macro"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "Eliminare questa macro? Qualsiasi pulsante della barra delle azioni che la usa verrà svuotato."
L["Save Macro"] = "Salva macro"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "La preriga deve avere al massimo %d caratteri (spazio per /click entro il limite di 255 della macro)."
L["Inactive — Auto Target Lock is OFF"] =
  "Inattivo — Il blocco bersaglio automatico è DISATTIVATO"
L["Inactive — Auto Target Lock is ON"] = "Inattivo — Il blocco bersaglio automatico è ATTIVO"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Personalizza le prerighe di puntamento inserite prima di ogni abilità quando il puntamento a mirino è attivo.\n\n• È attiva solo la preriga corrispondente alle tue impostazioni attuali %s.\n• Massimo %s caratteri per preriga — le macro SecureActionButton sono limitate a %s; il resto è riservato alla riga finale %s."
L["Use %s to reload and pick up edits."] = "Usa %s per ricaricare e applicare le modifiche."
L["Apply Changes"] = "Applica modifiche"
L["Hostile"] = "Ostile"
L["NPC"] = "PNG"
L["Player"] = "Giocatore"
L["Object"] = "Oggetto"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Seleziona una scheda per personalizzare colore e opacità del mirino quando punti a diversi tipi di unità.\n\n• Le animazioni di %s e %s usano il colore Ostile.\n• Gli stati inattivi del mirino usano lo stile Base."
L["Reset to Default"] = "Ripristina predefinito"
L["Reset All Colors"] = "Ripristina tutti i colori"
L["Show the inactive crosshair"] = "Mostra il mirino inattivo"
L["Show the active crosshair"] = "Mostra il mirino attivo"
L["Show the mounted crosshair"] = "Mostra il mirino in sella"
L["Show the disabled crosshair"] = "Mostra il mirino disattivato"
L["Hide the inactive crosshair"] = "Nascondi il mirino inattivo"
L["Hide the active crosshair"] = "Nascondi il mirino attivo"
L["Hide the mounted crosshair"] = "Nascondi il mirino in sella"
L["Hide the disabled crosshair"] = "Nascondi il mirino disattivato"
L["Nothing is drawn while you are not aiming at anything."] =
  "Non viene disegnato nulla finché non stai mirando a qualcosa."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "Non viene disegnato nulla finché stai mirando a un'unità o a un oggetto."
L["Nothing is drawn while you are mounted."] = "Non viene disegnato nulla mentre sei in sella."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "Non viene disegnato nulla finché il blocco bersaglio trattiene il mirino."
L["Not aiming at anything"] = "Non stai mirando a niente"
L["Aiming at a unit or object"] = "Stai mirando a un'unità o a un oggetto"
L["While you are mounted"] = "Mentre sei in sella"
L["While Target Lock holds"] = "Finché il blocco bersaglio è attivo"
L["SUPPORT"] = "SUPPORTO"
L["Use a Support Mode crosshair"] = "Usa un mirino per la Modalità supporto"
L["Use the normal crosshair in Support Mode"] = "Usa il mirino normale in Modalità supporto"
L["Support Mode keeps your Inactive and Active textures."] =
  "La Modalità supporto mantiene le tue texture Inattivo e Attivo."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Finché la Modalità supporto è attiva, al posto di Inattivo e Attivo"
L["Brings back the texture you had before hiding it."] =
  "Ripristina la texture che avevi prima di nasconderla."
L["Crosshair Appearance"] = "Aspetto del mirino"
L["Reaction Colors"] = "Colori di reazione"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Seleziona uno stato, poi scegli una texture qui sotto, oppure applica un preset per un aspetto curato."
L["INACTIVE"] = "INATTIVO"
L["ACTIVE"] = "ATTIVO"
L["MOUNTED"] = "IN SELLA"
L["DISABLED"] = "DISATTIVATO"
L["PRESETS"] = "PRESET"
L["ALL TEXTURES"] = "TUTTE LE TEXTURE"
L["Action Combat Mode (Reticle CVar Editor)"] = "Action Combat Mode (editor CVar del mirino)"
L["External change (CVAR_UPDATE)"] = "Modifica esterna (CVAR_UPDATE)"
L["Description"] = "Descrizione"
L["Value"] = "Valore"
L["Default Value:"] = "Valore predefinito:"
L["Last Modified By:"] = "Ultima modifica di:"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Fai doppio clic su una riga per modificarla. Le sostituzioni valgono per tutto l'account e sostituiscono i valori predefiniti di CombatMode."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Personaggio"
L["Spellbook"] = "Libro degli incantesimi"
L["Legacy"] = "Eredità"
L["Talents & Spellbook"] = "Talenti e libro degli incantesimi"
L["Talents"] = "Talenti"
L["World Map"] = "Mappa del mondo"
L["All Bags"] = "Tutte le borse"
L["Professions"] = "Professioni"
L["Achievements"] = "Imprese"
L["Quest Log"] = "Registro missioni"
L["Guild & Communities"] = "Gilda e community"
L["Group Finder"] = "Ricerca gruppi"
L["Collections"] = "Collezioni"
L["Housing Dashboard"] = "Pannello abitazione"
L["Adventure Guide"] = "Guida all'avventura"
L["Calendar"] = "Calendario"
L["Friends & Social"] = "Amici e social"
L["ACM Options"] = "Opzioni ACM"
L["Wave"] = "Saluta"
L["Dance"] = "Balla"
L["Cheer"] = "Esulta"
L["Bow"] = "Inchino"
L["Salute"] = "Saluto"
L["Laugh"] = "Ridi"
L["Flex"] = "Mostra i muscoli"
L["Roar"] = "Ruggisci"
L["Thank"] = "Ringrazia"
L["Clap"] = "Batti le mani"
L["Point"] = "Indica"
L["Cry"] = "Piangi"
L["Sit"] = "Siediti"
L["Kneel"] = "Inginocchiati"
L["Reputation"] = "Reputazione"
L["Currency"] = "Valuta"
L["Mount Journal"] = "Diario cavalcature"
L["Pet Journal"] = "Diario mascotte"
L["Toy Box"] = "Scrigno dei giocattoli"
L["Macros"] = "Macro"
L["Hello"] = "Ciao"
L["Bye"] = "Addio"
L["Applaud"] = "Applaudi"
L["Shrug"] = "Alza le spalle"
L["Yes"] = "Sì"
L["No"] = "No"
L["Kiss"] = "Bacia"
L["Flirt"] = "Flirta"
L["Rude"] = "Maleducato"
L["Ready"] = "Pronto"
L["Victory"] = "Vittoria"
L["Ready Check"] = "Appello"
L["Roll (1-100)"] = "Tira i dadi (1-100)"
L["Reload UI"] = "Ricarica interfaccia"
L["Leave Party"] = "Lascia il gruppo"
L["Reset Instances"] = "Reimposta istanze"
L["Pull Countdown (10s)"] = "Conto alla rovescia pull (10 s)"
L["Role Check"] = "Verifica ruoli"
L["Convert to Raid"] = "Converti in incursione"
L["Summon Random Mount"] = "Evoca cavalcatura casuale"
L["Take Screenshot"] = "Cattura schermata"
L["Sheathe / Unsheathe Weapons"] = "Rinfodera / sguaina le armi"
L["Loot Spec: Current Spec"] = "Bottino: spec attuale"
L["Invite Target"] = "Invita bersaglio"
L["Focus Target"] = "Imposta focus"
L["Cancel Form"] = "Annulla forma"
L["Follow Target"] = "Segui bersaglio"
L["Duel Target"] = "Sfida a duello"
L["Inspect Target"] = "Ispeziona bersaglio"
L["Toggle AFK"] = "Attiva/disattiva AFK"
L["Toggle Do Not Disturb"] = "Attiva/disattiva Non disturbare"
L["Camp (Log Out)"] = "Accampati (disconnettiti)"
L["Dismount"] = "Smonta"
L["Leave Vehicle"] = "Esci dal veicolo"
L["Mark Target: %s"] = "Segna bersaglio: %s"
L["Clear Target Mark"] = "Rimuovi segno dal bersaglio"
L["World Marker: %s"] = "Segnalino del mondo: %s"
L["Clear World Markers"] = "Rimuovi segnalini del mondo"
L["Interface"] = "Interfaccia"
L["Misc"] = "Varie"
L["Wheel %d"] = "Ruota %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "L'elenco delle macro del tuo personaggio è pieno."
L["Your general macro list is full."] = "L'elenco delle tue macro generali è pieno."
L["Cannot delete a macro while in combat."] = "Impossibile eliminare una macro in combattimento."
L["Cannot save a macro while in combat."] = "Impossibile salvare una macro in combattimento."
L["Enter a macro name."] = "Inserisci un nome per la macro."
L["Macro names are limited to %d characters."] = "I nomi delle macro sono limitati a %d caratteri."
L["Enter the macro text to run after the targeting preline."] =
  "Inserisci il testo della macro da eseguire dopo la preriga di puntamento."
L["Macro is %d characters over the %d limit."] = "La macro supera di %d caratteri il limite di %d."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "La macro «%s» non rientra più con la preriga attuale; modificala dalle macro di puntamento a mirino."
L["Click to print URL to chat"] = "Clicca per stampare l'URL in chat"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Riproduci suoni per"
L["Yourself"] = "Te stesso"
L["Other Players' Pets"] = "Compagni di altri giocatori"
L["Cycle Through"] = "Cicla tra"
L["UI panels open"] = "Pannelli interfaccia aperti"
L["Ping key held"] = "Tasto ping premuto"
L["Typing in chat"] = "Mentre scrivi in chat"
L["Unlock When"] = "Sblocca quando"
L["Interaction Prompts"] = "Suggerimenti di interazione"
L["Always shown"] = "Sempre mostrati"
L["Hidden, hold %s to show"] = "Nascosti, tieni premuto %s per mostrarli"
L["Close windows when toggled on"] = "Chiudi le finestre all'attivazione"
L["Sheath weapons"] = "Rinfodera le armi"
L["Pulse cursor when toggled off"] = "Pulsa il cursore alla disattivazione"
L["When Mouse Look Toggles"] = "Quando attivi o disattivi la visuale"
L["Tooltips In Mouse Look"] = "Tooltip nella visuale con mouse"
L["Tooltip visibility while in Mouse Look."] = "Visibilità dei tooltip con visuale mouse."
L["Enemies"] = "Nemici"
L["Enemies + allies (Support Mode)"] = "Nemici + alleati (Modalità supporto)"
L["Nearest players"] = "Giocatori più vicini"
L["Nearest, including NPCs and pets"] = "Più vicini, inclusi PNG e compagni"
L["Group order"] = "Ordine del gruppo"
L["Group order, including pets"] = "Ordine del gruppo, inclusi compagni"
L["Cycle Lock Order"] = "Ordine ciclo blocco"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Compare solo con Mouse Look attivo e il suo colore segue ciò che miri. {Feedback di lancio} lo fa reagire quando lanci.\n\nL'ingranaggio accanto a {Attiva mirino} cambia le texture e i {Colori di reazione}.\n\nCon il blocco bersaglio attivo diventa un punto fisso, e la modalità supporto usa una texture propria."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Mira un giocatore per un secondo e i {Suggerimenti di interazione} lo mostrano; tieni premuto Interagisci per aprire il suo menu.\n\nQuando {PNG} e {Oggetti} sono entrambi selezionati lì, le icone di interazione di Blizzard vengono nascoste, per non vederle due volte."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "Il ciclo salta i membri offline e quelli in un'altra zona.\n• {Cicla tra} aggiunge al ciclo te stesso e i compagni\n• {Mantieni alleato dopo danno} mantiene l'alleato dopo un incantesimo dannoso\n• {HUD alleato} mostra anche salute e ruolo\n\nIn Modalità supporto, l'alleato scelto ha la priorità su quello sotto il mirino, a meno che {Dai priorità al bersaglio del mirino} sia attivo."

-- Distance sliders.
L["Distance"] = "Distanza"
L["Distance between the HUD and the crosshair."] = "Distanza tra l'HUD e il mirino."
L["Distance between the Ally HUD and the crosshair."] = "Distanza tra l'HUD alleato e il mirino."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "Scegli quali funzioni riproducono suoni."
L["Turning Mouse Look on and off."] = "Attivazione e disattivazione della visuale con mouse."
L["Setting, clearing and cycling a Target Lock."] =
  "Impostare, rimuovere e ciclare un blocco bersaglio."
L["Aiming and picking on Radial Menu wheels."] = "Mirare e scegliere sulle ruote del menu radiale."
L["Ally Cycle moving to another ally."] = "Il ciclo alleati passa a un altro alleato."
L["Who else Ally Cycle can stop on besides your group."] =
  "Su chi altro può fermarsi il ciclo alleati oltre al tuo gruppo."
L["Includes you in the cycle."] = "Ti include nel ciclo."
L["Includes your own pet, after the group."] = "Include il tuo compagno, dopo il gruppo."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Include i compagni di tutti gli altri nel gruppo o nell'incursione, dopo il gruppo."
L["Shows a unit frame for the selected group member."] =
  "Mostra un riquadro del membro selezionato."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Dove si trova l'HUD alleato rispetto al mirino."
L["Shows a prompt when you aim at something interactable."] =
  "Mostra un avviso se miri qualcosa di interattivo."
L["NPCs"] = "PNG"
L["Objects"] = "Oggetti"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Mostra l'avviso per mercanti, assegnatori di missioni, cadaveri e altre creature."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Mostra l'avviso per erbe, minerali, forzieri, cassette postali e altri oggetti."
L["Release the cursor automatically in these situations."] =
  "Rilascia automaticamente il cursore in queste situazioni."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Rilascia il cursore finché una finestra di gioco è aperta e riprende la visuale con mouse alla chiusura."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Rilascia il cursore finché è premuto un tasto ping, così puoi mirare liberamente un ping."
L["Releases the cursor while you type in chat."] = "Rilascia il cursore mentre scrivi in chat."
L["How much the camera tilts. 0 keeps it level."] =
  "Quanto si inclina la visuale. 0 la tiene in piano."
L["Extra actions when Mouse Look turns on or off."] =
  "Azioni quando la visuale si attiva o disattiva."
L["Closes every open window when Mouse Look turns on."] =
  "Chiude tutte le finestre aperte all'attivazione della visuale con mouse."
L["Sheaths your weapons together with Mouse Look."] =
  "Rinfodera le armi insieme alla visuale con mouse."
L["Flashes the cursor when Mouse Look turns off."] =
  "Fa lampeggiare il cursore alla disattivazione della visuale con mouse."
L["Locks targets you attack or heal."] = "Blocca i bersagli che attacchi o curi."
L["Target Lock only engages when you press its key."] =
  "Il blocco bersaglio si attiva solo quando premi il suo tasto."
L["Switching between Off and the other options reloads the UI."] =
  "Passare da Disattivato alle altre opzioni ricarica l'interfaccia."
L["Locks the enemy you attack."] = "Blocca il nemico che attacchi."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "Blocca anche l'alleato che curi in Modalità supporto. Gli incantesimi dannosi non bloccano mai automaticamente lì."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Come i tasti di scorrimento scelgono l'alleato successivo."
L["The closest players."] = "I giocatori più vicini."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Finché PNG e compagni sono esclusi, le barre nome dei compagni amici sono nascoste."
L["The closest friendly units, including NPCs and pets."] =
  "Le unità amiche più vicine, inclusi PNG e compagni."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "L'ordine del tuo gruppo o incursione. La prima pressione blocca il primo membro (Successivo) o l'ultimo (Precedente)."
L["Group order, with pets after the group."] = "Ordine del gruppo, con i compagni dopo il gruppo."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Tieni premuto per il menu giocatore"
L["Hold the Interact Key on a player for their menu."] =
  "Tieni Interagisci su un giocatore: il suo menu."
L["Shows the prompt after aiming at a player for one second."] =
  "Mostra il suggerimento dopo aver mirato un giocatore per un secondo."
L["Apply Shoulder Offset"] = "Applica offset spalla"
L["Whether the offset stays on when Mouse Look is off."] =
  "Mantiene l'offset senza visuale con mouse."
L["Shoulder Offset stays constant at all times."] =
  "L'offset spalla resta costante in ogni momento."
L["Only In Mouse Look"] = "Solo nella visuale con mouse"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "L'offset spalla torna gradualmente a 0 quando la visuale con mouse si disattiva."
L["Pull camera to target"] = "Attira la telecamera sul bersaglio"
L["Hide Blizzard focus frame"] = "Nascondi il riquadro focus di Blizzard"
L["While Locked"] = "Con bersaglio bloccato"
L["Optional extras that go with Target Lock."] = "Extra facoltativi legati al blocco bersaglio."
L["Marks the locked target's nameplate."] = "Segna la targhetta del bersaglio bloccato."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Richiede il puntamento a mirino. Disattivato mentre la protezione dal mal di movimento è attiva"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Nasconde il riquadro del focus di Blizzard. Il focus e il blocco bersaglio restano attivi."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Indicatore di blocco bersaglio"
L["Marker Position"] = "Posizione del marcatore"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Trascina l'indicatore dove vuoi che appaia sulla barra del nome del bersaglio bloccato."
L["Locked Target"] = "Bersaglio bloccato"
L["X: %d   Y: %d"] = "X: %d   Y: %d"
