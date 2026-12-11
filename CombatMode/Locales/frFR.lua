---------------------------------------------------------------------------------------
--  Locales/frFR.lua — LOCALES — French strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the frFR client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "frFR", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "frFR" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "Bienvenue dans Action Combat Mode !"
L["The configuration panel will open after you close this message."] =
  "Le panneau de configuration s'ouvrira après la fermeture de ce message."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Vous pouvez le rouvrir à tout moment avec |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Pour restaurer vos réglages précédents, utilisez le bouton |cffff5555Désinstaller|r du panneau d'options.|r"
L["Mouse Look"] = "Vue à la souris"
L["Flip Camera"] = "Inverser la caméra"
L["Swap Shoulder"] = "Changer d'épaule"
L["Reset Mouse Look"] = "Réinitialiser la vue à la souris"
L["Ally Cycle Next"] = "Cycle d'alliés : suivant"
L["Ally Cycle Previous"] = "Cycle d'alliés : précédent"
L["Toggle Focus Target"] = "Basculer la cible focalisée"
L["Cycle Focus Next"] = "Cycle de focalisation : suivant"
L["Cycle Focus Previous"] = "Cycle de focalisation : précédent"
L["Radial Menu"] = "Menu radial"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "changement de raccourci"
L["deferred %s until combat ends."] = "%s reporté jusqu'à la fin du combat."
L["failed to apply %s: %s"] = "échec de l'application de %s : %s"
L["applied deferred binding updates."] = "mises à jour de raccourcis reportées appliquées."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50%s détecté !|r Cession de la vitesse de rotation, de l'épaule et de l'inclinaison dynamique."
L["Cannot uninstall while in combat."] = "Impossible de désinstaller en combat."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "vos réglages précédents de caméra/ciblage et les raccourcis de caméra à la souris par défaut ont été restaurés, puis l'addon a été désactivé."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Tapez |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r pour ouvrir les réglages."
L["camera and targeting CVars restored."] = "CVars de caméra et de ciblage restaurées."
L["Cannot open settings while in combat."] = "Impossible d'ouvrir les réglages en combat."
L["Cannot open this editor while in combat."] = "Impossible d'ouvrir cet éditeur en combat."
L["Cannot open editor while in combat."] = "Impossible d'ouvrir l'éditeur en combat."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "impossible de modifier les CVars du ciblage par réticule en combat."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "impossible de réinitialiser les CVars du ciblage par réticule en combat."
L["MOVEANDSTEER unbind"] = "suppression du raccourci MOVEANDSTEER"
L["restore default mouse camera bindings"] =
  "restauration des raccourcis de caméra à la souris par défaut"
L["Minimum Zoom"] = "Zoom minimum"
L["ally cycle bindings"] = "raccourcis du cycle d'alliés"
L["radial menu"] = "menu radial"
L["target lock keybinding"] = "raccourci de verrouillage de cible"
L["cycle focus next keybinding"] = "raccourci du cycle de focalisation : suivant"
L["cycle focus previous keybinding"] = "raccourci du cycle de focalisation : précédent"
L["ally cycle next keybinding"] = "raccourci du cycle d'alliés : suivant"
L["ally cycle previous keybinding"] = "raccourci du cycle d'alliés : précédent"
L["radial menu keybinding"] = "raccourci du menu radial"
L["reticle interact keybinding"] = "raccourci d'interaction au réticule"
L["mouse look keybinding"] = "raccourci de la vue à la souris"
L["flip camera keybinding"] = "raccourci d'inversion de la caméra"
L["reset mouse look keybinding"] = "raccourci de réinitialisation de la vue à la souris"
L["swap shoulder keybinding"] = "raccourci de changement d'épaule"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "VUE À LA SOURIS"
L["CONTROLS"] = "COMMANDES"
L["ACTION CAMERA"] = "CAMÉRA D'ACTION"
L["VIGNETTE"] = "VIGNETTAGE"
L["MOUSE LOOK CONDITIONS"] = "CONDITIONS : VUE À LA SOURIS"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Garde Vue à la souris activé ou désactivé tant qu'une condition Lua personnalisée est vraie."
L["Force Lock Condition"] = "Condition de verrouillage forcé"
L["Force Unlock Condition"] = "Condition de déverrouillage forcé"
L["SPELL RULES"] = "RÈGLES DE SORTS"
L["MACRO COMPOSER"] = "COMPOSITEUR DE MACROS"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Choisissez des sorts à exclure du ciblage par réticule, à lancer sur le réticule ou à viser avec la roue de groupe."
L["Camera Features"] = "Fonctions de caméra"
L["Crosshair Target"] = "Cible du réticule"
L["Soft Target"] = "Cible souple"
L["Mouse Look is on"] = "La vue à la souris est active"
L["In combat"] = "En combat"
L["Talking to an NPC"] = "En discussion avec un PNJ"
L["Any checked"] = "N'importe laquelle cochée"
L["All checked"] = "Toutes celles cochées"
L["Off"] = "Désactivé"
L["Control relinquished to %s"] = "Contrôle cédé à %s"
L["Disabled while Motion Sickness Protection is on"] =
  "Désactivé tant que la protection contre le mal des transports est active"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Verrouille le curseur sur la position du réticule et dirige en bougeant la souris, sans maintenir le clic droit."
L["Mouse Look Keybind"] = "Touche de vue à la souris"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Appui : basculer. Maintien : libérer le curseur."
L["Interact Keybind"] = "Touche d'interaction"
L["Tap to interact."] = "Appuyez pour interagir."
L["Players"] = "Joueurs"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Visez un joueur pendant une seconde et le HUD d'assistance affiche une invite. Maintenez alors la touche pour ouvrir son menu contextuel."
L["NPCs and objects"] = "PNJ et objets"
L["Interacts as normal with what you chose in Interact With."] =
  "Interagit normalement avec ce que vous avez choisi dans Interagir avec."
L["Interact With"] = "Interagir avec"
L["What the Interact Key acts on."] = "Ce sur quoi agit la touche d'interaction."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Uniquement ce qui se trouve sous votre réticule. Plus précis, mais vous devez viser."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Votre cible, ou à défaut ce que le jeu choisit devant vous. Plus tolérant, sans visée précise."
L["Flip Camera Keybind"] = "Touche de retournement de caméra"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Appui : retourner la caméra. Maintien : voir derrière."
L["Fixes a stuck cursor on macOS."] = "Débloque un curseur coincé sous macOS."
L["Motion Sickness Protection"] = "Protection contre le mal des transports"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "Conserve vos réglages Blizzard de mal des transports."
L["Turn Speed"] = "Vitesse de rotation"
L["How fast the camera turns in Mouse Look."] = "Vitesse de rotation en vue à la souris."
L["Closest the camera can zoom in. 0 turns it off."] = "Zoom le plus proche permis. 0 désactive."
L["Pitch Strength"] = "Intensité d'inclinaison"
L["Shoulder Offset"] = "Décalage d'épaule"
L["Moves the camera left or right of your character."] =
  "Décale la caméra à gauche ou à droite."
L["Swap Shoulder Keybind"] = "Touche d'échange d'épaule"
L["Mirrors Shoulder Offset to the other side."] =
  "Inverse le décalage d'épaule de l'autre côté."
L["Remember Last State"] = "Mémoriser le dernier état"
L["On"] = "Activé"
L["Initial Mouse Look State"] = "État initial de Mouse Look"
L["Mouse Look's state after a loading screen."] = "État de la vue après un écran de chargement."
L["Vignette Shows When"] = "La vignette s'affiche quand"
L["Darkens the screen edges in these situations."] =
  "Assombrit les bords de l'écran dans ces situations."
