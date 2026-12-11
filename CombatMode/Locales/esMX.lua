---------------------------------------------------------------------------------------
--  Locales/esMX.lua — LOCALES — Spanish (Mexico) strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the esMX client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "esMX", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "esMX" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "¡Bienvenido a Action Combat Mode!"
L["The configuration panel will open after you close this message."] =
  "El panel de configuración se abrirá cuando cierres este mensaje."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Puedes volver a abrirlo en cualquier momento con |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Para restaurar tu configuración anterior, usa el botón |cffff5555Desinstalar|r del panel de opciones.|r"
L["Mouse Look"] = "Vista con mouse"
L["Flip Camera"] = "Invertir cámara"
L["Swap Shoulder"] = "Cambiar hombro"
L["Reset Mouse Look"] = "Restablecer vista con mouse"
L["Ally Cycle Next"] = "Ciclo de aliados: siguiente"
L["Ally Cycle Previous"] = "Ciclo de aliados: anterior"
L["Toggle Focus Target"] = "Alternar objetivo de foco"
L["Cycle Focus Next"] = "Ciclo de foco: siguiente"
L["Cycle Focus Previous"] = "Ciclo de foco: anterior"
L["Radial Menu"] = "Menú radial"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "cambio de asignación de teclas"
L["deferred %s until combat ends."] = "%s aplazado hasta que termine el combate."
L["failed to apply %s: %s"] = "no se pudo aplicar %s: %s"
L["applied deferred binding updates."] = "se aplicaron las asignaciones de teclas aplazadas."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50¡%s detectado!|r Se le cede la velocidad de giro, el hombro y la inclinación dinámica."
L["Cannot uninstall while in combat."] = "No se puede desinstalar en combate."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "se restauró tu configuración anterior de cámara y selección de objetivo y las asignaciones predeterminadas de la cámara con mouse; el addon se desactivó."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Escribe |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r para abrir la configuración."
L["camera and targeting CVars restored."] =
  "se restauraron las CVars de cámara y selección de objetivo."
L["Cannot open settings while in combat."] = "No se puede abrir la configuración en combate."
L["Cannot open this editor while in combat."] = "No se puede abrir este editor en combate."
L["Cannot open editor while in combat."] = "No se puede abrir el editor en combate."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "no se pueden editar las CVars de la selección de objetivo con retícula en combate."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "no se pueden restablecer las CVars de la selección de objetivo con retícula en combate."
L["MOVEANDSTEER unbind"] = "desasignar MOVEANDSTEER"
L["restore default mouse camera bindings"] =
  "restaurar las asignaciones predeterminadas de la cámara con mouse"
L["Minimum Zoom"] = "Zoom mínimo"
L["ally cycle bindings"] = "asignaciones del ciclo de aliados"
L["radial menu"] = "menú radial"
L["target lock keybinding"] = "asignación de fijar objetivo"
L["cycle focus next keybinding"] = "asignación de ciclo de foco: siguiente"
L["cycle focus previous keybinding"] = "asignación de ciclo de foco: anterior"
L["ally cycle next keybinding"] = "asignación de ciclo de aliados: siguiente"
L["ally cycle previous keybinding"] = "asignación de ciclo de aliados: anterior"
L["radial menu keybinding"] = "asignación del menú radial"
L["reticle interact keybinding"] = "asignación de interacción con retícula"
L["mouse look keybinding"] = "asignación de vista con mouse"
L["flip camera keybinding"] = "asignación de invertir cámara"
L["reset mouse look keybinding"] = "asignación de restablecer vista con mouse"
L["swap shoulder keybinding"] = "asignación de cambiar hombro"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "VISTA CON MOUSE"
L["CONTROLS"] = "CONTROLES"
L["ACTION CAMERA"] = "CÁMARA DE ACCIÓN"
L["VIGNETTE"] = "VIÑETA"
L["MOUSE LOOK CONDITIONS"] = "CONDICIONES DE VISTA CON RATÓN"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Mantiene Vista con mouse activado o desactivado mientras una condición Lua personalizada sea verdadera."
L["Force Lock Condition"] = "Condición de bloqueo forzado"
L["Force Unlock Condition"] = "Condición de desbloqueo forzado"
L["SPELL RULES"] = "REGLAS DE HECHIZOS"
L["MACRO COMPOSER"] = "COMPOSITOR DE MACROS"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Elige hechizos para excluir de la selección por retícula, lanzar en la mira o apuntar con la rueda de grupo."
L["Camera Features"] = "Funciones de cámara"
L["Crosshair Target"] = "Objetivo de la mira"
L["Soft Target"] = "Objetivo flexible"
L["Mouse Look is on"] = "La vista con mouse está activa"
L["In combat"] = "En combate"
L["Talking to an NPC"] = "Hablando con un PNJ"
L["Any checked"] = "Cualquiera marcada"
L["All checked"] = "Todas las marcadas"
L["Off"] = "Desactivado"
L["Control relinquished to %s"] = "Control cedido a %s"
L["Disabled while Motion Sickness Protection is on"] =
  "Desactivado mientras la protección contra el mareo esté activada"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Fija el cursor en la posición de la mira y dirige moviendo el mouse sin mantener el clic derecho."
L["Mouse Look Keybind"] = "Tecla de vista con mouse"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Toca para alternar, mantén para el cursor."
L["Interact Keybind"] = "Tecla de interacción"
L["Tap to interact."] = "Presiona para interactuar."
L["Players"] = "Jugadores"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Apunta a un jugador durante un segundo y el HUD de asistencia mostrará un aviso. Mantén entonces la tecla para abrir su menú contextual."
L["NPCs and objects"] = "PNJ y objetos"
L["Interacts as normal with what you chose in Interact With."] =
  "Interactúa con normalidad con lo que elegiste en Interactuar con."
L["Interact With"] = "Interactuar con"
L["What the Interact Key acts on."] = "Sobre qué actúa la tecla de interacción."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Solo lo que está justo bajo la mira. Más preciso, pero tienes que apuntar."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Tu objetivo o, si no tienes, lo que el juego elija frente a ti. Más permisivo, sin necesidad de apuntar con precisión."
L["Flip Camera Keybind"] = "Tecla de girar cámara"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Presiona para girar la cámara o mantén para mirar atrás."
L["Fixes a stuck cursor on macOS."] = "Arregla un cursor atascado en macOS."
L["Motion Sickness Protection"] = "Protección contra el mareo"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "No cambia los ajustes de mareo por movimiento de Blizzard."
L["Turn Speed"] = "Velocidad de giro"
L["How fast the camera turns in Mouse Look."] = "Velocidad de giro en la vista con mouse."
L["Closest the camera can zoom in. 0 turns it off."] =
  "Zoom más cercano permitido. 0 lo desactiva."
L["Pitch Strength"] = "Intensidad de inclinación"
L["Shoulder Offset"] = "Desplazamiento de hombro"
L["Moves the camera left or right of your character."] = "Mueve la cámara a un lado del personaje."
L["Swap Shoulder Keybind"] = "Tecla de cambio de hombro"
L["Mirrors Shoulder Offset to the other side."] = "Pasa el desplazamiento de hombro al otro lado."
L["Remember Last State"] = "Recordar último estado"
L["On"] = "Activado"
L["Initial Mouse Look State"] = "Estado inicial de Mouse Look"
L["Mouse Look's state after a loading screen."] = "Estado de la vista tras una pantalla de carga."
L["Vignette Shows When"] = "La viñeta se muestra cuando"
L["Darkens the screen edges in these situations."] =
  "Oscurece los bordes de la pantalla en estas situaciones."
