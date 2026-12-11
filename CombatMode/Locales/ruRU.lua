---------------------------------------------------------------------------------------
--  Locales/ruRU.lua — LOCALES — Russian strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the ruRU client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "ruRU", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "ruRU" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "Добро пожаловать в Action Combat Mode!"
L["The configuration panel will open after you close this message."] =
  "Панель настроек откроется после закрытия этого сообщения."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Вы можете открыть её снова в любой момент командой |cff69ccf0/acm|r или |cff69ccf0/actioncombatmode|r."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Чтобы восстановить прежние настройки, нажмите кнопку |cffff5555Удалить|r на панели настроек.|r"
L["Mouse Look"] = "Обзор мышью"
L["Flip Camera"] = "Отразить камеру"
L["Swap Shoulder"] = "Сменить плечо"
L["Reset Mouse Look"] = "Сбросить обзор мышью"
L["Ally Cycle Next"] = "Выбор союзника: следующий"
L["Ally Cycle Previous"] = "Выбор союзника: предыдущий"
L["Toggle Focus Target"] = "Переключить цель фокуса"
L["Cycle Focus Next"] = "Смена фокуса: следующий"
L["Cycle Focus Previous"] = "Смена фокуса: предыдущий"
L["Radial Menu"] = "Радиальное меню"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "изменение привязки клавиш"
L["deferred %s until combat ends."] = "%s отложено до конца боя."
L["failed to apply %s: %s"] = "не удалось применить %s: %s"
L["applied deferred binding updates."] =
  "отложенные изменения привязок применены."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50Обнаружен %s!|r Скорость поворота, плечо и динамический наклон передаются ему."
L["Cannot uninstall while in combat."] = "Нельзя удалить во время боя."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "прежние настройки камеры и выбора цели и стандартные привязки камеры мыши восстановлены, аддон отключён."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Введите |cff69ccf0/acm|r или |cff69ccf0/actioncombatmode|r, чтобы открыть настройки."
L["camera and targeting CVars restored."] =
  "переменные камеры и выбора цели восстановлены."
L["Cannot open settings while in combat."] =
  "Нельзя открыть настройки во время боя."
L["Cannot open this editor while in combat."] =
  "Нельзя открыть этот редактор во время боя."
L["Cannot open editor while in combat."] =
  "Нельзя открыть редактор во время боя."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "нельзя изменять переменные прицельного выбора цели во время боя."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "нельзя сбрасывать переменные прицельного выбора цели во время боя."
L["MOVEANDSTEER unbind"] = "снятие привязки MOVEANDSTEER"
L["restore default mouse camera bindings"] =
  "восстановление стандартных привязок камеры мыши"
L["Minimum Zoom"] = "Минимальное приближение"
L["ally cycle bindings"] = "привязки выбора союзника"
L["radial menu"] = "радиальное меню"
L["target lock keybinding"] = "привязка фиксации цели"
L["cycle focus next keybinding"] = "привязка смены фокуса: следующий"
L["cycle focus previous keybinding"] =
  "привязка смены фокуса: предыдущий"
L["ally cycle next keybinding"] =
  "привязка выбора союзника: следующий"
L["ally cycle previous keybinding"] =
  "привязка выбора союзника: предыдущий"
L["radial menu keybinding"] = "привязка радиального меню"
L["reticle interact keybinding"] =
  "привязка взаимодействия через прицел"
L["mouse look keybinding"] = "привязка обзора мышью"
L["flip camera keybinding"] = "привязка отражения камеры"
L["reset mouse look keybinding"] = "привязка сброса обзора мышью"
L["swap shoulder keybinding"] = "привязка смены плеча"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "ОБЗОР МЫШЬЮ"
L["CONTROLS"] = "УПРАВЛЕНИЕ"
L["ACTION CAMERA"] = "ЭКШЕН-КАМЕРА"
L["VIGNETTE"] = "ВИНЬЕТКА"
L["MOUSE LOOK CONDITIONS"] = "УСЛОВИЯ: ОБЗОР МЫШЬЮ"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Держит режим «Обзор мышью» включённым или выключенным, пока своё Lua-условие истинно."
L["Force Lock Condition"] = "Условие принудительной блокировки"
L["Force Unlock Condition"] =
  "Условие принудительной разблокировки"
L["SPELL RULES"] = "ПРАВИЛА ЗАКЛИНАНИЙ"
L["MACRO COMPOSER"] = "КОНСТРУКТОР МАКРОСОВ"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Выберите заклинания: без наведения по прицелу, с применением в точке прицела или через колесо группы."
L["Camera Features"] = "Функции камеры"
L["Crosshair Target"] = "Цель под прицелом"
L["Soft Target"] = "Мягкая цель"
L["Mouse Look is on"] = "Обзор мышью включён"
L["In combat"] = "В бою"
L["Talking to an NPC"] = "Разговор с NPC"
L["Any checked"] = "Любое из отмеченных"
L["All checked"] = "Все отмеченные"
L["Off"] = "Выкл."
L["Control relinquished to %s"] = "Управление передано: %s"
L["Disabled while Motion Sickness Protection is on"] =
  "Отключено, пока включена защита от укачивания"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Фиксирует курсор в позиции прицела и позволяет поворачивать камеру движением мыши без удержания правой кнопки."
L["Mouse Look Keybind"] = "Клавиша обзора мышью"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Нажатие — переключить, удержание — курсор."
L["Interact Keybind"] = "Клавиша взаимодействия"
L["Tap to interact."] = "Нажмите для взаимодействия."
L["Players"] = "Игроки"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Наведите прицел на игрока на секунду — HUD помощи покажет подсказку. Затем удерживайте клавишу, чтобы открыть его контекстное меню."
L["NPCs and objects"] = "NPC и объекты"
L["Interacts as normal with what you chose in Interact With."] =
  "Обычное взаимодействие с тем, что выбрано в «Взаимодействовать с»."
L["Interact With"] = "Взаимодействовать с"
L["What the Interact Key acts on."] =
  "На что действует клавиша взаимодействия."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Только то, что прямо под прицелом. Точнее, но нужно навестись."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Ваша цель, а без нее то, что игра выберет перед вами. Проще: точное наведение не нужно."
L["Flip Camera Keybind"] = "Клавиша разворота камеры"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Нажатие — разворот, удержание — взгляд назад."
L["Fixes a stuck cursor on macOS."] = "Исправляет зависший курсор в macOS."
L["Motion Sickness Protection"] = "Защита от укачивания"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "Не меняет настройки Blizzard от укачивания."
L["Turn Speed"] = "Скорость поворота"
L["How fast the camera turns in Mouse Look."] =
  "Скорость поворота камеры при обзоре мышью."
L["Closest the camera can zoom in. 0 turns it off."] =
  "Минимальное расстояние камеры. 0 — выкл."
L["Pitch Strength"] = "Сила наклона"
L["Shoulder Offset"] = "Смещение через плечо"
L["Moves the camera left or right of your character."] =
  "Сдвигает камеру влево или вправо."
L["Swap Shoulder Keybind"] = "Клавиша смены плеча"
L["Mirrors Shoulder Offset to the other side."] =
  "Переносит камеру на другое плечо."
L["Remember Last State"] = "Запоминать состояние"
L["On"] = "Вкл."
L["Initial Mouse Look State"] = "Начальное состояние Mouse Look"
L["Mouse Look's state after a loading screen."] =
  "Состояние обзора мышью после загрузки."