L["Vignette Match"] = "Condition de la vignette"
L["One situation is enough."] = "Une seule situation suffit."
L["Every checked situation at once."] = "Toutes les situations cochées en même temps."
L["How the checked situations combine."] = "Comment les situations cochées se combinent."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Toute cible verrouillée"
L["Locked Target Only"] = "Cible verrouillée uniquement"
L["Soft Target (Blizzard)"] = "Cible souple (Blizzard)"
L["Hidden"] = "Masqué"
L["Toggle"] = "Basculer"
L["Switch Target"] = "Changer de cible"
L["A UI Reload is required when making this change. Proceed?"] =
  "Cette modification nécessite de recharger l'interface. Continuer ?"
L["Create New Macro"] = "Créer une nouvelle macro"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Écrivez une macro commençant par votre préligne de Ciblage par réticule."
L["Unavailable in combat."] = "Indisponible en combat."
L["Drag to a button on your action bars to use."] =
  "Faites-la glisser sur un bouton de vos barres d'action pour l'utiliser."
L["Right-click to edit"] = "Clic droit pour modifier"
L["+%d more in /macro"] = "+%d de plus dans /macro"
L["Reticle Targeting Macros"] = "Macros de ciblage par réticule"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Vos propres macros n'ont pas le Ciblage par réticule. Créez-les ici, puis faites-les glisser sur vos barres."
L["Reticle Targeting"] = "Ciblage par réticule"
L["Reticle Targeting Behavior"] = "Comportement du réticule"
L["RETICLE TARGETING"] = "CIBLAGE PAR RÉTICULE"
L["TARGETING EDITORS"] = "ÉDITEURS DE CIBLAGE"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Permet de cibler des unités en visant et de placer précisément les sorts au sol et les capacités de zone."
L["Aim at units to target them, instead of Tab."] = "Visez pour cibler, au lieu de la touche Tab."
L["Standard"] = "Standard"
L["Strict Crosshair"] = "Réticule strict"
L["Tab-targeting as the game normally does it."] = "Ciblage avec la touche Tab, comme dans le jeu."
L["Switching to or from Off reloads the UI."] =
  "Passer à Désactivé, ou en sortir, recharge l’interface."
L["Click Casting Only"] = "Lancement par clic uniquement"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Limite le ciblage par réticule au lancement par clic."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Activez ceci si un autre addon gère vos barres d'action ou si le ciblage par réticule cause des problèmes de compatibilité : vos raccourcis ne sont alors pas modifiés. Avec Bartender4, Dominos ou ElvUI, il s'active tout seul."
L["Start Auto Attack With Abilities"] = "Auto-attaque avec les techniques"
L["Harmful abilities also start auto attack."] = "Les techniques offensives lancent l'auto-attaque."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Utiliser une technique offensive avec une touche de ciblage au réticule lance aussi l'attaque automatique, même si la technique n'est pas encore utilisable."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Les attaques automatiques peuvent rompre un contrôle comme Assommer ou Métamorphose, et rompre le camouflage."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Visez les unités avec le réticule pour les cibler, avec une certaine marge : s’il n’y a rien dessous, le jeu peut choisir un ennemi devant vous (ciblage automatique)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Vous devez viser précisément les ennemis : aucun repli, et vos attaques ne font rien sans cible hostile."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "Les macros que vous écrivez vous-même ne reçoivent pas ce ciblage. Créez-les avec le Compositeur de macros, qui l’ajoute pour vous."
L["Your custom targeting preline is in use"] =
  "Votre préligne de ciblage personnalisée est utilisée"
L["Excluded Spells"] = "Sorts exclus"
L["Spells that ignore Reticle Targeting."] = "Sorts qui ignorent le Ciblage par réticule."
L["Cast At Crosshair"] = "Lancer au réticule"
L["Ground spells to cast at the crosshair location."] =
  "Sorts au sol à lancer à l'emplacement du réticule."
L["TARGET LOCK"] = "VERROUILLAGE DE CIBLE"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Verrouillez une cible pour éviter les changements accidentels et alternez entre les unités pour prioriser certaines d'entre elles."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Attention : le Verrouillage de cible utilise votre cible focalisée. Tout ce qui modifie votre focus le perturbera."
L["Target Lock Keybind"] = "Touche de verrouillage de cible"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Verrouille le réticule sur une seule cible."
L["Cycle Lock - Next"] = "Cycler le verrouillage – Suivant"
L["Moves Target Lock to the next nearby target."] = "Verrouille la cible proche suivante."
L["Cycle Lock - Previous"] = "Cycler le verrouillage – Précédent"
L["Moves Target Lock to the previous nearby target."] = "Verrouille la cible proche précédente."
L["Target Lock Behavior"] = "Comportement du verrouillage de cible"
L["What the Target Lock key does when you press it."] =
  "Effet de la touche de verrouillage de cible."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Verrouille votre cible ou l'unité sous le réticule. Appuyez à nouveau pour déverrouiller."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Verrouille l'unité sous le réticule en remplaçant tout verrouillage actuel. Appuyez sans rien sous le réticule pour déverrouiller. Viser l'unité déjà verrouillée conserve le verrouillage."
L["Auto Target Lock"] = "Verrouillage de cible automatique"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Attire la caméra vers votre cible verrouillée pour la garder au centre. Ne fonctionne que sur les cibles hostiles."
L["TARGETING INDICATORS"] = "INDICATEURS DE CIBLE"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Indicateurs visuels qui mettent en évidence les cibles dans le monde pour les repérer plus facilement."
L["Target Outline"] = "Contour de la cible"
L["Show an outline effect on your target."] = "Affiche un effet de contour sur votre cible."
L["Only available on Retail"] = "Disponible uniquement sur Retail"
L["Selection Circle"] = "Cercle de sélection"
L["Which target gets Blizzard's selection circle."] = "Quelle cible reçoit le cercle de Blizzard."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "Le cercle sous toute cible, ennemie ou amicale."
L["The circle only under your Target Lock."] = "Le cercle uniquement sous votre cible verrouillée."
L["Leaves it to the game."] = "Laisse le jeu décider."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "Blizzard choisit la cible souple dans un arc devant le modèle de votre personnage. Elle ne tient compte ni de la position du réticule ni du décalage d'épaule."
L["No selection circle."] = "Aucun cercle de sélection."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Réticule"
L["CROSSHAIR"] = "RÉTICULE"
L["SITUATIONAL CROSSHAIR"] = "RÉTICULE SITUATIONNEL"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Un réticule dynamique qui réagit aux cibles et aux états de combat, améliore la précision et guide le ciblage par réticule."
L["Enable Crosshair"] = "Activer le réticule"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Affiche un réticule réactif en vue à la souris."
L["Cast Feedback"] = "Retour visuel d'incantation"
L["Crosshair provides visual feedback while casting."] =
  "Le réticule fournit un retour visuel pendant l'incantation."
L["Inactive"] = "Inactif"
L["Scale"] = "Échelle"
L["Scales the size of the crosshair."] = "Modifie la taille du réticule."
L["Vertical Position"] = "Position verticale"
L["Move the crosshair up or down from screen center."] =
  "Monte ou descend le réticule depuis le centre."