L["Vignette Match"] = "Coincidencia de viñeta"
L["One situation is enough."] = "Basta una situación."
L["Every checked situation at once."] = "Todas las situaciones marcadas a la vez."
L["How the checked situations combine."] = "Cómo se combinan las situaciones marcadas."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Cualquier objetivo fijo"
L["Locked Target Only"] = "Solo objetivo fijado"
L["Soft Target (Blizzard)"] = "Objetivo suave (Blizzard)"
L["Hidden"] = "Oculto"
L["Toggle"] = "Alternar"
L["Switch Target"] = "Cambiar objetivo"
L["A UI Reload is required when making this change. Proceed?"] =
  "Este cambio requiere recargar la interfaz. ¿Continuar?"
L["Create New Macro"] = "Crear macro nueva"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Escribe una macro que empiece con tu prelínea de Selección por retícula."
L["Unavailable in combat."] = "No disponible en combate."
L["Drag to a button on your action bars to use."] =
  "Arrástrala a un botón de tus barras de acción para usarla."
L["Right-click to edit"] = "Clic derecho para editar"
L["+%d more in /macro"] = "+%d más en /macro"
L["Reticle Targeting Macros"] = "Macros de selección por retícula"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Tus propias macros no reciben Selección por retícula. Créalas aquí y luego arrástralas a tus barras."
L["Reticle Targeting"] = "Selección por retícula"
L["Reticle Targeting Behavior"] = "Comportamiento de la retícula"
L["RETICLE TARGETING"] = "SELECCIÓN POR RETÍCULA"
L["TARGETING EDITORS"] = "EDITORES DE SELECCIÓN"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Permite seleccionar unidades apuntando y colocar con precisión hechizos de suelo y habilidades de área."
L["Aim at units to target them, instead of Tab."] = "Apunta para elegir objetivos, sin tabulador."
L["Standard"] = "Estándar"
L["Strict Crosshair"] = "Retícula estricta"
L["Tab-targeting as the game normally does it."] = "Selección con el tabulador, como en el juego."
L["Switching to or from Off reloads the UI."] =
  "Al cambiar a Desactivado o desde él se recarga la interfaz."
L["Click Casting Only"] = "Solo lanzamiento por clic"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Usa la retícula solo en el lanzamiento por clic."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Actívalo si otro addon administra tus barras de acción o si la selección por retícula causa problemas de compatibilidad: así tus atajos no se modifican. Con Bartender4, Dominos o ElvUI se activa solo."
L["Start Auto Attack With Abilities"] = "Autoataque con habilidades"
L["Harmful abilities also start auto attack."] = "Las habilidades dañinas inician el autoataque."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Al usar una habilidad dañina desde una tecla de selección por retícula también empieza el ataque automático, aunque la habilidad aún no se pueda usar."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Los ataques automáticos pueden romper efectos de control como Porrazo o Polimorfia, y pueden romper el sigilo."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Apunta con la retícula a las unidades para seleccionarlas, con cierto margen: si no hay nada debajo, el juego puede elegir un enemigo delante de ti (selección suave)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Tienes que apuntar con precisión a los enemigos: no hay alternativa y tus ataques no hacen nada sin un objetivo hostil."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "Las macros que escribes tú no reciben esta selección de objetivos. Créalas con el Compositor de macros, que la añade por ti."
L["Your custom targeting preline is in use"] =
  "Se está usando tu línea previa de selección personalizada"
L["Excluded Spells"] = "Hechizos excluidos"
L["Spells that ignore Reticle Targeting."] = "Hechizos que ignoran la Selección por retícula."
L["Cast At Crosshair"] = "Lanzar en la mira"
L["Ground spells to cast at the crosshair location."] =
  "Hechizos de suelo que se lanzan en la posición de la mira."
L["TARGET LOCK"] = "FIJAR OBJETIVO"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Fija un objetivo para evitar cambios accidentales y alterna entre unidades para priorizar unidades concretas."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Advertencia: Fijar objetivo usa tu objetivo en foco. Cualquier otra cosa que cambie tu foco interferirá con ella."
L["Target Lock Keybind"] = "Tecla de fijar objetivo"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Fija la mira en un objetivo e impide que cambie."
L["Cycle Lock - Next"] = "Alternar fijación: siguiente"
L["Moves Target Lock to the next nearby target."] = "Pasa el bloqueo al siguiente objetivo cercano."
L["Cycle Lock - Previous"] = "Alternar fijación: anterior"
L["Moves Target Lock to the previous nearby target."] =
  "Pasa el bloqueo al anterior objetivo cercano."
L["Target Lock Behavior"] = "Comportamiento de fijar objetivo"
L["What the Target Lock key does when you press it."] =
  "Qué hace la tecla de fijar objetivo al presionarla."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Fija tu objetivo o la unidad bajo la mira. Vuelve a presionar para soltarla."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Fija la unidad bajo la mira y sustituye cualquier fijación actual. Presiona sin nada bajo la mira para soltarla. Apuntar a la unidad ya fijada mantiene la fijación."
L["Auto Target Lock"] = "Fijar objetivo automáticamente"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Atrae la cámara hacia tu objetivo fijado para mantenerlo enfocado. Solo funciona con objetivos hostiles."
L["TARGETING INDICATORS"] = "INDICADORES DE OBJETIVO"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Indicadores visuales que resaltan los objetivos en el mundo para identificarlos mejor."
L["Target Outline"] = "Contorno del objetivo"
L["Show an outline effect on your target."] = "Muestra un efecto de contorno en tu objetivo."
L["Only available on Retail"] = "Solo disponible en Retail"
L["Selection Circle"] = "Círculo de selección"
L["Which target gets Blizzard's selection circle."] = "Qué objetivo lleva el círculo de Blizzard."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "El círculo bajo cualquier objetivo que tengas, enemigo o amistoso."
L["The circle only under your Target Lock."] = "El círculo solo bajo tu objetivo fijado."
L["Leaves it to the game."] = "Lo deja en manos del juego."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "Blizzard elige el objetivo suave dentro de un arco frente al modelo de tu personaje. No tiene en cuenta la posición de la mira ni el desplazamiento de hombro."
L["No selection circle."] = "Sin círculo de selección."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Mira"
L["CROSSHAIR"] = "MIRA"
L["SITUATIONAL CROSSHAIR"] = "MIRA SITUACIONAL"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Una mira dinámica que reacciona a los objetivos y a los estados de combate, mejora la precisión y guía la selección por retícula."
L["Enable Crosshair"] = "Activar mira"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Muestra una mira reactiva en la vista con mouse."
L["Cast Feedback"] = "Respuesta al lanzar"
L["Crosshair provides visual feedback while casting."] =
  "La mira ofrece respuesta visual mientras lanzas."