L["Vignette Shows When"] = "Виньетка появляется, когда"
L["Darkens the screen edges in these situations."] =
  "Затемняет края экрана в этих ситуациях."
L["Vignette Match"] = "Условие виньетки"
L["One situation is enough."] = "Достаточно одной ситуации."
L["Every checked situation at once."] =
  "Все отмеченные ситуации одновременно."
L["How the checked situations combine."] =
  "Как сочетаются отмеченные ситуации."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Любая выбранная цель"
L["Locked Target Only"] = "Только захваченная цель"
L["Soft Target (Blizzard)"] = "Мягкая цель (Blizzard)"
L["Hidden"] = "Скрыто"
L["Toggle"] = "Переключить"
L["Switch Target"] = "Сменить цель"
L["A UI Reload is required when making this change. Proceed?"] =
  "Для этого изменения требуется перезагрузка интерфейса. Продолжить?"
L["Create New Macro"] = "Создать новый макрос"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Напишите макрос, начинающийся с вашей преддиректории наведения по прицелу."
L["Unavailable in combat."] = "Недоступно в бою."
L["Drag to a button on your action bars to use."] =
  "Перетащите на кнопку панели команд, чтобы использовать."
L["Right-click to edit"] = "ПКМ — изменить"
L["+%d more in /macro"] = "Ещё %d в /macro"
L["Reticle Targeting Macros"] = "Макросы наведения по прицелу"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Ваши собственные макросы не получают наведение по прицелу. Создайте их здесь и перетащите на панели."
L["Reticle Targeting"] = "Наведение по прицелу"
L["Reticle Targeting Behavior"] = "Поведение наведения по прицелу"
L["RETICLE TARGETING"] = "НАВЕДЕНИЕ ПО ПРИЦЕЛУ"
L["TARGETING EDITORS"] = "РЕДАКТОРЫ НАВЕДЕНИЯ"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Включает выбор целей наведением и точное размещение заклинаний по земле и массовых умений."
L["Aim at units to target them, instead of Tab."] =
  "Цели выбираются прицелом, а не клавишей Tab."
L["Standard"] = "Обычное"
L["Strict Crosshair"] = "Строгий прицел"
L["Tab-targeting as the game normally does it."] =
  "Выбор целей клавишей Tab, как в игре."
L["Switching to or from Off reloads the UI."] =
  "При переключении на «Выкл.» и обратно интерфейс перезагружается."
L["Click Casting Only"] = "Только Click Casting"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Наведение по прицелу только для привязок Click Casting."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Включите, если панелями команд управляет другой аддон или наведение по прицелу вызывает проблемы совместимости: тогда ваши клавиши не изменяются. С Bartender4, Dominos или ElvUI включается само."
L["Start Auto Attack With Abilities"] = "Автоатака со способностями"
L["Harmful abilities also start auto attack."] =
  "Атакующие способности начинают автоатаку."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Применение вредоносной способности клавишей выбора цели прицелом также начинает автоатаку, даже если саму способность пока нельзя применить."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Автоатаки могут прервать эффекты контроля, например «Ошеломление» или «Превращение», и раскрыть незаметность."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Наводите прицел на существ, чтобы выбирать их целью, с некоторой свободой: если под прицелом никого нет, игра может выбрать врага перед вами (мягкий выбор цели)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Нужно точно наводиться на врагов: запасного выбора нет, и без враждебной цели ваши атаки не срабатывают."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "Макросы, написанные вручную, не получают это наведение. Создавайте их в «Конструкторе макросов» — он добавит его за вас."
L["Your custom targeting preline is in use"] =
  "Используется ваша собственная строка наведения"
L["Excluded Spells"] = "Исключённые заклинания"
L["Spells that ignore Reticle Targeting."] =
  "Заклинания, игнорирующие наведение по прицелу."
L["Cast At Crosshair"] = "Применять в прицел"
L["Ground spells to cast at the crosshair location."] =
  "Заклинания по земле, применяемые в точку прицела."
L["TARGET LOCK"] = "ЗАХВАТ ЦЕЛИ"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Захватывайте цель, чтобы случайно не сменить её, и переключайтесь между целями, чтобы выделять нужные."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Внимание: захват цели использует вашу цель фокуса. Всё, что меняет фокус, будет ему мешать."
L["Target Lock Keybind"] = "Клавиша захвата цели"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Фиксирует прицел на одной цели."
L["Cycle Lock - Next"] = "Смена захвата — следующая"
L["Moves Target Lock to the next nearby target."] =
  "Захватывает следующую цель поблизости."
L["Cycle Lock - Previous"] = "Смена захвата — предыдущая"
L["Moves Target Lock to the previous nearby target."] =
  "Захватывает предыдущую цель поблизости."
L["Target Lock Behavior"] = "Поведение захвата цели"
L["What the Target Lock key does when you press it."] =
  "Что делает клавиша захвата цели при нажатии."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Захватывает вашу цель или цель под прицелом. Повторное нажатие снимает захват."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Захватывает цель под прицелом, заменяя текущий захват. Нажатие, когда под прицелом ничего нет, снимает захват. Если навести прицел на уже захваченную цель, захват сохраняется."
L["Auto Target Lock"] = "Автозахват цели"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Притягивает камеру к захваченной цели, удерживая её в фокусе. Работает только с враждебными целями."
L["TARGETING INDICATORS"] = "ИНДИКАТОРЫ ЦЕЛИ"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Визуальные индикаторы, выделяющие цели в мире для лучшего распознавания."
L["Target Outline"] = "Контур цели"
L["Show an outline effect on your target."] =
  "Показывает контур вокруг вашей цели."
L["Only available on Retail"] = "Доступно только в Retail"
L["Selection Circle"] = "Круг выделения"
L["Which target gets Blizzard's selection circle."] =
  "Какой цели достаётся круг выделения Blizzard."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "Круг под любой выбранной целью, вражеской или дружественной."
L["The circle only under your Target Lock."] =
  "Круг только под вашей захваченной целью."
L["Leaves it to the game."] = "Оставляет это игре."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "Blizzard выбирает мягкую цель из сектора перед моделью персонажа. Положение прицела и смещение через плечо не учитываются."
L["No selection circle."] = "Круг выделения не показывается."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Прицел"
L["CROSSHAIR"] = "ПРИЦЕЛ"
L["SITUATIONAL CROSSHAIR"] = "СИТУАТИВНЫЙ ПРИЦЕЛ"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Динамический прицел, реагирующий на цели и состояния боя, повышает точность и направляет наведение по прицелу."
L["Enable Crosshair"] = "Включить прицел"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Показывает реагирующий прицел при обзоре мышью."
L["Cast Feedback"] = "Отклик на применение"
L["Crosshair provides visual feedback while casting."] =
  "Прицел реагирует на применение заклинаний."
L["Inactive"] = "Неактивен"
L["Scale"] = "Масштаб"
L["Scales the size of the crosshair."] = "Масштабирует размер прицела."
L["Vertical Position"] = "Вертикальное положение"
L["Move the crosshair up or down from screen center."] =
  "Смещает прицел вверх или вниз от центра экрана."