L["ASSIST HUD"] = "ATH D'ASSISTANCE"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "Un ATH qui guide la rotation des sorts face aux ennemis et affiche les invites d'interaction."
L["Next-cast Suggestion"] = "Suggestion du prochain sort"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Affiche le prochain sort de la mise en évidence assistée."
L["Always"] = "Toujours"
L["Only In Combat"] = "En combat uniquement"
L["Hold"] = "Maintenir"
L["Interactable Name"] = "Nom de la cible"
L["Position"] = "Position"
L["Which side of the crosshair the HUD appears on."] =
  "De quel côté du réticule l'ATH apparaît."
L["Left"] = "Gauche"
L["Right"] = "Droite"
L["Scales the size of the HUD."] = "Modifie la taille de l'ATH."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Actions Blizzard modifiées"
L["Blizzard Actions"] = "Actions Blizzard"
L["Base"] = "Base"
L["Shift"] = "Maj"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "Effacer la cible"
L["Target Crosshair"] = "Cibler le réticule"
L["Clear Focus"] = "Effacer le focus"
L["Start Attack"] = "Lancer l'attaque"
L["Lock and Attack"] = "Verrouiller la cible et attaquer"
L["Pet Attack"] = "Attaque du familier"
L["Toggle Focus Enemy"] = "Basculer le focus (ennemi)"
L["Run MACRO"] = "Exécuter MACRO"
L["— none —"] = "— aucune —"
L["Override this click during Mouse Look."] = "Remplace ce clic pendant la vue à la souris."
L["Action"] = "Action"
L["Macro"] = "Macro"
L["Select a macro"] = "Choisir une macro"
L["No targeting"] = "Pas de ciblage"
L["Left Click"] = "Clic gauche"
L["Right Click"] = "Clic droit"
L["Shift + Left Click"] = "Maj + Clic gauche"
L["Shift + Right Click"] = "Maj + Clic droit"
L["Ctrl + Left Click"] = "Ctrl + Clic gauche"
L["Ctrl + Right Click"] = "Ctrl + Clic droit"
L["Alt + Left Click"] = "Alt + Clic gauche"
L["Alt + Right Click"] = "Alt + Clic droit"
L["Click Casting"] = "Lancer par clic"
L["CLICK CASTING"] = "LANCER PAR CLIC"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Attribue des actions de remplacement aux clics gauche et droit, actives pendant la vue à la souris."
L["Account-Wide Binds"] = "Raccourcis communs au compte"
L["Share Click Casting binds across all characters."] =
  "Partage le lancer par clic entre personnages."
L["Click Binds"] = "Raccourcis de clic"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "Base, Maj, Ctrl et Alt ont chacun leurs propres actions de clic gauche et droit."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Roues du menu radial"
L["Forever"] = "Forever"
L["Minimal"] = "Minimal"
L["Clear Slice"] = "Vider la part"
L["Add Action"] = "Ajouter une action"
L["Make First"] = "Mettre en premier"
L["Remove Action"] = "Retirer l'action"
L["A slice holds up to %d actions."] = "Une part contient jusqu'à %d actions."
L["Right-click to remove this slice."] = "Clic droit pour supprimer cette part."
L["Right-click to remove this action."] = "Clic droit pour retirer cette action."
L["Action %d of %d. Scroll to see the others."] =
  "Action %d sur %d. Utilisez la molette pour voir les autres."
L["UI Actions"] = "Actions d'interface"
L["Emotes"] = "Emotes"
L["Commands"] = "Commandes"
L["Markers"] = "Marqueurs"
L["Slice"] = "Part"
L["Choose an action"] = "Choisir une action"
L["Presets"] = "Préréglages"
L["New Wheel"] = "Nouvelle roue"
L["Wheel"] = "Roue"
L["You can have up to %d wheels."] = "Vous pouvez avoir jusqu'à %d roues."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Cela ne peut pas aller sur une roue. Utilisez un sort, un objet, un jouet, une monture ou une macro."
L["Replace %s"] = "Remplacer %s"
L["Click to replace the shown action or manage the slice."] =
  "Cliquez pour remplacer l'action affichée ou gérer la section."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Cliquez sur le + pour ajouter une autre action, ou faites glisser ici un sort, un objet, un jouet, une monture ou une macro."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Ajoute une autre action à cette section (%d sur %d utilisées). La roue ouverte, visez la section et utilisez la molette pour passer de l'une à l'autre."
L["Empty Slice"] = "Part vide"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Faites glisser ici un sort, un objet, un jouet, une monture ou une macro, ou cliquez pour définir une action. Les parts vides sont omises de la roue."
L["A wheel needs at least one slice."] = "Une roue a besoin d'au moins une part."
L["Click to rename this wheel"] = "Cliquez pour renommer cette roue"
L["Previous wheel"] = "Roue précédente"
L["Next wheel"] = "Roue suivante"
L["Click to select this wheel, drag to reorder"] =
  "Cliquez pour sélectionner cette roue, faites glisser pour réorganiser"
L["Add Slice"] = "Ajouter une part"
L["A wheel holds up to %d slices."] = "Une roue contient jusqu'à %d parts."
L["Remove Wheel"] = "Supprimer la roue"
L["Deletes this wheel and all of its slices."] = "Supprime cette roue et toutes ses parts."
L["You need at least one wheel."] = "Il faut au moins une roue."
L["Remove this wheel and all of its slices?"] = "Supprimer cette roue et toutes ses parts ?"
L["Add Wheel"] = "Ajouter une roue"
L["Pick a preset wheel or a blank one."] = "Choisissez une roue prédéfinie ou une roue vierge."
L["Add an action"] = "Ajouter une action"
L["Click a slice's + (up to %d per slice)."] =
  "Cliquez sur le + d'une section (%d maximum par section)."
L["See actions"] = "Voir les actions"
L["Scroll over the slice."] = "Utilisez la molette sur la section."
L["Replace"] = "Remplacer"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Cliquez sur la section, ou déposez-y un sort, un objet, un jouet, une monture ou une macro."
L["Reorder"] = "Réorganiser"
L["Drag a slice around the wheel."] = "Faites glisser une section autour de la roue."
L["Remove"] = "Retirer"
L["Right-click."] = "Clic droit."
L["RADIAL MENU"] = "MENU RADIAL"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Créez des roues d'accès rapide pour vos sorts, objets, macros, emotes et raccourcis d'interface."
L["Radial Menu Keybind"] = "Raccourci du menu radial"
L["Hold to open, aim, then release."] = "Maintenez pour ouvrir, visez, puis relâchez."
L["Radial Menu Style"] = "Style du menu radial"
L["Choose the appearance of the Radial Menu wheels."] =
  "Choisissez l'apparence des roues du menu radial."