L["Inactive"] = "Inactiva"
L["Scale"] = "Escala"
L["Scales the size of the crosshair."] = "Escala el tamaño de la mira."
L["Vertical Position"] = "Posición vertical"
L["Move the crosshair up or down from screen center."] = "Sube o baja la mira desde el centro."
L["ASSIST HUD"] = "HUD DE ASISTENCIA"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "Un HUD que guía la rotación de hechizos al apuntar a enemigos y muestra avisos de interacción."
L["Next-cast Suggestion"] = "Sugerencia del próximo hechizo"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Muestra el próximo hechizo del resaltado asistido."
L["Always"] = "Siempre"
L["Only In Combat"] = "Solo en combate"
L["Hold"] = "Mantén"
L["Interactable Name"] = "Nombre del objetivo"
L["Position"] = "Posición"
L["Which side of the crosshair the HUD appears on."] = "En qué lado de la mira aparece el HUD."
L["Left"] = "Izquierda"
L["Right"] = "Derecha"
L["Scales the size of the HUD."] = "Escala el tamaño del HUD."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Acciones de Blizzard modificadas"
L["Blizzard Actions"] = "Acciones de Blizzard"
L["Base"] = "Base"
L["Shift"] = "Mayús"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "Borrar objetivo"
L["Target Crosshair"] = "Fijar objetivo en la mira"
L["Clear Focus"] = "Borrar foco"
L["Start Attack"] = "Iniciar ataque"
L["Lock and Attack"] = "Fijar objetivo y atacar"
L["Pet Attack"] = "Ataque de mascota"
L["Toggle Focus Enemy"] = "Alternar foco (enemigo)"
L["Run MACRO"] = "Ejecutar MACRO"
L["— none —"] = "— ninguna —"
L["Override this click during Mouse Look."] = "Sustituye este clic durante la vista con mouse."
L["Action"] = "Acción"
L["Macro"] = "Macro"
L["Select a macro"] = "Selecciona una macro"
L["No targeting"] = "Sin selección"
L["Left Click"] = "Clic izquierdo"
L["Right Click"] = "Clic derecho"
L["Shift + Left Click"] = "Mayús + Clic izquierdo"
L["Shift + Right Click"] = "Mayús + Clic derecho"
L["Ctrl + Left Click"] = "Ctrl + Clic izquierdo"
L["Ctrl + Right Click"] = "Ctrl + Clic derecho"
L["Alt + Left Click"] = "Alt + Clic izquierdo"
L["Alt + Right Click"] = "Alt + Clic derecho"
L["Click Casting"] = "Lanzamiento por clic"
L["CLICK CASTING"] = "LANZAMIENTO POR CLIC"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Asigna acciones sustitutivas a los clics izquierdo y derecho que están activas durante la vista con mouse."
L["Account-Wide Binds"] = "Asignaciones de toda la cuenta"
L["Share Click Casting binds across all characters."] =
  "Comparte el lanzamiento por clic entre personajes."
L["Click Binds"] = "Asignaciones de clic"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "Base, Mayús, Ctrl y Alt tienen cada uno sus propias acciones de clic izquierdo y derecho."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Ruedas del menú radial"
L["Forever"] = "Forever"
L["Minimal"] = "Minimalista"
L["Clear Slice"] = "Vaciar sector"
L["Add Action"] = "Agregar acción"
L["Make First"] = "Poner primero"
L["Remove Action"] = "Quitar acción"
L["A slice holds up to %d actions."] = "Un sector admite hasta %d acciones."
L["Right-click to remove this slice."] = "Clic derecho para quitar este sector."
L["Right-click to remove this action."] = "Clic derecho para quitar esta acción."
L["Action %d of %d. Scroll to see the others."] =
  "Acción %d de %d. Usa la rueda del mouse para ver las demás."
L["UI Actions"] = "Acciones de interfaz"
L["Emotes"] = "Emociones"
L["Commands"] = "Comandos"
L["Markers"] = "Marcadores"
L["Slice"] = "Sector"
L["Choose an action"] = "Elige una acción"
L["Presets"] = "Preajustes"
L["New Wheel"] = "Nueva rueda"
L["Wheel"] = "Rueda"
L["You can have up to %d wheels."] = "Puedes tener hasta %d ruedas."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Eso no puede ir en una rueda. Usa un hechizo, objeto, juguete, montura o macro."
L["Replace %s"] = "Reemplazar %s"
L["Click to replace the shown action or manage the slice."] =
  "Haz clic para reemplazar la acción mostrada o administrar la sección."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Haz clic en + para agregar otra acción, o arrastra aquí un hechizo, objeto, juguete, montura o macro."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Agrega otra acción a esta sección (%d de %d ocupadas). Con la rueda abierta, apunta a la sección y usa la rueda del mouse para cambiar entre ellas."
L["Empty Slice"] = "Sector vacío"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Arrastra aquí un hechizo, objeto, juguete, montura o macro, o haz clic para establecer una acción. Los sectores vacíos no aparecen en la rueda."
L["A wheel needs at least one slice."] = "Una rueda necesita al menos un sector."
L["Click to rename this wheel"] = "Haz clic para renombrar esta rueda"
L["Previous wheel"] = "Rueda anterior"
L["Next wheel"] = "Rueda siguiente"
L["Click to select this wheel, drag to reorder"] =
  "Haz clic para seleccionar esta rueda; arrastra para reordenar"
L["Add Slice"] = "Añadir sector"
L["A wheel holds up to %d slices."] = "Una rueda admite hasta %d sectores."
L["Remove Wheel"] = "Quitar rueda"
L["Deletes this wheel and all of its slices."] = "Elimina esta rueda y todos sus sectores."
L["You need at least one wheel."] = "Necesitas al menos una rueda."
L["Remove this wheel and all of its slices?"] = "¿Quitar esta rueda y todos sus sectores?"
L["Add Wheel"] = "Añadir rueda"
L["Pick a preset wheel or a blank one."] = "Elige una rueda predefinida o una en blanco."
L["Add an action"] = "Agregar una acción"
L["Click a slice's + (up to %d per slice)."] =
  "Haz clic en el + de una sección (hasta %d por sección)."
L["See actions"] = "Ver las acciones"
L["Scroll over the slice."] = "Usa la rueda del mouse sobre la sección."
L["Replace"] = "Reemplazar"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Haz clic en la sección, o suelta sobre ella un hechizo, objeto, juguete, montura o macro."
L["Reorder"] = "Reordenar"
L["Drag a slice around the wheel."] = "Arrastra una sección alrededor de la rueda."
L["Remove"] = "Quitar"
L["Right-click."] = "Clic derecho."
L["RADIAL MENU"] = "MENÚ RADIAL"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Crea ruedas de acceso rápido para hechizos, objetos, macros, emociones y atajos de la interfaz."
L["Radial Menu Keybind"] = "Atajo del menú radial"
L["Hold to open, aim, then release."] = "Mantén para abrir, apunta y suelta."
L["Radial Menu Style"] = "Estilo del menú radial"
L["Choose the appearance of the Radial Menu wheels."] =
  "Elige el aspecto de las ruedas del menú radial."