L["ASSIST HUD"] = "HUD ПОМОЩИ"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "HUD, подсказывающий порядок заклинаний при наведении на врагов и показывающий подсказки взаимодействия."
L["Next-cast Suggestion"] = "Подсказка следующего заклинания"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Следующее заклинание от помощника по бою."
L["Always"] = "Всегда"
L["Only In Combat"] = "Только в бою"
L["Hold"] = "Удерж."
L["Interactable Name"] = "Название объекта"
L["Position"] = "Положение"
L["Which side of the crosshair the HUD appears on."] =
  "С какой стороны от прицела появляется HUD."
L["Left"] = "Слева"
L["Right"] = "Справа"
L["Scales the size of the HUD."] = "Масштабирует размер HUD."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Измененные действия Blizzard"
L["Blizzard Actions"] = "Действия Blizzard"
L["Base"] = "Базовый"
L["Shift"] = "Shift"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "Сбросить цель"
L["Target Crosshair"] = "Цель под прицелом"
L["Clear Focus"] = "Сбросить фокус"
L["Start Attack"] = "Начать атаку"
L["Lock and Attack"] = "Зафиксировать цель и атаковать"
L["Pet Attack"] = "Атака питомца"
L["Toggle Focus Enemy"] = "Переключить фокус (враг)"
L["Run MACRO"] = "Запустить MACRO"
L["— none —"] = "— нет —"
L["Override this click during Mouse Look."] =
  "Заменяет этот щелчок во время обзора мышью."
L["Action"] = "Действие"
L["Macro"] = "Макрос"
L["Select a macro"] = "Выберите макрос"
L["No targeting"] = "Без наведения"
L["Left Click"] = "Левый щелчок"
L["Right Click"] = "Правый щелчок"
L["Shift + Left Click"] = "Shift + Левый щелчок"
L["Shift + Right Click"] = "Shift + Правый щелчок"
L["Ctrl + Left Click"] = "Ctrl + Левый щелчок"
L["Ctrl + Right Click"] = "Ctrl + Правый щелчок"
L["Alt + Left Click"] = "Alt + Левый щелчок"
L["Alt + Right Click"] = "Alt + Правый щелчок"
L["Click Casting"] = "Применение по щелчку"
L["CLICK CASTING"] = "ПРИМЕНЕНИЕ ПО ЩЕЛЧКУ"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Назначьте действия-замены на левый и правый щелчок, действующие во время обзора мышью."
L["Account-Wide Binds"] = "Привязки для всей учетной записи"
L["Share Click Casting binds across all characters."] =
  "Общие привязки щелчков для всех персонажей."
L["Click Binds"] = "Привязки щелчков"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "У базового режима, Shift, Ctrl и Alt есть свои действия для левого и правого щелчка."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Колеса радиального меню"
L["Forever"] = "Forever"
L["Minimal"] = "Минимализм"
L["Clear Slice"] = "Очистить сектор"
L["Add Action"] = "Добавить действие"
L["Make First"] = "Сделать первым"
L["Remove Action"] = "Удалить действие"
L["A slice holds up to %d actions."] = "Максимум действий в секторе: %d."
L["Right-click to remove this slice."] =
  "Правый щелчок удаляет этот сектор."
L["Right-click to remove this action."] =
  "Правый щелчок удаляет это действие."
L["Action %d of %d. Scroll to see the others."] =
  "Действие %d из %d. Прокрутите колесико, чтобы увидеть остальные."
L["UI Actions"] = "Действия интерфейса"
L["Emotes"] = "Эмоции"
L["Commands"] = "Команды"
L["Markers"] = "Метки"
L["Slice"] = "Сектор"
L["Choose an action"] = "Выберите действие"
L["Presets"] = "Шаблоны"
L["New Wheel"] = "Новое колесо"
L["Wheel"] = "Колесо"
L["You can have up to %d wheels."] = "Можно создать не более %d колес."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Это нельзя поместить на колесо. Используйте заклинание, предмет, игрушку, средство передвижения или макрос."
L["Replace %s"] = "Заменить: %s"
L["Click to replace the shown action or manage the slice."] =
  "Щелкните, чтобы заменить показанное действие или настроить сектор."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Щелкните «+», чтобы добавить еще одно действие, или перетащите сюда заклинание, предмет, игрушку, средство передвижения или макрос."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Добавляет в сектор еще одно действие (занято %d из %d). При открытом колесе наведитесь на сектор и крутите колесо мыши, чтобы переключаться между действиями."
L["Empty Slice"] = "Пустой сектор"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Перетащите сюда заклинание, предмет, игрушку, средство передвижения или макрос либо щелкните, чтобы задать действие. Пустые секторы в колесо не попадают."
L["A wheel needs at least one slice."] =
  "Колесо должно содержать хотя бы один сектор."
L["Click to rename this wheel"] =
  "Щелкните, чтобы переименовать колесо"
L["Previous wheel"] = "Предыдущее колесо"
L["Next wheel"] = "Следующее колесо"
L["Click to select this wheel, drag to reorder"] =
  "Щелчок выбирает колесо, перетаскивание меняет порядок"
L["Add Slice"] = "Добавить сектор"
L["A wheel holds up to %d slices."] =
  "На колесе может быть не более %d секторов."
L["Remove Wheel"] = "Удалить колесо"
L["Deletes this wheel and all of its slices."] =
  "Удаляет это колесо и все его секторы."
L["You need at least one wheel."] = "Нужно хотя бы одно колесо."
L["Remove this wheel and all of its slices?"] =
  "Удалить это колесо и все его секторы?"
L["Add Wheel"] = "Добавить колесо"
L["Pick a preset wheel or a blank one."] =
  "Выберите готовое колесо или пустое."
L["Add an action"] = "Добавить действие"
L["Click a slice's + (up to %d per slice)."] =
  "Щёлкните «+» на секторе (до %d на сектор)."
L["See actions"] = "Просмотр действий"
L["Scroll over the slice."] = "Крутите колесо мыши над сектором."
L["Replace"] = "Заменить"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Щёлкните сектор или перетащите на него заклинание, предмет, игрушку, транспорт или макрос."
L["Reorder"] = "Изменить порядок"
L["Drag a slice around the wheel."] = "Перетащите сектор по кругу."
L["Remove"] = "Удалить"
L["Right-click."] = "Правый щелчок."
L["RADIAL MENU"] = "РАДИАЛЬНОЕ МЕНЮ"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Создавайте колеса быстрого доступа для заклинаний, предметов, макросов, эмоций и ярлыков интерфейса."
L["Radial Menu Keybind"] = "Клавиша радиального меню"
L["Hold to open, aim, then release."] =
  "Удерживайте, чтобы открыть, наведите и отпустите."
L["Radial Menu Style"] = "Стиль радиального меню"
L["Choose the appearance of the Radial Menu wheels."] =
  "Выберите внешний вид колес радиального меню."