L["Radial Menu Scale"] = "Échelle du menu radial"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Redimensionne le menu radial et la roue de groupe."
L["Party Wheel Spells"] = "Sorts de la roue de groupe"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Sorts bénéfiques qui ouvrent une roue de ciblage de groupe tant que leur touche est maintenue."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Si vous déverrouillez manuellement, cela reste ainsi jusqu'à ce que la condition devienne fausse puis à nouveau vraie."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Si vous verrouillez manuellement, cela reste ainsi jusqu'à ce que la condition devienne fausse puis à nouveau vraie."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "S'applique quand le sort touche l'ennemi sous votre réticule. Activé par défaut pour les spécialisations de soigneur."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "L'inclinaison dynamique incline la caméra quand vous la déplacez. Des valeurs basses l'inclinent moins et gardent votre personnage plus haut à l'écran."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "En changeant de fenêtre, le jeu peut garder votre curseur. Cette touche active puis relâche la vue à la souris pour le libérer."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Faites défiler en visant une part pour parcourir ses actions. Ailleurs, vous changez de roue."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "Aucune cible n'est choisie avant ces sorts : ils vont là où le jeu les enverrait normalement, généralement sur votre cible actuelle."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Une seule pression place le sort sur votre réticule, sans cercle de ciblage à valider. N'ajoutez que des sorts ciblant le sol."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Placez vos sorts de soutien sur cette page. En quittant le mode soutien, vous revenez à la page 1."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "Vos réglages habituels des barres de nom reviennent quand vous quittez le mode soutien."
L["Flick and release"] = "Diriger et relâcher"
L["Casts on that party member."] = "Lance le sort sur ce membre du groupe."
L["Return to center"] = "Revenir au centre"
L["Casts on yourself."] = "Lance le sort sur vous."
L["Tap"] = "Simple pression"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Lance sur votre cible amie, ou sur vous si aucune n'est sélectionnée."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Modifiez les parts de chaque roue, renommez-les et ajoutez ou supprimez des roues."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Haut"
L["Bottom"] = "Bas"
L["Ally Cycle"] = "Cycle d'alliés"
L["ALLY CYCLE"] = "CYCLE D'ALLIÉS"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Combat et soutien fluides : les sorts bénéfiques ciblent les alliés, tandis que les sorts offensifs restent dirigés vers l'ennemi visé par le réticule."
L["Ally Cycle - Next"] = "Cycle d'alliés – Suivant"
L["Target the next group member."] = "Cible le membre de groupe suivant."
L["Ally Cycle - Previous"] = "Cycle d'alliés – Précédent"
L["Target the previous group member."] = "Cible le membre de groupe précédent."
L["Your Pet"] = "Votre familier"
L["Keep Ally After Harm"] = "Garder l'allié après une attaque"
L["Re-targets your ally after a harmful spell."] = "Recible votre allié après un sort nuisible."
L["Disabled while Auto Target Lock is on"] =
  "Désactivé tant que le Verrouillage de cible automatique est actif"
L["Show Ally HUD"] = "Afficher le HUD d'allié"
L["Scales the size of the Ally HUD."] = "Ajuste la taille du HUD d'allié."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Mode soutien"
L["Support Mode Self-Cast"] = "Mode soutien : lancer sur soi"
L["support mode keybinding"] = "raccourci du mode soutien"
L["support mode self-cast keybinding"] = "raccourci de lancer sur soi du mode soutien"
L["SUPPORT MODE"] = "MODE SOUTIEN"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Un mode axé sur le soutien qui, une fois actif, fait passer votre barre d'action principale sur la page choisie dans Page de la barre de soutien. Avec Lancer par clic, les sorts bénéfiques de cette page peuvent cibler l'unité amicale sous votre réticule."
L["Support Mode Keybind"] = "Raccourci du mode soutien"
L["Self-Cast Keybind"] = "Raccourci de lancer sur soi"
L["Hold to cast helpful click-casts on yourself."] =
  "Maintenez : vos sorts bénéfiques vous visent."
L["Your target and Target Lock don't change."] =
  "Votre cible et le verrouillage de cible ne changent pas."
L["Prioritize Crosshair Target"] = "Prioriser la cible du réticule"
L["Favors the ally under your crosshair."] = "Privilégie l'allié sous votre réticule."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "L'allié sous votre réticule passe avant votre cible amicale, par exemple un choix du cycle d'alliés."
L["Your selected target comes first."] = "Votre cible sélectionnée passe en premier."
L["Tap to toggle Support Mode on or off."] = "Appuyez pour activer ou désactiver le Mode soutien."
L["Hold Support Mode Key"] = "Maintenir la touche du mode soutien"
L["Support Mode stays on only while you hold its key."] =
  "Le Mode soutien ne reste actif que tant que vous maintenez sa touche."
L["Support Mode turns on when you press the key and off when you release it."] =
  "Le Mode soutien s'active quand vous appuyez sur la touche et se désactive quand vous la relâchez."
L["Each press turns Support Mode on or off."] = "Chaque appui active ou désactive le Mode soutien."
L["Support Bar Page"] = "Page de la barre de soutien"
L["The action bar shown in Support Mode."] = "La barre d'action affichée en mode soutien."
L["Don't Swap"] = "Ne pas changer"
L["Page %d"] = "Page %d"
L["Requires Reticle Targeting"] = "Nécessite le Ciblage par réticule"
L["Support"] = "Soutien"
L["Nameplates"] = "Barres de nom"
L["Which nameplates show in Support Mode."] = "Les barres de nom affichées en mode soutien."
L["Don't Change"] = "Ne pas modifier"
L["Friendly Only"] = "Amicales uniquement"
L["Friendly and Enemy"] = "Amicales et ennemies"
L["Hide All"] = "Tout masquer"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Déverrouillage auto"
L["AUTO UNLOCK"] = "DÉVERROUILLAGE AUTO"
L["INTERACTION"] = "INTERACTION"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Choisissez le comportement de la touche d'interaction sur l'unité sous votre réticule."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Libère le curseur quand vous en avez besoin : fenêtres ouvertes, pings, discussion ou certaines montures."
L["Unlock Mounts"] = "Montures qui déverrouillent"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Tant que vous chevauchez l'une de ces montures, le curseur reste libéré."
L["Extra Windows"] = "Fenêtres supplémentaires"
L["Other windows that free your cursor while open."] =
  "D'autres fenêtres qui libèrent votre curseur tant qu'elles sont ouvertes."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Avancé"
L["SOUNDS"] = "SONS"
L["Control the sound cues used by some of the other features."] =
  "Contrôlez les signaux sonores utilisés par certaines autres fonctions."
L["Lua code that keeps Mouse Look on while true."] =
  "Code Lua qui garde la vue à la souris activée tant qu'il est vrai."
L["Lock Once"] = "Verrouiller une fois"
L["Acts only when the condition first turns true."] =
  "N'agit qu'au moment où la condition devient vraie."
L["Lua code that keeps Mouse Look off while true."] =
  "Code Lua qui garde la vue à la souris désactivée tant qu'il est vrai."
L["Unlock Once"] = "Déverrouiller une fois"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Change l'apparence du réticule tant qu'une condition Lua personnalisée est vraie."
L["Edit"] = "Modifier"
L["Situational Appearance"] = "Apparence situationnelle"
L["Crosshair textures used while that condition is true."] =
  "Textures du réticule tant que la condition est vraie."
L["Situational Condition"] = "Condition situationnelle"
L["Lua code that switches to the Situational Appearance while true."] =
  "Code Lua qui passe à l'apparence situationnelle tant qu'il est vrai."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Modifiez les CVars par défaut du ciblage par réticule et les prélignes de macro de ciblage d'Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Attention : modifier ces valeurs pourrait casser le ciblage par réticule et le verrouillage de cible."
L["Reticle Targeting CVar Editor"] = "Éditeur de CVars du ciblage par réticule"
L["Targeting Macro Prelines Editor"] = "Éditeur de prélignes de macro de ciblage"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Retour"
L["Next"] = "Suivant"
L["Finish"] = "Terminer"
L["Skip tour"] = "Passer la visite"
L["Learn more about this feature"] = "En savoir plus sur cette fonction"
L["Assist HUD"] = "HUD d'assistance"
L["Target Lock"] = "Verrouillage de cible"
L["Party Wheel"] = "Roue de groupe"
L["Set a Mouse Look key"] = "Définissez une touche de vue à la souris"
L["Set an Interact key"] = "Définissez une touche d'interaction"
L["Set a Target Lock key"] = "Définissez une touche de verrouillage de cible"
L["Set a Cycle Lock - Next key"] = "Définissez une touche Cycle de verrouillage – Suivant"
L["Set a Cycle Lock - Previous key"] =
  "Définissez une touche Cycle de verrouillage – Précédent"