L["Radial Menu Scale"] = "Escala del menú radial"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Escala el tamaño del menú radial y de la rueda de grupo."
L["Party Wheel Spells"] = "Hechizos de la rueda de grupo"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Hechizos beneficiosos que abren una rueda de objetivos de grupo mientras se mantiene su tecla."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Si desbloqueas a mano, sigue desbloqueado hasta que la condición sea falsa y vuelva a ser verdadera."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Si bloqueas a mano, sigue bloqueado hasta que la condición sea falsa y vuelva a ser verdadera."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "Aplica cuando el hechizo golpea al enemigo bajo tu retícula. Activado de forma predeterminada en especializaciones de sanador."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "La inclinación dinámica inclina la cámara al moverla. Los valores bajos la inclinan menos y dejan a tu personaje más arriba en la pantalla."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "Al cambiar de ventana, el juego puede quedarse con el cursor. Esta tecla activa y suelta la vista con mouse para liberarlo."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Usa la rueda del mouse sobre una porción para alternar sus acciones. Fuera de ella, cambia de rueda."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "No se elige objetivo antes de lanzar estos hechizos, así que van adonde el juego los enviaría normalmente, por lo general a tu objetivo actual."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Con una pulsación, el hechizo cae en tu retícula, sin círculo de selección que confirmar. Agrega solo hechizos de área en el suelo."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Pon tus hechizos de apoyo en esta página. Al salir del modo de apoyo vuelves a la página 1."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "Al salir del modo de apoyo vuelven tus ajustes normales de placas de nombre."
L["Flick and release"] = "Desliza y suelta"
L["Casts on that party member."] = "Lanza el hechizo a ese miembro del grupo."
L["Return to center"] = "Volver al centro"
L["Casts on yourself."] = "Lanza el hechizo sobre ti."
L["Tap"] = "Pulsación breve"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Lanza a tu objetivo amistoso, o a ti si no hay ninguno."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Edita los sectores de cada rueda, renómbralas y añade o quita ruedas."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Arriba"
L["Bottom"] = "Abajo"
L["Ally Cycle"] = "Ciclo de aliados"
L["ALLY CYCLE"] = "CICLO DE ALIADOS"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Combate y apoyo fluidos: los hechizos beneficiosos apuntan a los aliados, mientras que los dañinos siguen dirigidos al enemigo bajo la mira."
L["Ally Cycle - Next"] = "Ciclo de aliados: siguiente"
L["Target the next group member."] = "Selecciona al siguiente miembro del grupo."
L["Ally Cycle - Previous"] = "Ciclo de aliados: anterior"
L["Target the previous group member."] = "Selecciona al miembro anterior del grupo."
L["Your Pet"] = "Tu mascota"
L["Keep Ally After Harm"] = "Mantener aliado tras daño"
L["Re-targets your ally after a harmful spell."] =
  "Vuelve a seleccionar a tu aliado tras un hechizo dañino."
L["Disabled while Auto Target Lock is on"] =
  "Desactivado mientras Fijar objetivo automático esté activo"
L["Show Ally HUD"] = "Mostrar HUD de aliados"
L["Scales the size of the Ally HUD."] = "Escala el tamaño del HUD de aliados."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Modo de apoyo"
L["Support Mode Self-Cast"] = "Modo de apoyo: autolanzamiento"
L["support mode keybinding"] = "asignación del modo de apoyo"
L["support mode self-cast keybinding"] = "asignación de autolanzamiento del modo de apoyo"
L["SUPPORT MODE"] = "MODO DE APOYO"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Un modo centrado en el apoyo que, al activarse, cambia tu barra de acción principal a la página seleccionada en Página de la barra de apoyo. Con Lanzamiento por clic, los hechizos beneficiosos de esa página pueden apuntar a la unidad amistosa bajo tu mira."
L["Support Mode Keybind"] = "Tecla del modo de apoyo"
L["Self-Cast Keybind"] = "Tecla de autolanzamiento"
L["Hold to cast helpful click-casts on yourself."] =
  "Mantén para lanzarte los hechizos de ayuda de tus clics."
L["Your target and Target Lock don't change."] = "Tu objetivo y el objetivo fijado no cambian."
L["Prioritize Crosshair Target"] = "Priorizar el objetivo de la mira"
L["Favors the ally under your crosshair."] = "Da prioridad al aliado bajo tu retícula."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "El aliado bajo tu retícula va antes que tu objetivo amistoso, como uno elegido con el ciclo de aliados."
L["Your selected target comes first."] = "Va primero tu objetivo seleccionado."
L["Tap to toggle Support Mode on or off."] = "Pulsa para activar o desactivar el Modo de apoyo."
L["Hold Support Mode Key"] = "Mantener la tecla del modo de apoyo"
L["Support Mode stays on only while you hold its key."] =
  "El Modo de apoyo solo sigue activo mientras mantienes su tecla."
L["Support Mode turns on when you press the key and off when you release it."] =
  "El Modo de apoyo se activa al pulsar la tecla y se desactiva al soltarla."
L["Each press turns Support Mode on or off."] =
  "Cada pulsación activa o desactiva el Modo de apoyo."
L["Support Bar Page"] = "Página de la barra de apoyo"
L["The action bar shown in Support Mode."] =
  "La barra de acción que se muestra en el modo de apoyo."
L["Don't Swap"] = "No cambiar"
L["Page %d"] = "Página %d"
L["Requires Reticle Targeting"] = "Requiere Selección por retícula"
L["Support"] = "Apoyo"
L["Nameplates"] = "Placas de nombre"
L["Which nameplates show in Support Mode."] =
  "Qué placas de nombre se muestran en el modo de apoyo."
L["Don't Change"] = "No cambiar"
L["Friendly Only"] = "Solo amistosas"
L["Friendly and Enemy"] = "Amistosas y enemigas"
L["Hide All"] = "Ocultar todas"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Desbloqueo automático"
L["AUTO UNLOCK"] = "DESBLOQUEO AUTOMÁTICO"
L["INTERACTION"] = "INTERACCIÓN"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Elige cómo actúa la tecla de interacción sobre la unidad bajo tu mira."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Libera el cursor solo cuando lo necesitas, como con ventanas abiertas, avisos, el chat o ciertas monturas."
L["Unlock Mounts"] = "Monturas que desbloquean"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Mientras montes una de estas monturas, el cursor permanece liberado."
L["Extra Windows"] = "Ventanas adicionales"
L["Other windows that free your cursor while open."] =
  "Otras ventanas que liberan el cursor mientras están abiertas."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Avanzado"
L["SOUNDS"] = "SONIDOS"
L["Control the sound cues used by some of the other features."] =
  "Controla las señales sonoras que usan otras funciones."
L["Lua code that keeps Mouse Look on while true."] =
  "Código Lua que mantiene la vista con mouse activa mientras sea verdadero."
L["Lock Once"] = "Bloquear una vez"
L["Acts only when the condition first turns true."] =
  "Actúa solo cuando la condición pasa a ser verdadera."
L["Lua code that keeps Mouse Look off while true."] =
  "Código Lua que mantiene la vista con mouse desactivada mientras sea verdadero."
L["Unlock Once"] = "Desbloquear una vez"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Cambia el aspecto de la mira mientras una condición Lua personalizada sea verdadera."
L["Edit"] = "Editar"
L["Situational Appearance"] = "Aspecto situacional"
L["Crosshair textures used while that condition is true."] =
  "Texturas de la retícula mientras esa condición sea verdadera."
L["Situational Condition"] = "Condición situacional"
L["Lua code that switches to the Situational Appearance while true."] =
  "Código Lua que cambia a la apariencia situacional mientras sea verdadero."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Modifica las CVars predeterminadas de la selección por retícula y las prelíneas de macro de selección de Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Advertencia: editar estos valores podría romper la selección por retícula y fijar objetivo."