L["Radial Menu Scale"] = "Масштаб радиального меню"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Изменяет размер радиального меню и колеса группы."
L["Party Wheel Spells"] = "Заклинания колеса группы"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Полезные заклинания, открывающие колесо выбора цели из группы, пока удерживается их клавиша."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Если разблокировать вручную, так и останется, пока условие не станет ложным, а затем снова истинным."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Если заблокировать вручную, так и останется, пока условие не станет ложным, а затем снова истинным."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "Срабатывает, когда заклинание попадает по врагу под прицелом. Для лекарских специализаций включено по умолчанию."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "Динамический наклон наклоняет камеру при ее движении. Чем меньше значение, тем слабее наклон и тем выше персонаж на экране."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "При переключении окон игра может не отпустить курсор. Эта клавиша включает и отключает обзор мышью, освобождая его."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Прокрутка при наведении на сектор переключает его действия. В остальных местах она меняет колесо."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "Перед этими заклинаниями цель не выбирается, поэтому они применяются так, как обычно решает игра, чаще всего на текущую цель."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Одно нажатие применяет заклинание в точке прицела, без выбора области кругом. Добавляйте только заклинания по площади на земле."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Разместите заклинания поддержки на этой странице. При выходе из режима поддержки вы вернетесь на страницу 1."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "При выходе из режима поддержки возвращаются обычные настройки индикаторов здоровья."
L["Flick and release"] = "Сдвинуть и отпустить"
L["Casts on that party member."] =
  "Применяет на этого участника группы."
L["Return to center"] = "Вернуться в центр"
L["Casts on yourself."] = "Применяет на вас."
L["Tap"] = "Короткое нажатие"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Применяет на дружественную цель, а если её нет, то на вас."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Редактируйте секторы каждого колеса, переименовывайте колеса, добавляйте и удаляйте их."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Сверху"
L["Bottom"] = "Снизу"
L["Ally Cycle"] = "Смена союзника"
L["ALLY CYCLE"] = "СМЕНА СОЮЗНИКА"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Бесшовный бой и поддержка: полезные заклинания направляются на союзников, а вредоносные остаются на враге под прицелом."
L["Ally Cycle - Next"] = "Смена союзника – Следующий"
L["Target the next group member."] =
  "Выбирает следующего участника группы."
L["Ally Cycle - Previous"] = "Смена союзника – Предыдущий"
L["Target the previous group member."] =
  "Выбирает предыдущего участника группы."
L["Your Pet"] = "Ваш питомец"
L["Keep Ally After Harm"] = "Сохранять союзника после атаки"
L["Re-targets your ally after a harmful spell."] =
  "Снова берёт союзника после атакующего заклинания."
L["Disabled while Auto Target Lock is on"] =
  "Отключено, пока включен автоматический захват цели"
L["Show Ally HUD"] = "Показывать HUD союзника"
L["Scales the size of the Ally HUD."] =
  "Масштабирует размер HUD союзника."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Режим поддержки"
L["Support Mode Self-Cast"] = "Режим поддержки: применение к себе"
L["support mode keybinding"] = "привязка режима поддержки"
L["support mode self-cast keybinding"] =
  "привязка применения к себе в режиме поддержки"
L["SUPPORT MODE"] = "РЕЖИМ ПОДДЕРЖКИ"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Режим поддержки: при включении переключает основную панель команд на выбранную страницу панели поддержки. При применении по щелчку полезные заклинания с этой страницы могут выбирать целью дружественного юнита под прицелом."
L["Support Mode Keybind"] = "Клавиша режима поддержки"
L["Self-Cast Keybind"] = "Клавиша применения к себе"
L["Hold to cast helpful click-casts on yourself."] =
  "Удерживайте: полезные заклинания по клику идут на вас."
L["Your target and Target Lock don't change."] =
  "Ваша цель и захват цели не меняются."
L["Prioritize Crosshair Target"] = "Приоритет цели под прицелом"
L["Favors the ally under your crosshair."] =
  "Отдает приоритет союзнику под прицелом."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "Союзник под прицелом важнее вашей дружественной цели, например выбранной через смену союзника."
L["Your selected target comes first."] = "Сначала выбранная цель."
L["Tap to toggle Support Mode on or off."] =
  "Нажатие переключает режим поддержки."
L["Hold Support Mode Key"] = "Удерживать клавишу режима поддержки"
L["Support Mode stays on only while you hold its key."] =
  "Режим поддержки включён, только пока вы удерживаете его клавишу."
L["Support Mode turns on when you press the key and off when you release it."] =
  "Режим поддержки включается при нажатии клавиши и выключается, когда вы её отпускаете."
L["Each press turns Support Mode on or off."] =
  "Каждое нажатие включает или выключает режим поддержки."
L["Support Bar Page"] = "Страница панели поддержки"
L["The action bar shown in Support Mode."] =
  "Панель команд, показываемая в режиме поддержки."
L["Don't Swap"] = "Не менять"
L["Page %d"] = "Страница %d"
L["Requires Reticle Targeting"] = "Требуется наведение по прицелу"
L["Support"] = "Поддержка"
L["Nameplates"] = "Индикаторы здоровья"
L["Which nameplates show in Support Mode."] =
  "Какие индикаторы здоровья видны в режиме поддержки."
L["Don't Change"] = "Не менять"
L["Friendly Only"] = "Только дружественные"
L["Friendly and Enemy"] = "Дружественные и вражеские"
L["Hide All"] = "Скрыть все"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Авторазблокировка"
L["AUTO UNLOCK"] = "АВТОРАЗБЛОКИРОВКА"
L["INTERACTION"] = "ВЗАИМОДЕЙСТВИЕ"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Выберите, как клавиша взаимодействия работает с целью под прицелом."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Сам освобождает курсор, когда он нужен: открытые окна, сигналы, чат или некоторые средства передвижения."
L["Unlock Mounts"] = "Транспорт для разблокировки"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Пока вы едете на одном из этих средств передвижения, курсор остаётся освобождённым."
L["Extra Windows"] = "Дополнительные окна"
L["Other windows that free your cursor while open."] =
  "Другие окна, освобождающие курсор, пока открыты."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Дополнительно"
L["SOUNDS"] = "ЗВУКИ"
L["Control the sound cues used by some of the other features."] =
  "Управление звуковыми сигналами, которые используют другие функции."
L["Lua code that keeps Mouse Look on while true."] =
  "Код Lua, который держит обзор мышью включенным, пока истинен."
L["Lock Once"] = "Заблокировать однократно"
L["Acts only when the condition first turns true."] =
  "Срабатывает, когда условие становится истинным."
L["Lua code that keeps Mouse Look off while true."] =
  "Код Lua, который держит обзор мышью выключенным, пока истинен."
L["Unlock Once"] = "Разблокировать однократно"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Меняет вид прицела, пока верно пользовательское условие Lua."
L["Edit"] = "Изменить"
L["Situational Appearance"] = "Внешний вид по ситуации"
L["Crosshair textures used while that condition is true."] =
  "Текстуры прицела, пока это условие истинно."
L["Situational Condition"] = "Условие по ситуации"
L["Lua code that switches to the Situational Appearance while true."] =
  "Код Lua, который включает ситуативный вид, пока истинен."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Изменение стандартных CVar наведения по прицелу и преднастроек макросов наведения в Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Внимание: изменение этих значений может нарушить наведение по прицелу и захват цели."
L["Reticle Targeting CVar Editor"] = "Редактор CVar наведения по прицелу"
L["Targeting Macro Prelines Editor"] =
  "Редактор преднастроек макросов наведения"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Назад"