L["Set a Radial Menu key"] = "Définissez une touche du menu radial"
L["Set an Ally Cycle - Next key"] = "Définissez une touche Cycle d'alliés – Suivant"
L["Set an Ally Cycle - Previous key"] = "Définissez une touche Cycle d'alliés – Précédent"
L["Set a Support Mode key"] = "Définissez une touche de Mode soutien"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Un mode axé sur le soutien qui, une fois actif, fait passer votre barre d'action principale sur la page choisie dans {Page de la barre de soutien}. Avec {Lancer par clic}, les {sorts bénéfiques} de cette page peuvent cibler l'unité amicale sous votre réticule.\n\nDéfinissez votre touche."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Activer ou désactiver le ciblage par réticule recharge l'interface."
L["Needs Reticle Targeting."] = "Nécessite le ciblage par réticule."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "Comportement des touches :\n• {Appuyez} sur la touche Mouse Look pour l'activer ou le couper\n• {Maintenez-la} pour libérer le curseur tant que vous la tenez\n• {Appuyez} sur la touche d'interaction pour interagir avec ce que vous visez\n• {Maintenez-la} sur un joueur pour ouvrir son menu"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "Les macros composées se mettent à jour d'elles-mêmes quand vous changez les options de ciblage.\n\nN'oubliez pas que les macros sont limitées à 255 caractères."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Le verrouillage de cible utilise la cible focalisée du jeu : d'autres addons ou macros qui définissent un focus peuvent donc interférer.\n• Le réticule devient un point fixe et un marqueur suit la barre de nom verrouillée ; l'engrenage à côté de {Marqueur de verrouillage} le déplace\n• Les sorts du ciblage par réticule continuent d'aller à l'unité verrouillée\n• {Verrouillage de cible automatique} verrouille de lui-même l'ennemi que vous attaquez ; {Ennemis + alliés (Mode soutien)} verrouille aussi l'allié que vous soignez dans ce mode"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "La roue affiche 8 membres par page avec portrait, santé et rôle ; faites {défiler} pour changer de page. Les membres morts, hors ligne ou hors de portée sont atténués, et ceux hors ligne ne peuvent pas être choisis.\n\nLes sorts absents de cette liste se lancent comme d'habitude. {Échap} ou un {clic droit} ferme la roue sans lancer de sort."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Déverrouiller quand} définit ce qui libère le curseur : fenêtres ouvertes, touche de signal maintenue ou saisie dans la discussion.\n\nDeux listes vous laissent ajouter les vôtres :\n• {Montures qui déverrouillent} : montures faisant office de marchand, pour que le curseur soit libre pendant que vous les utilisez\n• {Fenêtres supplémentaires} : toute autre fenêtre ; tapez son nom pour la chercher, ou utilisez le bouton d'inspection pour la trouver\n\nPour des règles entièrement personnalisées, l'onglet Avancé accepte une condition Lua."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Tant que le mode est actif, un sort bénéfique sur un bouton de lancer au clic va au premier de ceux-ci qui existe :\n• Votre allié du {Verrouillage de cible}\n• Votre cible amicale (par exemple un choix du {Cycle d'alliés})\n• L'allié sous votre réticule\n• L'allié devant vous\n\n{Prioriser la cible du réticule} place l'allié du réticule avant votre cible amicale. Sans allié, le réglage d'auto-lancer du jeu décide si le sort vous touche.\n\nLes sorts offensifs continuent de viser les ennemis, et {Barres de nom} choisit les barres de nom affichées. Tout fonctionne en combat."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "Le ciblage par réticule ne choisit que des {ennemis}. Les sorts bénéfiques gardent votre cible amicale ; utilisez donc le {Cycle d'alliés}, le {Mode soutien} ou la {Roue de groupe} pour atteindre vos alliés.\n\nBon à savoir :\n• Les sorts sur des boutons de macro ont besoin d'une macro du {Compositeur de macros} ci-dessous\n• Les sorts de {Sorts exclus} ignorent la logique de ciblage\n• {Verrouillage de cible automatique}, dans l'onglet Verrouillage de cible, verrouille l'ennemi que vous attaquez pour que le réticule cesse de changer"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Normalement, un sort ciblant le sol lancé via le ciblage par réticule désactive temporairement la vue à la souris pour que vous le placiez manuellement. Les sorts de cette liste sont lancés automatiquement au sol, à l'emplacement de votre réticule.\n\n{Blizzard}, {Bond héroïque} ou {Mort et décomposition} en sont des exemples typiques. Si un sort ciblant le sol désactive encore Mouse Look pour que vous le placiez, ajoutez-le ici."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Les raccourcis ne fonctionnent que lorsque la vue à la souris est active. Avec le ciblage par réticule, un sort assigné cible d'abord l'ennemi sous le réticule, et les sorts bénéfiques gardent votre cible amicale.\n\n{Raccourcis communs au compte} partage un seul jeu de raccourcis entre tous vos personnages."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "Chaque roue contient jusqu'à {8 sections} de {5 actions} au plus, et vous pouvez garder jusqu'à {5 roues}. Dans l'éditeur ci-dessous :\n• Cliquez sur son {+} pour ajouter une autre action\n• {Cliquez} sur la section pour choisir un raccourci ou une emote qui remplace l'action affichée\n• {Déposez} un sort, un objet, une monture ou une macro dessus pour l'ajouter\n• {Utilisez la molette} dessus pour voir ses autres actions\n• {Clic droit} pour retirer l'action affichée ou la section\n• Faites-la glisser pour la déplacer\n\n{Échap} ou {clic droit} roue ouverte annule sans rien utiliser."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Verrouillez votre curseur au centre de l'écran et dirigez-vous en bougeant la souris, sans maintenir le clic droit.\n\nDéfinissez une {touche pour l'activer} et {une pour interagir} avec ce que vous visez."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Un réticule réactif et entièrement personnalisable qui s'adapte à votre cible et à l'état de combat."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Visez un ennemi et le HUD à côté de votre réticule suggère votre {prochain sort} et affiche sa touche.\n\nVisez quelque chose avec quoi interagir et il affiche son {nom} et votre {touche d'interaction}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Ciblez les ennemis simplement en les visant et lancez sorts au sol et capacités de zone exactement là où pointe votre réticule, sans ciblage par tabulation."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Sorts au sol qui doivent être lancés à l'emplacement du réticule.\n\nSaisissez un {nom ou ID de sort} pour l'ajouter."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "Les boutons d'action qui sont des macros ne peuvent pas hériter seuls du ciblage par réticule.\n\nAppuyez sur {+} pour ouvrir le {Compositeur de macros}, écrivez-y votre macro et la logique de ciblage sera ajoutée pour vous.\n\nFaites-la ensuite glisser depuis cette liste vers vos barres d'action ; {clic droit} sur une icône pour la modifier."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Verrouillez une cible d'une pression pour que le réticule cesse de changer. Une fois verrouillé, les touches de cycle passent aux ennemis proches, ou aux alliés proches en mode soutien.\n\n{Comportement du verrouillage de cible} décide si une nouvelle pression déverrouille ({Basculer}) ou déplace le verrou sur ce qui est sous le réticule ({Changer de cible}).\n\nDéfinissez vos touches."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Transformez vos clics de souris en actions pendant la vue à la souris, par exemple lancer les sorts de votre barre d'action avec {clic gauche et droit}.\n\nChoisissez ce que fait chaque clic, avec ou sans {touche de modification}."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Une roue de vos {sorts, objets, macros et raccourcis} utilisable en combat.\n\nMaintenez sa touche, déplacez la souris vers une part et relâchez pour l'utiliser.\n\n{Faites défiler} pour parcourir les actions de la part visée ou pour passer d'une roue à l'autre."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Maintenez la touche d'un {sort bénéfique} listé ici pour ouvrir une roue de vos membres de groupe. Déplacez-vous vers l'un d'eux et relâchez pour lancer le sort sur lui, ou revenez au {centre} pour le lancer sur vous.\n\n{Appuyez brièvement} sur la touche pour lancer sur votre cible amie, ou sur vous-même si vous n'en avez pas.\n\nSaisissez un {nom ou ID de sort} pour l'ajouter."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Parcourez les membres du groupe en vue à la souris pour que les {sorts bénéfiques} aillent à l'allié tandis que les {sorts offensifs} continuent de frapper votre ennemi.\n\nLe {HUD d'allié} indique qui est sélectionné.\n\nDéfinissez vos touches de cycle."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "La vue à la souris se met en pause quand vous ouvrez {les sacs, la carte ou d'autres fenêtres}, puis reprend.\n\nAjoutez des {montures ou fenêtres supplémentaires} qui doivent aussi la mettre en pause."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Nouveautés"
L["See what's new in this version"] = "Découvrez les nouveautés de cette version"
L["Link"] = "lien"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Copiez le lien vers %s (Ctrl+C), puis collez-le dans votre navigateur."
L["Character-specific option."] = "Option propre au personnage."
L["ON"] = "OUI"
L["OFF"] = "NON"
L["Are you sure?"] = "Êtes-vous sûr ?"
L["> Press key (ESC clears) <"] = "> Appuyez sur une touche (Échap efface) <"
L["WoW API Documentation"] = "Documentation de l'API WoW"
L["Pick a frame on screen"] = "Choisir un cadre à l'écran"
L["Pick a frame"] = "Choisir un cadre"
L["Silence Alerts"] = "Désactiver les alertes"
L["Debug Mode"] = "Mode débogage"
L["Reset to Defaults"] = "Rétablir les valeurs par défaut"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "Rétablir tous les réglages d'Action Combat Mode et recharger ?"
L["Uninstall"] = "Désinstaller"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "Désinstaller Action Combat Mode ?\n\nCela rétablira vos anciens réglages de caméra et de ciblage, désactivera l'addon et rechargera l'interface."
L["View the changelog"] = "Voir le journal des modifications"
L["Run the setup wizard again?"] = "Relancer l'assistant de configuration ?"
L["Run the setup wizard"] = "Lancer l'assistant de configuration"
L["GitHub Repository"] = "Dépôt GitHub"
L["Discord Server"] = "Serveur Discord"
L["%s · Section"] = "%s · Section"
L["Sidebar"] = "Barre latérale"
L["Search options..."] = "Rechercher des options..."
L["No matching options"] = "Aucune option correspondante"
L["Section"] = "Section"
L["Tab"] = "Onglet"
L["Color"] = "Couleur"
L["All Ranks"] = "Tous les rangs"
L["Type spell name or ID…"] = "Saisissez le nom ou l'ID du sort…"
L["Type mount name or spell ID…"] = "Saisissez le nom de la monture ou l'ID du sort…"
L["Type a frame name…"] = "Saisissez un nom de cadre…"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Addon"
L["open"] = "ouvert"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Cliquez sur un cadre pour l'ajouter à la liste. Clic droit ou Échap pour annuler."
L["Line %d: %s"] = "Ligne %d : %s"
L["Unknown API: %s - did you mean %s?"] = "API inconnue : %s – vouliez-vous dire %s ?"
L["Unknown API: %s"] = "API inconnue : %s"
L["%s (+%d more)"] = "%s (+%d de plus)"
L["Version: %s"] = "Version : %s"
L["Use the button below to open Action Combat Mode options."] =
  "Utilisez le bouton ci-dessous pour ouvrir les options d'Action Combat Mode."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "Vous pouvez aussi saisir |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r dans le chat."
L["Open Options"] = "Ouvrir les options"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d caractères"
L["%s (over the macro limit)"] = "%s (au-dessus de la limite de la macro)"
L["Auto Target Lock: %s"] = "Verrouillage de cible automatique : %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "Le réticule strict ajoute %d caractères à vos lignes."
L["Preline: No Auto Lock"] = "Préligne : sans verrouillage auto"
L["Preline: Auto Lock"] = "Préligne : verrouillage auto"
L["Macro Composer"] = "Compositeur de macros"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "La préligne de ciblage correspondant à vos réglages actuels de ciblage par réticule est ajoutée automatiquement avant vos lignes, comme partie surlignée de la macro. Pour la modifier, utilisez l'éditeur de prélignes dans %s."
L["Macro Name"] = "Nom de la macro"
L["Enter a macro name"] = "Saisissez un nom de macro"
L["Saved to your general macros."] = "Enregistrée dans vos macros générales."
L["Saved to your character macros."] = "Enregistrée dans les macros de votre personnage."
L["Macro Text"] = "Texte de la macro"
L["Delete Macro"] = "Supprimer la macro"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "Supprimer cette macro ? Tout bouton de barre d'action qui l'utilise sera vidé."
L["Save Macro"] = "Enregistrer la macro"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "La préligne doit faire %d caractères ou moins (de la place pour /click sous la limite de 255 de la macro)."
L["Inactive — Auto Target Lock is OFF"] =
  "Inactif — Le verrouillage de cible automatique est DÉSACTIVÉ"
L["Inactive — Auto Target Lock is ON"] =
  "Inactif — Le verrouillage de cible automatique est ACTIVÉ"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Personnalisez les prélignes de ciblage injectées avant chaque capacité lorsque le ciblage par réticule est activé.\n\n• Seule la préligne correspondant à vos réglages actuels %s est active.\n• Maximum de %s caractères par préligne — les macros SecureActionButton sont limitées à %s ; le reste est réservé à la ligne finale %s."
L["Use %s to reload and pick up edits."] =
  "Utilisez %s pour recharger et appliquer les modifications."
L["Apply Changes"] = "Appliquer les modifications"
L["Hostile"] = "Hostile"
L["NPC"] = "PNJ"
L["Player"] = "Joueur"
L["Object"] = "Objet"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Sélectionnez un onglet pour personnaliser la couleur et l'opacité du réticule selon le type d'unité ciblé.\n\n• Les animations de %s et de %s utilisent la couleur Hostile.\n• Les états inactifs du réticule utilisent le style Base."
L["Reset to Default"] = "Rétablir par défaut"
L["Reset All Colors"] = "Réinitialiser toutes les couleurs"
L["Show the inactive crosshair"] = "Afficher le réticule inactif"
L["Show the active crosshair"] = "Afficher le réticule actif"
L["Show the mounted crosshair"] = "Afficher le réticule en monture"
L["Show the disabled crosshair"] = "Afficher le réticule désactivé"
L["Hide the inactive crosshair"] = "Masquer le réticule inactif"
L["Hide the active crosshair"] = "Masquer le réticule actif"
L["Hide the mounted crosshair"] = "Masquer le réticule en monture"
L["Hide the disabled crosshair"] = "Masquer le réticule désactivé"
L["Nothing is drawn while you are not aiming at anything."] =
  "Rien n'est affiché tant que vous ne visez rien."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "Rien n'est affiché tant que vous visez une unité ou un objet."
L["Nothing is drawn while you are mounted."] = "Rien n'est affiché lorsque vous êtes en monture."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "Rien n'est affiché tant que le verrouillage de cible retient le réticule."
L["Not aiming at anything"] = "Ne vise rien"
L["Aiming at a unit or object"] = "Vise une unité ou un objet"
L["While you are mounted"] = "Lorsque vous êtes en monture"
L["While Target Lock holds"] = "Tant que le verrouillage de cible est actif"
L["SUPPORT"] = "SOUTIEN"
L["Use a Support Mode crosshair"] = "Utiliser un réticule pour le Mode soutien"
L["Use the normal crosshair in Support Mode"] = "Utiliser le réticule normal en Mode soutien"
L["Support Mode keeps your Inactive and Active textures."] =
  "Le Mode soutien conserve vos textures Inactif et Actif."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Tant que le Mode soutien est activé, à la place d'Inactif et Actif"
L["Brings back the texture you had before hiding it."] =
  "Rétablit la texture que vous aviez avant de la masquer."
L["Crosshair Appearance"] = "Apparence du réticule"
L["Reaction Colors"] = "Couleurs de réaction"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Sélectionnez un état, puis choisissez une texture ci-dessous, ou appliquez un préréglage pour un rendu soigné."
L["INACTIVE"] = "INACTIF"
L["ACTIVE"] = "ACTIF"
L["MOUNTED"] = "EN MONTURE"
L["DISABLED"] = "DÉSACTIVÉ"
L["PRESETS"] = "PRÉRÉGLAGES"
L["ALL TEXTURES"] = "TOUTES LES TEXTURES"
L["Action Combat Mode (Reticle CVar Editor)"] =
  "Action Combat Mode (éditeur de CVars du réticule)"
L["External change (CVAR_UPDATE)"] = "Modification externe (CVAR_UPDATE)"
L["Description"] = "Description"
L["Value"] = "Valeur"
L["Default Value:"] = "Valeur par défaut :"
L["Last Modified By:"] = "Dernière modification par :"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Double-cliquez sur une ligne pour la modifier. Les remplacements s'appliquent à tout le compte et remplacent les valeurs par défaut de CombatMode."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Personnage"
L["Spellbook"] = "Grimoire"
L["Legacy"] = "Héritage"
L["Talents & Spellbook"] = "Talents et grimoire"
L["Talents"] = "Talents"
L["World Map"] = "Carte du monde"
L["All Bags"] = "Tous les sacs"
L["Professions"] = "Métiers"
L["Achievements"] = "Hauts faits"
L["Quest Log"] = "Journal de quêtes"
L["Guild & Communities"] = "Guilde et communautés"
L["Group Finder"] = "Recherche de groupe"
L["Collections"] = "Collections"
L["Housing Dashboard"] = "Tableau de bord du logement"
L["Adventure Guide"] = "Guide de l'aventure"
L["Calendar"] = "Calendrier"
L["Friends & Social"] = "Amis et social"
L["ACM Options"] = "Options d'ACM"
L["Wave"] = "Saluer"
L["Dance"] = "Danser"
L["Cheer"] = "Acclamer"
L["Bow"] = "Saluer d'une révérence"
L["Salute"] = "Salut militaire"
L["Laugh"] = "Rire"
L["Flex"] = "Bomber le torse"
L["Roar"] = "Rugir"
L["Thank"] = "Remercier"
L["Clap"] = "Applaudir"
L["Point"] = "Pointer"
L["Cry"] = "Pleurer"
L["Sit"] = "S'asseoir"
L["Kneel"] = "S'agenouiller"
L["Reputation"] = "Réputation"
L["Currency"] = "Monnaie"
L["Mount Journal"] = "Journal des montures"
L["Pet Journal"] = "Journal des mascottes"
L["Toy Box"] = "Coffre à jouets"
L["Macros"] = "Macros"
L["Hello"] = "Bonjour"
L["Bye"] = "Au revoir"
L["Applaud"] = "Applaudir fort"
L["Shrug"] = "Hausser les épaules"
L["Yes"] = "Oui"
L["No"] = "Non"
L["Kiss"] = "Embrasser"
L["Flirt"] = "Flirter"
L["Rude"] = "Grossier"
L["Ready"] = "Prêt"
L["Victory"] = "Victoire"
L["Ready Check"] = "Appel de préparation"
L["Roll (1-100)"] = "Jet de dés (1-100)"
L["Reload UI"] = "Recharger l'interface"
L["Leave Party"] = "Quitter le groupe"
L["Reset Instances"] = "Réinitialiser les instances"
L["Pull Countdown (10s)"] = "Compte à rebours de pull (10 s)"
L["Role Check"] = "Vérification des rôles"
L["Convert to Raid"] = "Convertir en raid"
L["Summon Random Mount"] = "Invoquer une monture aléatoire"
L["Take Screenshot"] = "Capture d'écran"
L["Sheathe / Unsheathe Weapons"] = "Rengainer / dégainer les armes"
L["Loot Spec: Current Spec"] = "Butin : spécialisation actuelle"
L["Invite Target"] = "Inviter la cible"
L["Focus Target"] = "Définir le focus"
L["Cancel Form"] = "Annuler la forme"
L["Follow Target"] = "Suivre la cible"
L["Duel Target"] = "Défier en duel"
L["Inspect Target"] = "Inspecter la cible"
L["Toggle AFK"] = "Basculer AFK"
L["Toggle Do Not Disturb"] = "Basculer Ne pas déranger"
L["Camp (Log Out)"] = "Camper (se déconnecter)"
L["Dismount"] = "Descendre de monture"
L["Leave Vehicle"] = "Quitter le véhicule"
L["Mark Target: %s"] = "Marquer la cible : %s"
L["Clear Target Mark"] = "Retirer la marque de la cible"
L["World Marker: %s"] = "Marqueur au sol : %s"
L["Clear World Markers"] = "Retirer les marqueurs au sol"
L["Interface"] = "Interface"
L["Misc"] = "Divers"
L["Wheel %d"] = "Roue %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "Votre liste de macros de personnage est pleine."
L["Your general macro list is full."] = "Votre liste de macros générales est pleine."
L["Cannot delete a macro while in combat."] = "Impossible de supprimer une macro en combat."
L["Cannot save a macro while in combat."] = "Impossible d'enregistrer une macro en combat."
L["Enter a macro name."] = "Saisissez un nom de macro."
L["Macro names are limited to %d characters."] =
  "Les noms de macro sont limités à %d caractères."
L["Enter the macro text to run after the targeting preline."] =
  "Saisissez le texte de la macro à exécuter après la préligne de ciblage."
L["Macro is %d characters over the %d limit."] =
  "La macro dépasse de %d caractères la limite de %d."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "La macro « %s » ne tient plus avec la préligne actuelle ; modifiez-la depuis les macros de ciblage par réticule."
L["Click to print URL to chat"] = "Cliquez pour afficher l'URL dans le chat"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Jouer des sons pour"
L["Yourself"] = "Vous-même"
L["Other Players' Pets"] = "Familiers des autres joueurs"
L["Cycle Through"] = "Cycler sur"
L["UI panels open"] = "Panneaux d'interface ouverts"
L["Ping key held"] = "Touche de ping maintenue"
L["Typing in chat"] = "Pendant la saisie dans le chat"
L["Unlock When"] = "Déverrouiller quand"
L["Interaction Prompts"] = "Indications d'interaction"
L["Always shown"] = "Toujours affichées"
L["Hidden, hold %s to show"] = "Masquées, maintenez %s pour afficher"
L["Close windows when toggled on"] = "Fermer les fenêtres à l'activation"
L["Sheath weapons"] = "Rengainer les armes"
L["Pulse cursor when toggled off"] = "Faire pulser le curseur à la désactivation"
L["When Mouse Look Toggles"] = "Au basculement de la vue à la souris"
L["Tooltips In Mouse Look"] = "Infobulles en vue à la souris"
L["Tooltip visibility while in Mouse Look."] = "Visibilité des infobulles en vue à la souris."
L["Enemies"] = "Ennemis"
L["Enemies + allies (Support Mode)"] = "Ennemis + alliés (Mode soutien)"
L["Nearest players"] = "Joueurs les plus proches"
L["Nearest, including NPCs and pets"] = "Les plus proches, PNJ et familiers compris"
L["Group order"] = "Ordre du groupe"
L["Group order, including pets"] = "Ordre du groupe, familiers compris"
L["Cycle Lock Order"] = "Ordre du cycle de verrouillage"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Il n'apparaît que lorsque Mouse Look est actif, et sa couleur suit ce que vous visez. {Retour visuel d'incantation} le fait réagir quand vous lancez un sort.\n\nL'engrenage à côté de {Activer le réticule} change ses textures et les {Couleurs de réaction}.\n\nQuand le verrouillage de cible est actif, il devient un point fixe, et le mode soutien utilise sa propre texture."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Visez un joueur pendant une seconde et les {Indications d'interaction} l'affichent ; maintenez Interagir pour ouvrir son menu.\n\nTant que {PNJ} et {Objets} y sont tous deux cochés, les icônes d'interaction de Blizzard sont masquées, pour ne pas les voir en double."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "Le cycle ignore les membres hors ligne et ceux d'une autre zone.\n• {Cycler sur} ajoute vous-même et les familiers au cycle\n• {Garder l'allié après une attaque} conserve l'allié après un sort offensif\n• {HUD d'allié} affiche aussi la santé et le rôle\n\nEn Mode soutien, l'allié choisi est prioritaire sur celui sous votre réticule, sauf si {Prioriser la cible du réticule} est activé."