L["Reticle Targeting CVar Editor"] = "Editor de CVars de selección por retícula"
L["Targeting Macro Prelines Editor"] = "Editor de prelíneas de macro de selección"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Atrás"
L["Next"] = "Siguiente"
L["Finish"] = "Finalizar"
L["Skip tour"] = "Omitir tutorial"
L["Learn more about this feature"] = "Saber más sobre esta función"
L["Assist HUD"] = "HUD de asistencia"
L["Target Lock"] = "Fijar objetivo"
L["Party Wheel"] = "Rueda de grupo"
L["Set a Mouse Look key"] = "Asigna una tecla de vista con mouse"
L["Set an Interact key"] = "Asigna una tecla de interacción"
L["Set a Target Lock key"] = "Asigna una tecla de fijar objetivo"
L["Set a Cycle Lock - Next key"] = "Asigna una tecla de Ciclo de fijado: siguiente"
L["Set a Cycle Lock - Previous key"] = "Asigna una tecla de Ciclo de fijado: anterior"
L["Set a Radial Menu key"] = "Asigna una tecla del menú radial"
L["Set an Ally Cycle - Next key"] = "Asigna una tecla de Ciclo de aliados: siguiente"
L["Set an Ally Cycle - Previous key"] = "Asigna una tecla de Ciclo de aliados: anterior"
L["Set a Support Mode key"] = "Asigna una tecla de Modo de apoyo"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Un modo centrado en el apoyo que, al activarse, cambia tu barra de acción principal a la página seleccionada en {Página de la barra de apoyo}. Con {Lanzamiento por clic}, los {hechizos beneficiosos} de esa página pueden apuntar a la unidad amistosa bajo tu mira.\n\nAsigna tu tecla."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Activar o desactivar la selección por retícula recarga la interfaz."
L["Needs Reticle Targeting."] = "Requiere la selección por retícula."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "Así se comportan las teclas:\n• {Pulsa} la tecla de Mouse Look para activarlo o desactivarlo\n• {Mantenla} para liberar el cursor mientras la sujetas\n• {Pulsa} la tecla de interacción para interactuar con lo que apuntas\n• {Mantenla} sobre un jugador para abrir su menú"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "Las macros compuestas se actualizan solas cuando cambias las opciones de selección.\n\nRecuerda que las macros están limitadas a 255 caracteres."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Fijar objetivo usa el objetivo de foco del juego, así que otros addons o macros que fijen un foco interferirán.\n• La mira se convierte en un punto fijo y un marcador sigue a la placa de nombre fijada; el engranaje junto a {Marcador de fijación} lo mueve\n• Los lanzamientos de la selección por retícula siguen yendo a la unidad fijada\n• {Fijar objetivo automáticamente} fija por sí solo al enemigo que atacas; {Enemigos + aliados (Modo de apoyo)} fija además al aliado que curas en ese modo"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "La rueda muestra 8 miembros por página con retrato, salud y rol; usa la {rueda del mouse} para cambiar de página. Los miembros muertos, desconectados o fuera de alcance aparecen atenuados, y los desconectados no se pueden elegir.\n\nLos hechizos que no están en esta lista se lanzan como siempre. {Esc} o {clic derecho} cierra la rueda sin lanzar nada."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Desbloquear cuando} decide qué libera el cursor: ventanas abiertas, una tecla de ping pulsada o escribir en el chat.\n\nDos listas te permiten añadir las tuyas:\n• {Monturas que desbloquean}: monturas que actúan como vendedor, para que el cursor quede libre mientras las usas\n• {Ventanas adicionales}: cualquier otra ventana; escribe su nombre para buscarla o usa el botón de inspección para encontrarla\n\nPara reglas totalmente propias, la pestaña Avanzado admite una condición en Lua."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Mientras el modo está activo, un hechizo de ayuda en un botón de lanzamiento por clic va al primero de estos que exista:\n• Tu aliado con {Fijar objetivo}\n• Tu objetivo amistoso (como una elección de {Ciclo de aliados})\n• El aliado bajo tu mira\n• El aliado frente a ti\n\n{Priorizar el objetivo de la mira} pone al aliado de la mira por delante de tu objetivo amistoso. Si no hay aliado, el ajuste de autolanzamiento del juego decide si recae en ti.\n\nLos hechizos dañinos siguen apuntando a enemigos, y {Placas de nombre} elige qué placas se muestran. Todo funciona en combate."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "La selección por retícula solo elige {enemigos}. Los hechizos de ayuda conservan tu objetivo amistoso, así que usa {Ciclo de aliados}, {Modo de apoyo} o la {Rueda de grupo} para llegar a los aliados.\n\nTambién conviene saber:\n• Los hechizos en botones de macro necesitan una macro del {Compositor de macros} de abajo\n• Los hechizos de {Hechizos excluidos} omiten la lógica de selección\n• {Fijar objetivo automáticamente}, en la pestaña Fijar objetivo, fija al enemigo que atacas para que la retícula deje de cambiar"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Normalmente, un hechizo de suelo lanzado con la selección por retícula desactiva temporalmente la vista con mouse para que lo coloques manualmente. Los hechizos de esta lista se lanzan automáticamente en el suelo, en la posición de tu mira.\n\nEjemplos típicos son {Ventisca}, {Salto heroico} o {Muerte y descomposición}. Si un hechizo de suelo sigue pausando Mouse Look para que lo coloques, añádelo aquí."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Las asignaciones solo funcionan con la vista con mouse activa. Con la selección por retícula activa, un hechizo asignado apunta primero al enemigo bajo tu mira, y los de ayuda conservan tu objetivo amistoso.\n\n{Asignaciones de toda la cuenta} comparte un único conjunto de asignaciones entre todos tus personajes."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "Cada rueda admite hasta {8 secciones} con hasta {5 acciones} cada una, y puedes tener hasta {5 ruedas}. En el editor de abajo:\n• Haz clic en su {+} para agregar otra acción\n• {Haz clic} en la sección para elegir un atajo o emote que reemplace la acción mostrada\n• {Suelta} un hechizo, objeto, montura o macro sobre ella para agregarlo\n• {Usa la rueda del mouse} sobre ella para ver sus otras acciones\n• {Clic derecho} para quitar la acción mostrada o la sección\n• Arrástrala para moverla\n\n{Esc} o {clic derecho} con la rueda abierta cancela sin usar nada."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Fija el cursor en el centro de la pantalla y apunta moviendo el mouse, sin mantener pulsado el clic derecho.\n\nAsigna una {tecla para activarla} y {otra para interactuar} con lo que estés apuntando."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Una mira reactiva y totalmente personalizable que se adapta a tu objetivo y al estado de combate."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Apunta a un enemigo y el HUD junto a tu mira sugiere tu {siguiente hechizo} y muestra su tecla.\n\nApunta a algo con lo que puedas interactuar y mostrará su {nombre} y tu {tecla de interacción}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Selecciona enemigos solo apuntándoles y lanza hechizos de área y habilidades de zona justo donde apunta tu mira, sin selección con tabulador."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Hechizos de área que deben lanzarse en la posición de la mira.\n\nEscribe un {nombre o ID de hechizo} para añadirlo."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "Los botones de acción que son macros no pueden heredar la selección por retícula por sí solos.\n\nPulsa {+} para abrir el {Compositor de macros}, escribe allí tu macro y se le añadirá la lógica de selección automáticamente.\n\nLuego arrástrala desde esta lista a tus barras de acción; {clic derecho} en un icono para editarla."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Fija un objetivo con una pulsación para que la mira deje de cambiar. Mientras está fijado, las teclas de ciclo saltan a enemigos cercanos, o a aliados cercanos en el modo de apoyo.\n\n{Comportamiento de fijar objetivo} decide si pulsar de nuevo lo suelta ({Alternar}) o mueve el fijado a lo que haya bajo la mira ({Cambiar objetivo}).\n\nAsigna tus teclas."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Convierte tus clics del mouse en acciones durante la vista con mouse, como lanzar los hechizos de tu barra de acción con {clic izquierdo y derecho}.\n\nElige qué hace cada clic, con o sin {tecla modificadora}."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Una rueda con tus {hechizos, objetos, macros y atajos} que funciona en combate.\n\nMantén pulsada su tecla, mueve el mouse hacia una porción y suelta para usarla.\n\n{Desplázate} para recorrer las acciones de la porción apuntada o para cambiar entre ruedas."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Mantén pulsada la tecla de un {hechizo beneficioso} de esta lista para abrir una rueda con los miembros de tu grupo. Muévete hacia uno y suelta para lanzarle el hechizo, o vuelve al {centro} para lanzártelo a ti.\n\n{Pulsa brevemente} la tecla para lanzarlo a tu objetivo amistoso, o a ti si no tienes ninguno.\n\nEscribe un {nombre o ID de hechizo} para añadirlo."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Recorre los miembros del grupo con la vista con mouse para que los {hechizos beneficiosos} vayan al aliado y los {dañinos} sigan golpeando a tu enemigo.\n\nEl {HUD de aliados} muestra quién está seleccionado.\n\nAsigna tus teclas de ciclo."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "La vista con mouse se pausa al abrir {bolsas, el mapa u otras ventanas} y luego se reanuda.\n\nAñade {monturas o ventanas adicionales} que también deban pausarla."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Novedades"
L["See what's new in this version"] = "Mira qué hay de nuevo en esta versión"
L["Link"] = "enlace"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Copia el enlace de %s (Ctrl+C) y pégalo en tu navegador."
L["Character-specific option."] = "Opción específica del personaje."
L["ON"] = "SÍ"
L["OFF"] = "NO"
L["Are you sure?"] = "¿Seguro?"
L["> Press key (ESC clears) <"] = "> Pulsa una tecla (ESC borra) <"
L["WoW API Documentation"] = "Documentación de la API de WoW"
L["Pick a frame on screen"] = "Elegir un marco en pantalla"
L["Pick a frame"] = "Elegir un marco"
L["Silence Alerts"] = "Silenciar alertas"
L["Debug Mode"] = "Modo de depuración"
L["Reset to Defaults"] = "Restablecer valores"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "¿Restablecer todos los ajustes de Action Combat Mode y recargar?"
L["Uninstall"] = "Desinstalar"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "¿Desinstalar Action Combat Mode?\n\nSe restaurarán tus ajustes anteriores de cámara y de selección de objetivos, se desactivará el addon y se recargará."
L["View the changelog"] = "Ver el registro de cambios"
L["Run the setup wizard again?"] = "¿Ejecutar de nuevo el asistente de configuración?"
L["Run the setup wizard"] = "Ejecutar el asistente de configuración"
L["GitHub Repository"] = "Repositorio de GitHub"
L["Discord Server"] = "Servidor de Discord"
L["%s · Section"] = "%s · Sección"
L["Sidebar"] = "Barra lateral"
L["Search options..."] = "Buscar opciones..."
L["No matching options"] = "No hay opciones que coincidan"
L["Section"] = "Sección"
L["Tab"] = "Pestaña"
L["Color"] = "Color"
L["All Ranks"] = "Todos los rangos"
L["Type spell name or ID…"] = "Escribe el nombre o ID del hechizo…"
L["Type mount name or spell ID…"] = "Escribe el nombre de la montura o el ID del hechizo…"
L["Type a frame name…"] = "Escribe el nombre de un marco…"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Addon"
L["open"] = "abierto"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Haz clic en un marco para añadirlo a la lista. Clic derecho o Esc para cancelar."
L["Line %d: %s"] = "Línea %d: %s"
L["Unknown API: %s - did you mean %s?"] = "API desconocida: %s. ¿Quisiste decir %s?"
L["Unknown API: %s"] = "API desconocida: %s"
L["%s (+%d more)"] = "%s (+%d más)"
L["Version: %s"] = "Versión: %s"
L["Use the button below to open Action Combat Mode options."] =
  "Usa el botón de abajo para abrir las opciones de Action Combat Mode."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "También puedes escribir |cff69ccf0/acm|r o |cff69ccf0/actioncombatmode|r en el chat."