L["Next"] = "Далее"
L["Finish"] = "Готово"
L["Skip tour"] = "Пропустить обзор"
L["Learn more about this feature"] = "Узнать больше об этой функции"
L["Assist HUD"] = "HUD помощника"
L["Target Lock"] = "Захват цели"
L["Party Wheel"] = "Колесо группы"
L["Set a Mouse Look key"] = "Назначьте клавишу обзора мышью"
L["Set an Interact key"] = "Назначьте клавишу взаимодействия"
L["Set a Target Lock key"] = "Назначьте клавишу захвата цели"
L["Set a Cycle Lock - Next key"] =
  "Назначьте клавишу «Смена захвата – Следующий»"
L["Set a Cycle Lock - Previous key"] =
  "Назначьте клавишу «Смена захвата – Предыдущий»"
L["Set a Radial Menu key"] = "Назначьте клавишу радиального меню"
L["Set an Ally Cycle - Next key"] =
  "Назначьте клавишу «Смена союзника – Следующий»"
L["Set an Ally Cycle - Previous key"] =
  "Назначьте клавишу «Смена союзника – Предыдущий»"
L["Set a Support Mode key"] = "Назначьте клавишу режима поддержки"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Режим поддержки: при включении переключает основную панель команд на выбранную {страницу панели поддержки}. При {применении по щелчку} {полезные заклинания} с этой страницы могут выбирать целью дружественного юнита под прицелом.\n\nНазначьте клавишу."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Включение или выключение наведения по прицелу перезагружает интерфейс."
L["Needs Reticle Targeting."] = "Требуется наведение по прицелу."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "Как работают клавиши:\n• {Нажмите} клавишу Mouse Look, чтобы включить или выключить его\n• {Удерживайте} её, чтобы освободить курсор на время удержания\n• {Нажмите} клавишу взаимодействия, чтобы взаимодействовать с целью прицела\n• {Удерживайте} её на игроке, чтобы открыть его меню"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "Созданные макросы обновляются автоматически при изменении настроек наведения.\n\nУчтите, что длина макроса ограничена 255 символами."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Захват цели использует фокус игры, поэтому другие аддоны или макросы, задающие фокус, будут мешать.\n• Прицел становится неподвижной точкой, а метка следует за закреплённой полоской имени; шестерёнка рядом с «{Метка захвата цели}» перемещает её\n• Заклинания через наведение по прицелу по-прежнему идут в закреплённую цель\n• {Автозахват цели} сам закрепляет врага, которого вы атакуете; {Враги + союзники (Режим поддержки)} закрепляет в этом режиме и союзника, которого вы лечите"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "Колесо показывает по 8 участников на странице с портретом, здоровьем и ролью; {прокрутка} переключает страницы. Мёртвые, не в сети и находящиеся вне зоны досягаемости участники затемнены, а тех, кто не в сети, выбрать нельзя.\n\nЗаклинания, которых нет в этом списке, применяются как обычно. {Esc} или {правый щелчок} закрывает колесо без применения."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Освобождать курсор при}: выберите, что освобождает курсор — открытые окна, удерживаемая клавиша сигнала или ввод в чате.\n\nДва списка позволяют добавить своё:\n• {Транспорт для разблокировки}: транспорт, работающий как торговец, чтобы курсор был свободен, пока вы им пользуетесь\n• {Дополнительные окна}: любое другое окно; введите название для поиска или найдите его кнопкой осмотра\n\nДля полностью своих правил на вкладке «Дополнительно» можно задать условие на Lua."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Пока режим включён, полезное заклинание на кнопке быстрого применения кликом идёт первому из существующих:\n• Ваш союзник с {Захват цели}\n• Ваша дружественная цель (например, выбранная через {Смена союзника})\n• Союзник под прицелом\n• Союзник перед вами\n\n{Приоритет цели под прицелом} ставит союзника под прицелом перед дружественной целью. Если союзника нет, настройка игры «Применять на себя» решает, попадёт ли заклинание на вас.\n\nВредоносные заклинания по-прежнему бьют по врагам, а {Индикаторы здоровья} выбирает, какие индикаторы показывать. Всё работает в бою."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "Наведение по прицелу выбирает только {врагов}. Полезные заклинания сохраняют вашу дружественную цель, поэтому для союзников используйте {Смена союзника}, {Режим поддержки} или {Колесо группы}.\n\nТакже стоит знать:\n• Заклинаниям на кнопках с макросами нужен макрос из раздела {Конструктор макросов} ниже\n• Заклинания из {Исключённые заклинания} пропускают логику наведения\n• {Автозахват цели} на вкладке «Захват цели» захватывает атакуемого врага, чтобы прицел перестал переключаться"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Обычно заклинание, применяемое на землю через наведение по прицелу, временно отключает обзор мышью, чтобы вы могли указать место вручную. Заклинания из этого списка вместо этого автоматически применяются на землю в точке прицела.\n\nТипичные примеры — {Снежная буря}, {Героический прыжок} или {Смерть и разложение}. Если заклинание на землю по-прежнему отключает Mouse Look, чтобы вы указали место, добавьте его сюда."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Привязки работают только при включённом обзоре мышью. При включённом наведении по прицелу назначенное заклинание сначала целится во врага под прицелом, а полезные сохраняют вашу дружественную цель.\n\n{Привязки для всей учетной записи} дают один набор привязок всем вашим персонажам."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "В каждом колесе до {8 секторов}, в каждом секторе до {5 действий}, всего можно держать до {5 колёс}. В редакторе ниже:\n• Щелкните «{+}» на секторе, чтобы добавить еще одно действие\n• {Щелкните} сектор, чтобы выбрать ярлык или эмоцию вместо показанного действия\n• {Перетащите} на него заклинание, предмет, средство передвижения или макрос, чтобы добавить его\n• {Прокрутите колесико} над ним, чтобы увидеть другие действия\n• {Правой кнопкой} уберите показанное действие или сектор\n• Перетащите, чтобы переместить\n\n{Esc} или {правая кнопка} при открытом колесе отменяет, ничего не используя."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Курсор фиксируется в центре экрана, а направление задается движением мыши, без удержания правой кнопки.\n\nНазначьте {клавишу переключения} и {клавишу взаимодействия} с тем, на что вы целитесь."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Реактивный полностью настраиваемый прицел, который подстраивается под вашу цель и состояние боя."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Наведите прицел на врага, и HUD рядом с прицелом предложит {следующее заклинание} и покажет его клавишу.\n\nНаведите на объект взаимодействия, и HUD покажет его {название} и вашу {клавишу взаимодействия}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Выбирайте врагов, просто наводя на них прицел, и применяйте заклинания по площади точно туда, куда указывает прицел, без выбора по Tab."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Заклинания по площади, которые нужно применять в точку прицела.\n\nВведите {название или ID заклинания}, чтобы добавить его."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "Кнопки действий, являющиеся макросами, не могут сами наследовать наведение по прицелу.\n\nНажмите {+}, чтобы открыть {Конструктор макросов}, напишите там макрос, и логика наведения добавится автоматически.\n\nЗатем перетащите его из этого списка на панели команд; {щелкните правой кнопкой} по значку, чтобы изменить его."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Захватите цель одним нажатием, чтобы прицел перестал переключаться. Пока цель захвачена, клавиши смены переходят к ближайшим врагам, а в режиме поддержки — к ближайшим союзникам.\n\n{Поведение захвата цели} определяет, снимает ли повторное нажатие захват ({Переключить}) или переносит его на то, что под прицелом ({Сменить цель}).\n\nНазначьте клавиши."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Превращайте щелчки мыши в действия в режиме обзора мышью, например применяйте заклинания с панели команд {левым и правым щелчком}.\n\nВыберите, что делает каждый щелчок, с {клавишей-модификатором} или без нее."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Колесо из ваших {заклинаний, предметов, макросов и ярлыков}, работающее в бою.\n\nУдерживайте клавишу, переместите мышь к сектору и отпустите, чтобы использовать его.\n\n{Прокрутите колесико}, чтобы листать действия выбранного сектора или переключать колеса."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Удерживайте клавишу {полезного заклинания} из этого списка, чтобы открыть колесо участников группы. Переместитесь к одному из них и отпустите, чтобы применить на него, или вернитесь в {центр}, чтобы применить на себя.\n\n{Коротко нажмите} клавишу, чтобы применить на дружественную цель, а если ее нет, то на себя.\n\nВведите {название или ID заклинания}, чтобы добавить его."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Переключайтесь между участниками группы в режиме обзора мышью: {полезные заклинания} идут союзнику, а {вредоносные} по-прежнему бьют врага.\n\n{HUD союзника} показывает, кто выбран.\n\nНазначьте клавиши смены."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "Обзор мышью приостанавливается, когда вы открываете {сумки, карту или другие окна}, а затем возобновляется.\n\nДобавьте {транспорт или дополнительные окна}, которые тоже должны его приостанавливать."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Что нового"
L["See what's new in this version"] =
  "Посмотрите, что нового в этой версии"