-- Distance sliders.
L["Distance"] = "Distance"
L["Distance between the HUD and the crosshair."] = "Distance entre l'ATH et le réticule."
L["Distance between the Ally HUD and the crosshair."] =
  "Distance entre le HUD d'allié et le réticule."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "Choisissez quelles fonctions jouent un son."
L["Turning Mouse Look on and off."] = "Activation et désactivation de la vue à la souris."
L["Setting, clearing and cycling a Target Lock."] =
  "Pose, retrait et changement d'un verrouillage de cible."
L["Aiming and picking on Radial Menu wheels."] = "Viser et choisir sur les roues du menu radial."
L["Ally Cycle moving to another ally."] = "Le cycle d'alliés passe à un autre allié."
L["Who else Ally Cycle can stop on besides your group."] =
  "Qui d'autre le cycle peut choisir hors du groupe."
L["Includes you in the cycle."] = "Vous inclut dans le cycle."
L["Includes your own pet, after the group."] = "Inclut votre propre familier, après le groupe."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Inclut les familiers de tous les autres membres de votre groupe ou raid, après le groupe."
L["Shows a unit frame for the selected group member."] =
  "Affiche un cadre pour le membre sélectionné."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Position du HUD d'allié par rapport au réticule."
L["Shows a prompt when you aim at something interactable."] =
  "Affiche une invite en visant un élément interactif."