L["Open Options"] = "Abrir opciones"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d caracteres"
L["%s (over the macro limit)"] = "%s (por encima del límite de la macro)"
L["Auto Target Lock: %s"] = "Fijar objetivo automáticamente: %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "La retícula estricta añade %d caracteres a tus líneas."
L["Preline: No Auto Lock"] = "Prelínea: sin fijado automático"
L["Preline: Auto Lock"] = "Prelínea: fijado automático"
L["Macro Composer"] = "Compositor de macros"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "La prelínea de selección que corresponde a tus ajustes actuales de selección por retícula se añade automáticamente antes de tus líneas, como la parte resaltada de la macro. Para modificarla, usa el editor de prelíneas en %s."
L["Macro Name"] = "Nombre de la macro"
L["Enter a macro name"] = "Introduce un nombre de macro"
L["Saved to your general macros."] = "Se guarda en tus macros generales."
L["Saved to your character macros."] = "Se guarda en las macros de tu personaje."
L["Macro Text"] = "Texto de la macro"
L["Delete Macro"] = "Eliminar macro"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "¿Eliminar esta macro? Cualquier botón de la barra de acción que la use quedará vacío."
L["Save Macro"] = "Guardar macro"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "La prelínea debe tener %d caracteres o menos (deja espacio para /click dentro del límite de 255 de la macro)."
L["Inactive — Auto Target Lock is OFF"] =
  "Inactiva — Fijar objetivo automáticamente está DESACTIVADO"
L["Inactive — Auto Target Lock is ON"] =
  "Inactiva — Fijar objetivo automáticamente está ACTIVADO"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Personaliza las prelíneas de selección que se insertan antes de cada habilidad cuando la selección por retícula está activada.\n\n• Solo está activa la prelínea que coincide con tus ajustes actuales de %s.\n• Máximo de %s caracteres por prelínea — las macros de SecureActionButton están limitadas a %s; el resto se reserva para la línea final %s."
L["Use %s to reload and pick up edits."] = "Usa %s para recargar y aplicar los cambios."
L["Apply Changes"] = "Aplicar cambios"
L["Hostile"] = "Hostil"
L["NPC"] = "PNJ"
L["Player"] = "Jugador"
L["Object"] = "Objeto"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Selecciona una pestaña para personalizar el color y la opacidad de la mira al apuntar a distintos tipos de unidades.\n\n• Las animaciones de %s y %s usan el color Hostil.\n• Los estados inactivos de la mira usan el estilo Base."
L["Reset to Default"] = "Restablecer valor"
L["Reset All Colors"] = "Restablecer todos los colores"
L["Show the inactive crosshair"] = "Mostrar la mira inactiva"
L["Show the active crosshair"] = "Mostrar la mira activa"
L["Show the mounted crosshair"] = "Mostrar la mira de montura"
L["Show the disabled crosshair"] = "Mostrar la mira desactivada"
L["Hide the inactive crosshair"] = "Ocultar la mira inactiva"
L["Hide the active crosshair"] = "Ocultar la mira activa"
L["Hide the mounted crosshair"] = "Ocultar la mira de montura"
L["Hide the disabled crosshair"] = "Ocultar la mira desactivada"
L["Nothing is drawn while you are not aiming at anything."] =
  "No se dibuja nada mientras no apuntas a nada."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "No se dibuja nada mientras apuntas a una unidad o un objeto."