L["Link"] = "ссылка"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Скопируйте ссылку на %s (Ctrl+C) и вставьте ее в браузер."
L["Character-specific option."] =
  "Настройка для отдельного персонажа."
L["ON"] = "ВКЛ"
L["OFF"] = "ВЫКЛ"
L["Are you sure?"] = "Вы уверены?"
L["> Press key (ESC clears) <"] = "> Нажмите клавишу (ESC очищает) <"
L["WoW API Documentation"] = "Документация по API WoW"
L["Pick a frame on screen"] = "Выбрать окно на экране"
L["Pick a frame"] = "Выбрать окно"
L["Silence Alerts"] = "Отключить оповещения"
L["Debug Mode"] = "Режим отладки"
L["Reset to Defaults"] = "Сбросить настройки"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "Сбросить все настройки Action Combat Mode и перезагрузить интерфейс?"
L["Uninstall"] = "Удалить"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "Удалить Action Combat Mode?\n\nБудут восстановлены прежние настройки камеры и выбора цели, аддон будет отключен, а интерфейс перезагружен."
L["View the changelog"] = "Открыть список изменений"
L["Run the setup wizard again?"] = "Запустить мастер настройки снова?"
L["Run the setup wizard"] = "Запустить мастер настройки"
L["GitHub Repository"] = "Репозиторий GitHub"
L["Discord Server"] = "Сервер Discord"
L["%s · Section"] = "%s · Раздел"
L["Sidebar"] = "Боковая панель"
L["Search options..."] = "Поиск настроек..."
L["No matching options"] = "Подходящих настроек нет"
L["Section"] = "Раздел"
L["Tab"] = "Вкладка"
L["Color"] = "Цвет"
L["All Ranks"] = "Все уровни"
L["Type spell name or ID…"] = "Введите название или ID заклинания…"
L["Type mount name or spell ID…"] =
  "Введите название транспорта или ID заклинания…"
L["Type a frame name…"] = "Введите название окна…"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Аддон"
L["open"] = "открыто"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Щелкните окно, чтобы добавить его в список. Правая кнопка мыши или Esc отменяют выбор."
L["Line %d: %s"] = "Строка %d: %s"
L["Unknown API: %s - did you mean %s?"] =
  "Неизвестный API: %s – возможно, вы имели в виду %s?"
L["Unknown API: %s"] = "Неизвестный API: %s"
L["%s (+%d more)"] = "%s (еще +%d)"
L["Version: %s"] = "Версия: %s"
L["Use the button below to open Action Combat Mode options."] =
  "Нажмите кнопку ниже, чтобы открыть настройки Action Combat Mode."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "Также можно ввести |cff69ccf0/acm|r или |cff69ccf0/actioncombatmode|r в чате."
L["Open Options"] = "Открыть настройки"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d символов"
L["%s (over the macro limit)"] = "%s (превышен лимит макроса)"
L["Auto Target Lock: %s"] = "Автозахват цели: %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "Строгий прицел добавляет к вашим строкам символов: %d."
L["Preline: No Auto Lock"] = "Предстрока: без автозахвата"
L["Preline: Auto Lock"] = "Предстрока: автозахват"
L["Macro Composer"] = "Конструктор макросов"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "Предстрока наведения, соответствующая текущим настройкам наведения по прицелу, автоматически добавляется перед вашими строками как выделенная часть макроса. Чтобы изменить ее, используйте редактор предстрок в разделе «%s»."
L["Macro Name"] = "Название макроса"
L["Enter a macro name"] = "Введите название макроса"
L["Saved to your general macros."] =
  "Сохраняется в ваших общих макросах."
L["Saved to your character macros."] =
  "Сохраняется в макросах вашего персонажа."
L["Macro Text"] = "Текст макроса"
L["Delete Macro"] = "Удалить макрос"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "Удалить этот макрос? Все кнопки панелей команд, использующие его, будут очищены."
L["Save Macro"] = "Сохранить макрос"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "Предстрока должна содержать не более %d символов (нужно место для /click в пределах лимита макроса в 255)."
L["Inactive — Auto Target Lock is OFF"] =
  "Неактивно — автозахват цели ВЫКЛЮЧЕН"
L["Inactive — Auto Target Lock is ON"] =
  "Неактивно — автозахват цели ВКЛЮЧЕН"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Настройте предстроки наведения, добавляемые перед каждой способностью, когда включено наведение по прицелу.\n\n• Активна только та предстрока, которая соответствует текущим настройкам %s.\n• Не более %s символов на предстроку — макросы SecureActionButton ограничены %s; остальное зарезервировано для завершающей строки %s."
L["Use %s to reload and pick up edits."] =
  "Используйте %s, чтобы перезагрузить интерфейс и применить изменения."
L["Apply Changes"] = "Применить изменения"
L["Hostile"] = "Враждебные"
L["NPC"] = "НИП"
L["Player"] = "Игрок"
L["Object"] = "Объект"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Выберите вкладку, чтобы настроить цвет и прозрачность прицела при наведении на разные типы целей.\n\n• Анимации «%s» и «%s» используют цвет враждебных целей.\n• Неактивные состояния прицела используют базовый стиль."
L["Reset to Default"] = "Сбросить"
L["Reset All Colors"] = "Сбросить все цвета"
L["Show the inactive crosshair"] = "Показать неактивный прицел"
L["Show the active crosshair"] = "Показать активный прицел"
L["Show the mounted crosshair"] = "Показать прицел верхом"
L["Show the disabled crosshair"] = "Показать отключенный прицел"
L["Hide the inactive crosshair"] = "Скрыть неактивный прицел"
L["Hide the active crosshair"] = "Скрыть активный прицел"
L["Hide the mounted crosshair"] = "Скрыть прицел верхом"
L["Hide the disabled crosshair"] = "Скрыть отключенный прицел"
L["Nothing is drawn while you are not aiming at anything."] =
  "Пока вы ни на что не целитесь, ничего не отображается."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "Пока вы целитесь в цель или объект, ничего не отображается."