L["NPCs"] = "PNJ"
L["Objects"] = "Objets"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Affiche l'invite pour les marchands, donneurs de quêtes, cadavres et autres créatures."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Affiche l'invite pour les herbes, minerais, coffres, boîtes aux lettres et autres objets."
L["Release the cursor automatically in these situations."] =
  "Libère automatiquement le curseur dans ces situations."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Libère le curseur tant qu'une fenêtre du jeu est ouverte et reprend la vue à la souris à sa fermeture."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Libère le curseur tant qu'une touche de ping est maintenue, pour viser un ping librement."
L["Releases the cursor while you type in chat."] =
  "Libère le curseur pendant la saisie dans le chat."
L["How much the camera tilts. 0 keeps it level."] =
  "L'inclinaison de la caméra. 0 la garde à niveau."
L["Extra actions when Mouse Look turns on or off."] =
  "Actions à l'activation ou l'arrêt de la vue."
L["Closes every open window when Mouse Look turns on."] =
  "Ferme toutes les fenêtres ouvertes à l'activation de la vue à la souris."
L["Sheaths your weapons together with Mouse Look."] =
  "Rengaine vos armes en même temps que la vue à la souris."
L["Flashes the cursor when Mouse Look turns off."] =
  "Fait clignoter le curseur à la désactivation de la vue à la souris."