L["Nothing is drawn while you are mounted."] = "No se dibuja nada mientras estás montado."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "No se dibuja nada mientras Fijar objetivo retiene la retícula."
L["Not aiming at anything"] = "Sin apuntar a nada"
L["Aiming at a unit or object"] = "Apuntando a una unidad o un objeto"
L["While you are mounted"] = "Mientras estás montado"
L["While Target Lock holds"] = "Mientras Fijar objetivo está activo"
L["SUPPORT"] = "APOYO"
L["Use a Support Mode crosshair"] = "Usar una mira para el Modo de apoyo"
L["Use the normal crosshair in Support Mode"] = "Usar la mira normal en el Modo de apoyo"
L["Support Mode keeps your Inactive and Active textures."] =
  "El Modo de apoyo conserva tus texturas Inactiva y Activa."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Mientras el Modo de apoyo está activado, en lugar de Inactiva y Activa"
L["Brings back the texture you had before hiding it."] =
  "Recupera la textura que tenías antes de ocultarla."
L["Crosshair Appearance"] = "Aspecto de la mira"
L["Reaction Colors"] = "Colores de reacción"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Selecciona un estado y elige una textura abajo, o aplica un preajuste para un aspecto cuidado."
L["INACTIVE"] = "INACTIVA"
L["ACTIVE"] = "ACTIVA"
L["MOUNTED"] = "MONTADO"
L["DISABLED"] = "DESACTIVADA"
L["PRESETS"] = "PREAJUSTES"
L["ALL TEXTURES"] = "TODAS LAS TEXTURAS"
L["Action Combat Mode (Reticle CVar Editor)"] =
  "Action Combat Mode (editor de CVars de la retícula)"
L["External change (CVAR_UPDATE)"] = "Cambio externo (CVAR_UPDATE)"
L["Description"] = "Descripción"
L["Value"] = "Valor"
L["Default Value:"] = "Valor predeterminado:"
L["Last Modified By:"] = "Última modificación por:"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Haz doble clic en una fila para editarla. Los reemplazos son para toda la cuenta y sustituyen los valores predeterminados de CombatMode."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Personaje"
L["Spellbook"] = "Libro de hechizos"
L["Legacy"] = "Legado"
L["Talents & Spellbook"] = "Talentos y libro de hechizos"
L["Talents"] = "Talentos"
L["World Map"] = "Mapa del mundo"
L["All Bags"] = "Todas las bolsas"
L["Professions"] = "Profesiones"
L["Achievements"] = "Logros"
L["Quest Log"] = "Registro de misiones"
L["Guild & Communities"] = "Hermandad y comunidades"
L["Group Finder"] = "Buscador de grupos"
L["Collections"] = "Colecciones"
L["Housing Dashboard"] = "Panel de vivienda"
L["Adventure Guide"] = "Guía de aventuras"
L["Calendar"] = "Calendario"
L["Friends & Social"] = "Amigos y social"
L["ACM Options"] = "Opciones de ACM"
L["Wave"] = "Saludar"
L["Dance"] = "Bailar"
L["Cheer"] = "Vitorear"
L["Bow"] = "Reverencia"
L["Salute"] = "Saludo militar"
L["Laugh"] = "Reír"
L["Flex"] = "Marcar músculo"
L["Roar"] = "Rugir"
L["Thank"] = "Agradecer"
L["Clap"] = "Aplaudir"
L["Point"] = "Señalar"
L["Cry"] = "Llorar"
L["Sit"] = "Sentarse"
L["Kneel"] = "Arrodillarse"
L["Reputation"] = "Reputación"
L["Currency"] = "Moneda"
L["Mount Journal"] = "Diario de monturas"
L["Pet Journal"] = "Diario de mascotas"
L["Toy Box"] = "Caja de juguetes"
L["Macros"] = "Macros"
L["Hello"] = "Hola"
L["Bye"] = "Adiós"
L["Applaud"] = "Aplaudir con entusiasmo"
L["Shrug"] = "Encogerse de hombros"
L["Yes"] = "Sí"
L["No"] = "No"
L["Kiss"] = "Besar"
L["Flirt"] = "Coquetear"
L["Rude"] = "Grosero"
L["Ready"] = "Listo"
L["Victory"] = "Victoria"
L["Ready Check"] = "Comprobación de listos"
L["Roll (1-100)"] = "Tirar dados (1-100)"
L["Reload UI"] = "Recargar interfaz"
L["Leave Party"] = "Dejar grupo"
L["Reset Instances"] = "Reiniciar instancias"
L["Pull Countdown (10s)"] = "Cuenta atrás de pull (10 s)"
L["Role Check"] = "Comprobación de rol"
L["Convert to Raid"] = "Convertir en banda"
L["Summon Random Mount"] = "Invocar montura aleatoria"
L["Take Screenshot"] = "Hacer captura"
L["Sheathe / Unsheathe Weapons"] = "Envainar / desenvainar armas"
L["Loot Spec: Current Spec"] = "Botín: especialización actual"
L["Invite Target"] = "Invitar al objetivo"
L["Focus Target"] = "Fijar foco"
L["Cancel Form"] = "Cancelar forma"
L["Follow Target"] = "Seguir al objetivo"
L["Duel Target"] = "Retar a duelo"
L["Inspect Target"] = "Inspeccionar objetivo"
L["Toggle AFK"] = "Alternar AFK"
L["Toggle Do Not Disturb"] = "Alternar No molestar"
L["Camp (Log Out)"] = "Acampar (cerrar sesión)"
L["Dismount"] = "Desmontar"
L["Leave Vehicle"] = "Salir del vehículo"
L["Mark Target: %s"] = "Marcar objetivo: %s"
L["Clear Target Mark"] = "Quitar marca del objetivo"
L["World Marker: %s"] = "Marcador de mundo: %s"
L["Clear World Markers"] = "Quitar marcadores de mundo"
L["Interface"] = "Interfaz"
L["Misc"] = "Varios"
L["Wheel %d"] = "Rueda %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "La lista de macros de tu personaje está llena."
L["Your general macro list is full."] = "Tu lista de macros generales está llena."
L["Cannot delete a macro while in combat."] = "No se puede eliminar una macro en combate."
L["Cannot save a macro while in combat."] = "No se puede guardar una macro en combate."
L["Enter a macro name."] = "Introduce un nombre de macro."
L["Macro names are limited to %d characters."] =
  "Los nombres de macro están limitados a %d caracteres."
L["Enter the macro text to run after the targeting preline."] =
  "Introduce el texto de la macro que se ejecutará tras la prelínea de selección."
L["Macro is %d characters over the %d limit."] =
  "La macro supera en %d caracteres el límite de %d."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "La macro «%s» ya no cabe con la prelínea actual; edítala desde las macros de selección por retícula."