L["Nothing is drawn while you are mounted."] =
  "Пока вы в седле, ничего не отображается."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "Пока захват цели удерживает прицел, ничего не отображается."
L["Not aiming at anything"] = "Ни на что не наведен"
L["Aiming at a unit or object"] = "Наведен на цель или объект"
L["While you are mounted"] = "Пока вы в седле"
L["While Target Lock holds"] = "Пока активен захват цели"
L["SUPPORT"] = "ПОДДЕРЖКА"
L["Use a Support Mode crosshair"] =
  "Использовать прицел для режима поддержки"
L["Use the normal crosshair in Support Mode"] =
  "Использовать обычный прицел в режиме поддержки"
L["Support Mode keeps your Inactive and Active textures."] =
  "Режим поддержки сохраняет ваши текстуры «Неактивен» и «Активен»."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Пока включен режим поддержки, вместо «Неактивен» и «Активен»"
L["Brings back the texture you had before hiding it."] =
  "Возвращает текстуру, которая была до скрытия."
L["Crosshair Appearance"] = "Внешний вид прицела"
L["Reaction Colors"] = "Цвета реакции"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Выберите состояние, затем текстуру ниже или примените готовый набор для продуманного вида."
L["INACTIVE"] = "НЕАКТИВЕН"
L["ACTIVE"] = "АКТИВЕН"
L["MOUNTED"] = "В СЕДЛЕ"
L["DISABLED"] = "ОТКЛЮЧЕН"
L["PRESETS"] = "НАБОРЫ"
L["ALL TEXTURES"] = "ВСЕ ТЕКСТУРЫ"
L["Action Combat Mode (Reticle CVar Editor)"] =
  "Action Combat Mode (редактор CVar прицела)"
L["External change (CVAR_UPDATE)"] = "Внешнее изменение (CVAR_UPDATE)"
L["Description"] = "Описание"
L["Value"] = "Значение"
L["Default Value:"] = "Значение по умолчанию:"
L["Last Modified By:"] = "Последнее изменение:"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Дважды щелкните строку, чтобы изменить ее. Переопределения действуют для всей учетной записи и заменяют значения CombatMode по умолчанию."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Персонаж"
L["Spellbook"] = "Книга заклинаний"
L["Legacy"] = "Наследие"
L["Talents & Spellbook"] = "Таланты и книга заклинаний"
L["Talents"] = "Таланты"
L["World Map"] = "Карта мира"
L["All Bags"] = "Все сумки"
L["Professions"] = "Профессии"
L["Achievements"] = "Достижения"
L["Quest Log"] = "Журнал заданий"
L["Guild & Communities"] = "Гильдия и сообщества"
L["Group Finder"] = "Поиск группы"
L["Collections"] = "Коллекции"
L["Housing Dashboard"] = "Панель жилья"
L["Adventure Guide"] = "Путеводитель"
L["Calendar"] = "Календарь"
L["Friends & Social"] = "Друзья и общение"
L["ACM Options"] = "Настройки ACM"
L["Wave"] = "Помахать"
L["Dance"] = "Танцевать"
L["Cheer"] = "Ликовать"
L["Bow"] = "Поклониться"
L["Salute"] = "Салютовать"
L["Laugh"] = "Смеяться"
L["Flex"] = "Показать мускулы"
L["Roar"] = "Рычать"
L["Thank"] = "Благодарить"
L["Clap"] = "Хлопать"
L["Point"] = "Указать"
L["Cry"] = "Плакать"
L["Sit"] = "Сесть"
L["Kneel"] = "Встать на колено"
L["Reputation"] = "Репутация"
L["Currency"] = "Валюта"
L["Mount Journal"] = "Журнал ездовых животных"
L["Pet Journal"] = "Журнал питомцев"
L["Toy Box"] = "Игрушки"
L["Macros"] = "Макросы"
L["Hello"] = "Привет"
L["Bye"] = "Пока"
L["Applaud"] = "Аплодировать"
L["Shrug"] = "Пожать плечами"
L["Yes"] = "Да"
L["No"] = "Нет"
L["Kiss"] = "Поцеловать"
L["Flirt"] = "Флиртовать"
L["Rude"] = "Грубить"
L["Ready"] = "Готов"
L["Victory"] = "Победа"
L["Ready Check"] = "Проверка готовности"
L["Roll (1-100)"] = "Бросок (1-100)"
L["Reload UI"] = "Перезагрузить интерфейс"
L["Leave Party"] = "Покинуть группу"
L["Reset Instances"] = "Сбросить подземелья"
L["Pull Countdown (10s)"] = "Отсчет до пулла (10 с)"
L["Role Check"] = "Проверка ролей"
L["Convert to Raid"] = "Преобразовать в рейд"
L["Summon Random Mount"] = "Случайное верховое животное"
L["Take Screenshot"] = "Сделать снимок экрана"
L["Sheathe / Unsheathe Weapons"] = "Убрать / достать оружие"
L["Loot Spec: Current Spec"] = "Добыча: текущая специализация"
L["Invite Target"] = "Пригласить цель"
L["Focus Target"] = "Задать фокус"
L["Cancel Form"] = "Отменить облик"
L["Follow Target"] = "Следовать за целью"
L["Duel Target"] = "Вызвать на дуэль"
L["Inspect Target"] = "Осмотреть цель"
L["Toggle AFK"] = "Переключить AFK"
L["Toggle Do Not Disturb"] = "Переключить «Не беспокоить»"
L["Camp (Log Out)"] = "Лагерь (выход)"
L["Dismount"] = "Спешиться"
L["Leave Vehicle"] = "Покинуть транспорт"
L["Mark Target: %s"] = "Метка цели: %s"
L["Clear Target Mark"] = "Снять метку с цели"
L["World Marker: %s"] = "Метка на земле: %s"
L["Clear World Markers"] = "Убрать метки на земле"
L["Interface"] = "Интерфейс"
L["Misc"] = "Разное"
L["Wheel %d"] = "Круг %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] =
  "Список макросов вашего персонажа заполнен."
L["Your general macro list is full."] =
  "Список ваших общих макросов заполнен."
L["Cannot delete a macro while in combat."] = "Нельзя удалить макрос в бою."
L["Cannot save a macro while in combat."] =
  "Нельзя сохранить макрос в бою."
L["Enter a macro name."] = "Введите название макроса."
L["Macro names are limited to %d characters."] =
  "Название макроса не может быть длиннее %d символов."
L["Enter the macro text to run after the targeting preline."] =
  "Введите текст макроса, который выполнится после предстроки наведения."
L["Macro is %d characters over the %d limit."] =
  "Макрос превышает лимит на %d символов (лимит: %d)."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "Макрос «%s» больше не помещается с текущей предстрокой; измените его в разделе макросов наведения по прицелу."