L["Locks targets you attack or heal."] = "Verrouille les cibles attaquées ou soignées."
L["Target Lock only engages when you press its key."] =
  "Le verrouillage de cible ne s'active que lorsque vous appuyez sur sa touche."
L["Switching between Off and the other options reloads the UI."] =
  "Passer de Désactivé aux autres options recharge l'interface."
L["Locks the enemy you attack."] = "Verrouille l'ennemi que vous attaquez."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "Verrouille aussi l'allié que vous soignez en Mode soutien. Les sorts offensifs n'y verrouillent jamais automatiquement."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Comment les touches de cycle choisissent l'allié suivant."
L["The closest players."] = "Les joueurs les plus proches."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Tant que PNJ et familiers sont exclus, les barres de nom des familiers amicaux sont masquées."
L["The closest friendly units, including NPCs and pets."] =
  "Les unités amicales les plus proches, PNJ et familiers compris."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "L'ordre de votre groupe ou raid. La première pression verrouille le premier membre (Suivant) ou le dernier (Précédent)."
L["Group order, with pets after the group."] =
  "Ordre du groupe, avec les familiers après le groupe."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Maintenir pour le menu joueur"
L["Hold the Interact Key on a player for their menu."] =
  "Maintenez Interagir sur un joueur : son menu."
L["Shows the prompt after aiming at a player for one second."] =
  "Affiche l'indication après avoir visé un joueur pendant une seconde."
L["Apply Shoulder Offset"] = "Appliquer le décalage d'épaule"
L["Whether the offset stays on when Mouse Look is off."] =
  "Garde le décalage hors de la vue à la souris."
L["Shoulder Offset stays constant at all times."] =
  "Le décalage d'épaule reste constant en permanence."
L["Only In Mouse Look"] = "Uniquement en vue à la souris"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "Le décalage d'épaule revient progressivement à 0 à la désactivation de la vue à la souris."
L["Pull camera to target"] = "Attirer la caméra vers la cible"
L["Hide Blizzard focus frame"] = "Masquer le cadre de focalisation Blizzard"
L["While Locked"] = "Pendant le verrouillage"
L["Optional extras that go with Target Lock."] =
  "Extras facultatifs liés au verrouillage de cible."
L["Marks the locked target's nameplate."] = "Marque la barre de nom de la cible verrouillée."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Nécessite le ciblage par réticule. Désactivé tant que la protection contre le mal des transports est active"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Masque le cadre de focalisation de Blizzard. Votre focalisation et le verrouillage de cible sont conservés."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Marqueur de verrouillage"
L["Marker Position"] = "Position du marqueur"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Faites glisser le marqueur là où vous voulez le voir sur la barre d'info de votre cible verrouillée."
L["Locked Target"] = "Cible verrouillée"
L["X: %d   Y: %d"] = "X : %d   Y : %d"