L["Click to print URL to chat"] = "Haz clic para mostrar la URL en el chat"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Reproducir sonidos de"
L["Yourself"] = "Tú mismo"
L["Other Players' Pets"] = "Mascotas de otros jugadores"
L["Cycle Through"] = "Alternar entre"
L["UI panels open"] = "Paneles de interfaz abiertos"
L["Ping key held"] = "Tecla de señal mantenida"
L["Typing in chat"] = "Al escribir en el chat"
L["Unlock When"] = "Desbloquear cuando"
L["Interaction Prompts"] = "Indicaciones de interacción"
L["Always shown"] = "Siempre visibles"
L["Hidden, hold %s to show"] = "Ocultos, mantén %s para mostrarlos"
L["Close windows when toggled on"] = "Cerrar ventanas al activarla"
L["Sheath weapons"] = "Enfundar armas"
L["Pulse cursor when toggled off"] = "Pulsar el cursor al desactivarla"
L["When Mouse Look Toggles"] = "Al alternar la vista con mouse"
L["Tooltips In Mouse Look"] = "Descripciones en Vista con mouse"
L["Tooltip visibility while in Mouse Look."] = "Visibilidad de tooltips en la vista con mouse."
L["Enemies"] = "Enemigos"
L["Enemies + allies (Support Mode)"] = "Enemigos + aliados (Modo de apoyo)"
L["Nearest players"] = "Jugadores más cercanos"
L["Nearest, including NPCs and pets"] = "Más cercanos, incluidos PNJ y mascotas"
L["Group order"] = "Orden del grupo"
L["Group order, including pets"] = "Orden del grupo, incluidas mascotas"
L["Cycle Lock Order"] = "Orden de alternar fijación"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Solo se muestra con Mouse Look activo, y su color sigue a lo que apuntas. {Respuesta al lanzar} hace que reaccione al lanzar hechizos.\n\nEl engranaje junto a {Activar mira} cambia sus texturas y {Colores de reacción}.\n\nCon Fijar objetivo activo se convierte en un punto fijo, y el Modo de apoyo usa su propia textura."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Apunta a un jugador durante un segundo y las {Indicaciones de interacción} lo muestran; mantén Interactuar para abrir su menú.\n\nMientras {PNJ} y {Objetos} estén marcados ahí, los iconos de interacción de Blizzard se ocultan, para no verlos dos veces."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "El ciclo omite a los miembros desconectados y a los de otra zona.\n• {Alternar entre} añade al ciclo a ti y a las mascotas\n• {Mantener aliado tras daño} conserva al aliado tras lanzar un hechizo dañino\n• {HUD de aliados} también muestra la salud y el rol\n\nEn el Modo de apoyo, el aliado que elegiste tiene prioridad sobre el que está bajo tu mira salvo que {Priorizar el objetivo de la mira} esté activado."

-- Distance sliders.
L["Distance"] = "Distancia"
L["Distance between the HUD and the crosshair."] = "Distancia entre el HUD y la mira."
L["Distance between the Ally HUD and the crosshair."] =
  "Distancia entre el HUD de aliados y la mira."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "Elige qué funciones reproducen sonidos."
L["Turning Mouse Look on and off."] = "Activar y desactivar la Vista con mouse."
L["Setting, clearing and cycling a Target Lock."] = "Fijar, quitar y alternar un Fijar objetivo."
L["Aiming and picking on Radial Menu wheels."] = "Apuntar y elegir en las ruedas del menú radial."
L["Ally Cycle moving to another ally."] = "El ciclo de aliados pasa a otro aliado."
L["Who else Ally Cycle can stop on besides your group."] =
  "A quién más puede elegir además de tu grupo."
L["Includes you in the cycle."] = "Te incluye en el ciclo."
L["Includes your own pet, after the group."] = "Incluye a tu propia mascota, después del grupo."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Incluye las mascotas del resto de tu grupo o banda, después del grupo."
L["Shows a unit frame for the selected group member."] =
  "Muestra un marco del miembro seleccionado."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Dónde se sitúa el HUD de aliados respecto a la mira."
L["Shows a prompt when you aim at something interactable."] =
  "Muestra un aviso al apuntar a algo interactivo."
L["NPCs"] = "PNJ"
L["Objects"] = "Objetos"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Muestra el aviso para vendedores, dadores de misiones, cadáveres y otras criaturas."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Muestra el aviso para hierbas, minerales, cofres, buzones y otros objetos."
L["Release the cursor automatically in these situations."] =
  "Libera el cursor automáticamente en estas situaciones."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Libera el cursor mientras hay una ventana del juego abierta y reanuda la Vista con mouse al cerrarse."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Libera el cursor mientras se mantiene una tecla de señal, para que puedas apuntar una señal libremente."
L["Releases the cursor while you type in chat."] = "Libera el cursor mientras escribes en el chat."
L["How much the camera tilts. 0 keeps it level."] =
  "Cuánto se inclina la cámara. 0 la mantiene nivelada."
L["Extra actions when Mouse Look turns on or off."] = "Acciones al activar o desactivar la vista."
L["Closes every open window when Mouse Look turns on."] =
  "Cierra todas las ventanas abiertas al activarse la Vista con mouse."
L["Sheaths your weapons together with Mouse Look."] =
  "Enfunda tus armas junto con la Vista con mouse."
L["Flashes the cursor when Mouse Look turns off."] =
  "Hace parpadear el cursor al desactivarse la Vista con mouse."
L["Locks targets you attack or heal."] = "Fija los objetivos que atacas o curas."
L["Target Lock only engages when you press its key."] =
  "Fijar objetivo solo se activa al pulsar su tecla."
L["Switching between Off and the other options reloads the UI."] =
  "Cambiar entre Desactivado y las demás opciones recarga la interfaz."
L["Locks the enemy you attack."] = "Fija al enemigo que atacas."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "También fija al aliado al que curas en el Modo de apoyo. Los hechizos dañinos nunca fijan ahí automáticamente."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Cómo eligen al siguiente aliado las teclas de cambio."
L["The closest players."] = "Los jugadores más cercanos."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Mientras se excluyan PNJ y mascotas, las placas de nombre de las mascotas amistosas están ocultas."
L["The closest friendly units, including NPCs and pets."] =
  "Las unidades amistosas más cercanas, incluidos PNJ y mascotas."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "El orden de tu grupo o banda. La primera pulsación fija al primer miembro (Siguiente) o al último (Anterior)."
L["Group order, with pets after the group."] =
  "Orden del grupo, con las mascotas después del grupo."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Mantener para menú de jugador"
L["Hold the Interact Key on a player for their menu."] =
  "Mantén interactuar sobre un jugador: su menú."
L["Shows the prompt after aiming at a player for one second."] =
  "Muestra la indicación tras apuntar a un jugador durante un segundo."
L["Apply Shoulder Offset"] = "Aplicar desplazamiento de hombro"
L["Whether the offset stays on when Mouse Look is off."] =
  "Si se mantiene al desactivar la vista con mouse."
L["Shoulder Offset stays constant at all times."] =
  "El desplazamiento de hombro se mantiene constante en todo momento."
L["Only In Mouse Look"] = "Solo en Vista con mouse"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "El desplazamiento de hombro vuelve suavemente a 0 al desactivarse la Vista con mouse."
L["Pull camera to target"] = "Atraer cámara al objetivo"
L["Hide Blizzard focus frame"] = "Ocultar marco de foco de Blizzard"
L["While Locked"] = "Con objetivo fijado"
L["Optional extras that go with Target Lock."] =
  "Extras opcionales que acompañan a Fijar objetivo."
L["Marks the locked target's nameplate."] = "Marca la placa del objetivo fijado."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Requiere la selección por retícula. Desactivado mientras la protección contra el mareo esté activada"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Oculta el marco de foco de Blizzard. Se conservan tu foco y la fijación de objetivo."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Marcador de fijación"
L["Marker Position"] = "Posición del marcador"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Arrastra la marca hasta donde quieras que aparezca en la placa de nombre de tu objetivo fijado."
L["Locked Target"] = "Objetivo fijado"
L["X: %d   Y: %d"] = "X: %d   Y: %d"