L["Click to print URL to chat"] = "Нажмите, чтобы вывести ссылку в чат"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Звуки для"
L["Yourself"] = "Вы сами"
L["Other Players' Pets"] = "Питомцы других игроков"
L["Cycle Through"] = "Включать в смену"
L["UI panels open"] = "Открыты окна интерфейса"
L["Ping key held"] = "Удержание клавиши пинга"
L["Typing in chat"] = "Ввод текста в чат"
L["Unlock When"] = "Освобождать курсор при"
L["Interaction Prompts"] = "Подсказки взаимодействия"
L["Always shown"] = "Всегда показаны"
L["Hidden, hold %s to show"] = "Скрыты, удерживайте %s для показа"
L["Close windows when toggled on"] = "Закрывать окна при включении"
L["Sheath weapons"] = "Убирать оружие"
L["Pulse cursor when toggled off"] = "Мигать курсором при выключении"
L["When Mouse Look Toggles"] = "При переключении обзора мышью"
L["Tooltips In Mouse Look"] = "Подсказки в обзоре мышью"
L["Tooltip visibility while in Mouse Look."] =
  "Видимость подсказок при обзоре мышью."
L["Enemies"] = "Враги"
L["Enemies + allies (Support Mode)"] =
  "Враги + союзники (Режим поддержки)"
L["Nearest players"] = "Ближайшие игроки"
L["Nearest, including NPCs and pets"] = "Ближайшие, включая NPC и питомцев"
L["Group order"] = "Порядок группы"
L["Group order, including pets"] = "Порядок группы, включая питомцев"
L["Cycle Lock Order"] = "Порядок смены захвата"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Он показывается только при включённом Mouse Look, а его цвет следует за целью прицела. {Отклик на применение} заставляет его реагировать при применении заклинаний.\n\nШестерёнка рядом с «{Включить прицел}» меняет текстуры и {Цвета реакции}.\n\nПри активном захвате цели он становится неподвижной точкой, а режим поддержки использует свою текстуру."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Наведите прицел на игрока на секунду, и {Подсказки взаимодействия} покажут его; удерживайте клавишу взаимодействия, чтобы открыть его меню.\n\nПока там отмечены и {NPC}, и {Объекты}, значки взаимодействия Blizzard скрыты, чтобы не видеть их дважды."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "Смена пропускает участников не в сети и находящихся в другой зоне.\n• {Включать в смену} добавляет в цикл вас и питомцев\n• {Сохранять союзника после атаки} оставляет союзника после вредоносного заклинания\n• {HUD союзника} также показывает здоровье и роль\n\nВ режиме поддержки выбранный вами союзник важнее цели под прицелом, если не включено {Приоритет цели под прицелом}."

-- Distance sliders.
L["Distance"] = "Расстояние"
L["Distance between the HUD and the crosshair."] =
  "Расстояние между HUD и прицелом."
L["Distance between the Ally HUD and the crosshair."] =
  "Расстояние между HUD союзника и прицелом."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] =
  "Выберите, для каких функций воспроизводятся звуки."
L["Turning Mouse Look on and off."] =
  "Включение и выключение обзора мышью."
L["Setting, clearing and cycling a Target Lock."] =
  "Установка, снятие и смена захвата цели."
L["Aiming and picking on Radial Menu wheels."] =
  "Наведение и выбор на колёсах радиального меню."
L["Ally Cycle moving to another ally."] =
  "Смена союзника переходит к другому союзнику."
L["Who else Ally Cycle can stop on besides your group."] =
  "Кого ещё, кроме группы, выбирает смена союзника."
L["Includes you in the cycle."] = "Включает вас в цикл."
L["Includes your own pet, after the group."] =
  "Включает вашего питомца после группы."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Включает питомцев всех остальных в группе или рейде после группы."
L["Shows a unit frame for the selected group member."] =
  "Показывает рамку выбранного участника группы."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Положение HUD союзника относительно прицела."
L["Shows a prompt when you aim at something interactable."] =
  "Подсказка при наведении на интерактивный объект."
L["NPCs"] = "NPC"
L["Objects"] = "Объекты"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Показывает подсказку для торговцев, квестодателей, трупов и других существ."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Показывает подсказку для трав, руды, сундуков, почтовых ящиков и других объектов."
L["Release the cursor automatically in these situations."] =
  "Автоматически освобождает курсор в этих ситуациях."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Освобождает курсор, пока открыто окно игры, и возобновляет обзор мышью после его закрытия."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Освобождает курсор, пока удерживается клавиша пинга, чтобы свободно навести пинг."
L["Releases the cursor while you type in chat."] =
  "Освобождает курсор во время ввода текста в чат."
L["How much the camera tilts. 0 keeps it level."] =
  "Сила наклона камеры. 0 — без наклона."
L["Extra actions when Mouse Look turns on or off."] =
  "Действия при переключении обзора мышью."
L["Closes every open window when Mouse Look turns on."] =
  "Закрывает все открытые окна при включении обзора мышью."
L["Sheaths your weapons together with Mouse Look."] =
  "Убирает оружие вместе с обзором мышью."
L["Flashes the cursor when Mouse Look turns off."] =
  "Мигает курсором при выключении обзора мышью."
L["Locks targets you attack or heal."] =
  "Захватывает цели, которые вы бьёте или лечите."
L["Target Lock only engages when you press its key."] =
  "Захват цели включается только по нажатию его клавиши."
L["Switching between Off and the other options reloads the UI."] =
  "Переключение между «Выкл.» и другими вариантами перезагружает интерфейс."
L["Locks the enemy you attack."] =
  "Захватывает врага, которого вы атакуете."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "Также захватывает союзника, которого вы лечите в режиме поддержки. Вредоносные заклинания там никогда не захватывают автоматически."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Как клавиши смены захвата выбирают союзника."
L["The closest players."] = "Ближайшие игроки."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Пока NPC и питомцы исключены, именные таблички дружественных питомцев скрыты."
L["The closest friendly units, including NPCs and pets."] =
  "Ближайшие дружественные цели, включая NPC и питомцев."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "Порядок вашей группы или рейда. Первое нажатие захватывает первого участника (следующая) или последнего (предыдущая)."
L["Group order, with pets after the group."] =
  "Порядок группы, питомцы идут после группы."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Удержание для меню игрока"
L["Hold the Interact Key on a player for their menu."] =
  "Удержание на игроке открывает его меню."
L["Shows the prompt after aiming at a player for one second."] =
  "Показывает подсказку после секунды наведения на игрока."
L["Apply Shoulder Offset"] = "Применять смещение через плечо"
L["Whether the offset stays on when Mouse Look is off."] =
  "Остаётся ли смещение, когда обзор мышью выключен."
L["Shoulder Offset stays constant at all times."] =
  "Смещение через плечо всегда остаётся неизменным."
L["Only In Mouse Look"] = "Только в обзоре мышью"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "При выключении обзора мышью смещение через плечо плавно возвращается к 0."
L["Pull camera to target"] = "Наводить камеру на цель"
L["Hide Blizzard focus frame"] = "Скрыть рамку фокуса Blizzard"
L["While Locked"] = "Пока цель захвачена"
L["Optional extras that go with Target Lock."] =
  "Необязательные дополнения к захвату цели."
L["Marks the locked target's nameplate."] =
  "Помечает индикатор захваченной цели."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Требуется наведение по прицелу. Отключено, пока включена защита от укачивания"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Скрывает рамку фокуса Blizzard. Фокус и захват цели сохраняются."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Метка захвата цели"
L["Marker Position"] = "Положение метки"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Перетащите метку туда, где она должна отображаться на индикаторе здоровья захваченной цели."
L["Locked Target"] = "Захваченная цель"
L["X: %d   Y: %d"] = "X: %d   Y: %d"
