---------------------------------------------------------------------------------------
--  Locales/zhTW.lua — LOCALES — Chinese (Traditional) strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the zhTW client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "zhTW", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "zhTW" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "歡迎使用 Action Combat Mode！"
L["The configuration panel will open after you close this message."] =
  "關閉此訊息後將開啟設定面板。"
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "你可以隨時使用 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r 重新開啟。"
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090若要還原先前的設定，請使用選項面板中的|cffff5555解除安裝|r按鈕。|r"
L["Mouse Look"] = "滑鼠視角"
L["Flip Camera"] = "翻轉鏡頭"
L["Swap Shoulder"] = "切換肩部視角"
L["Reset Mouse Look"] = "重設滑鼠視角"
L["Ally Cycle Next"] = "友方循環：下一個"
L["Ally Cycle Previous"] = "友方循環：上一個"
L["Toggle Focus Target"] = "切換焦點目標"
L["Cycle Focus Next"] = "焦點循環：下一個"
L["Cycle Focus Previous"] = "焦點循環：上一個"
L["Radial Menu"] = "輪盤選單"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "按鍵綁定變更"
L["deferred %s until combat ends."] = "%s已延後到戰鬥結束後。"
L["failed to apply %s: %s"] = "套用%s失敗：%s"
L["applied deferred binding updates."] = "已套用延後的按鍵綁定更新。"
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50偵測到 %s！|r 正在移交轉向速度、肩部視角和動態俯仰。"
L["Cannot uninstall while in combat."] = "戰鬥中無法解除安裝。"
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "已還原你先前的鏡頭/目標設定與預設的滑鼠鏡頭按鍵綁定，並已停用此插件。"
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "輸入 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r 開啟設定。"
L["camera and targeting CVars restored."] = "已還原鏡頭與目標選擇 CVar。"
L["Cannot open settings while in combat."] = "戰鬥中無法開啟設定。"
L["Cannot open this editor while in combat."] = "戰鬥中無法開啟此編輯器。"
L["Cannot open editor while in combat."] = "戰鬥中無法開啟編輯器。"
L["cannot edit Reticle Targeting CVars while in combat."] =
  "戰鬥中無法編輯準星選目標的 CVar。"
L["cannot reset Reticle Targeting CVars while in combat."] =
  "戰鬥中無法重設準星選目標的 CVar。"
L["MOVEANDSTEER unbind"] = "解除 MOVEANDSTEER 綁定"
L["restore default mouse camera bindings"] = "還原預設的滑鼠鏡頭按鍵綁定"
L["Minimum Zoom"] = "最小縮放"
L["ally cycle bindings"] = "友方循環按鍵綁定"
L["radial menu"] = "輪盤選單"
L["target lock keybinding"] = "鎖定目標按鍵綁定"
L["cycle focus next keybinding"] = "焦點循環下一個按鍵綁定"
L["cycle focus previous keybinding"] = "焦點循環上一個按鍵綁定"
L["ally cycle next keybinding"] = "友方循環下一個按鍵綁定"
L["ally cycle previous keybinding"] = "友方循環上一個按鍵綁定"
L["radial menu keybinding"] = "輪盤選單按鍵綁定"
L["reticle interact keybinding"] = "準星互動按鍵綁定"
L["mouse look keybinding"] = "滑鼠視角按鍵綁定"
L["flip camera keybinding"] = "翻轉鏡頭按鍵綁定"
L["reset mouse look keybinding"] = "重設滑鼠視角按鍵綁定"
L["swap shoulder keybinding"] = "切換肩部視角按鍵綁定"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "滑鼠視角"
L["CONTROLS"] = "操作"
L["ACTION CAMERA"] = "動作鏡頭"
L["VIGNETTE"] = "暗角"
L["MOUSE LOOK CONDITIONS"] = "滑鼠視角條件"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "當自訂 Lua 條件為真時，保持滑鼠視角開啟或關閉。"
L["Force Lock Condition"] = "強制鎖定條件"
L["Force Unlock Condition"] = "強制解鎖條件"
L["SPELL RULES"] = "法術規則"
L["MACRO COMPOSER"] = "巨集編輯器"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "選擇哪些法術不使用準星瞄準、在準星處施放，或用隊伍輪盤瞄準。"
L["Camera Features"] = "鏡頭功能"
L["Crosshair Target"] = "準星目標"
L["Soft Target"] = "軟目標"
L["Mouse Look is on"] = "滑鼠視角已開啟"
L["In combat"] = "戰鬥中"
L["Talking to an NPC"] = "與NPC對話中"
L["Any checked"] = "任一勾選項"
L["All checked"] = "所有勾選項"
L["Off"] = "關閉"
L["Control relinquished to %s"] = "已將控制權交給 %s"
L["Disabled while Motion Sickness Protection is on"] = "動態暈眩保護開啟時無法使用"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "將游標鎖定在準星位置，移動滑鼠即可轉向，無需按住右鍵。"
L["Mouse Look Keybind"] = "滑鼠視角按鍵"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "點按切換滑鼠視角，按住釋放游標。"
L["Interact Keybind"] = "互動按鍵"
L["Tap to interact."] = "點按即可互動。"
L["Players"] = "玩家"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "瞄準玩家一秒後，輔助HUD會顯示提示，此時長按該鍵即可開啟其右鍵選單。"
L["NPCs and objects"] = "NPC和物件"
L["Interacts as normal with what you chose in Interact With."] =
  "照常與「互動對象」中選擇的目標互動。"
L["Interact With"] = "互動對象"
L["What the Interact Key acts on."] = "互動鍵作用於什麼。"
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "僅限準星正下方的對象。更精確，但需要瞄準。"
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "你的目前目標；沒有目標時由遊戲在你面前選取。更寬鬆，無需精確瞄準。"
L["Flip Camera Keybind"] = "翻轉鏡頭按鍵"
L["Tap to flip the camera, or hold to peek behind you."] =
  "點按翻轉鏡頭，按住則可回頭查看。"
L["Fixes a stuck cursor on macOS."] = "修復 macOS 上卡住的游標。"
L["Motion Sickness Protection"] = "動態暈眩保護"
L["Leaves Blizzard's Motion Sickness settings untouched."] = "不更動暴雪的動暈症設定。"
L["Turn Speed"] = "轉向速度"
L["How fast the camera turns in Mouse Look."] = "滑鼠視角下鏡頭的轉動速度。"
L["Closest the camera can zoom in. 0 turns it off."] =
  "鏡頭最近可拉近的距離。0 為關閉。"
L["Pitch Strength"] = "俯仰強度"
L["Shoulder Offset"] = "越肩偏移"
L["Moves the camera left or right of your character."] = "將鏡頭移到角色左側或右側。"
L["Swap Shoulder Keybind"] = "切換肩膀按鍵"
L["Mirrors Shoulder Offset to the other side."] = "將越肩偏移鏡像到另一側。"
L["Remember Last State"] = "記住上次狀態"
L["On"] = "開啟"
L["Initial Mouse Look State"] = "滑鼠視角初始狀態"
L["Mouse Look's state after a loading screen."] = "載入畫面後滑鼠視角的初始狀態。"
L["Vignette Shows When"] = "暗角顯示條件"
L["Darkens the screen edges in these situations."] = "在這些情況下使畫面邊緣變暗。"
L["Vignette Match"] = "暗角符合方式"
L["One situation is enough."] = "滿足一種情況即可。"
L["Every checked situation at once."] = "所有勾選的情況同時滿足。"
L["How the checked situations combine."] = "勾選的情況如何組合。"

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "任何硬目標"
L["Locked Target Only"] = "僅鎖定的目標"
L["Soft Target (Blizzard)"] = "軟目標（暴雪）"
L["Hidden"] = "隱藏"
L["Toggle"] = "切換"
L["Switch Target"] = "切換目標"
L["A UI Reload is required when making this change. Proceed?"] =
  "進行此變更需要重新載入介面。是否繼續？"
L["Create New Macro"] = "建立新巨集"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "編寫一個以準星瞄準前置行開頭的巨集。"
L["Unavailable in combat."] = "戰鬥中無法使用。"
L["Drag to a button on your action bars to use."] = "拖曳到快捷列按鈕上即可使用。"
L["Right-click to edit"] = "右鍵編輯"
L["+%d more in /macro"] = "/macro 中還有 %d 個"
L["Reticle Targeting Macros"] = "準星瞄準巨集"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "你自己編寫的巨集不帶準星瞄準。請在此處建立，然後拖曳到快捷列上。"
L["Reticle Targeting"] = "準星瞄準"
L["Reticle Targeting Behavior"] = "準星瞄準行為"
L["RETICLE TARGETING"] = "準星瞄準"
L["TARGETING EDITORS"] = "瞄準編輯器"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "啟用基於瞄準的單位選取，並可精確放置地面法術與範圍技能。"
L["Aim at units to target them, instead of Tab."] = "瞄準單位即可選取目標，無需 Tab。"
L["Standard"] = "標準"
L["Strict Crosshair"] = "嚴格準星"
L["Tab-targeting as the game normally does it."] = "使用遊戲預設的 Tab 切換目標方式。"
L["Switching to or from Off reloads the UI."] =
  "切換到「關閉」或從「關閉」切換時會重新載入介面。"
L["Click Casting Only"] = "僅點擊施法"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "僅對點擊施法綁定套用準星瞄準邏輯。"
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "如果其他插件管理你的快捷列，或準星瞄準導致相容性問題，請開啟此項：你的按鍵綁定將保持原樣。使用 Bartender4、Dominos 或 ElvUI 時會自動開啟。"
L["Start Auto Attack With Abilities"] = "使用技能時開始自動攻擊"
L["Harmful abilities also start auto attack."] = "傷害性技能同時啟動自動攻擊。"
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "透過準星選取目標的按鍵使用傷害性技能時，即使該技能暫時無法使用，也會開始自動攻擊。"
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "自動攻擊可能打破悶棍或變形術等控制效果，也可能解除潛行。"
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "用準星瞄準單位即可選取目標，並有一些餘裕：準星下沒有目標時，遊戲可以選取你面前的敵人（軟目標選取）。"
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "必須精準瞄準敵人：沒有備用目標，且在沒有敵對目標時你的攻擊不會生效。"
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "你自行撰寫的巨集不會獲得此目標選取方式。請使用巨集編輯器建立，它會自動為你加入。"
L["Your custom targeting preline is in use"] = "正在使用你的自訂瞄準前置行"
L["Excluded Spells"] = "排除的法術"
L["Spells that ignore Reticle Targeting."] = "忽略準星瞄準的法術。"
L["Cast At Crosshair"] = "在準星處施放"
L["Ground spells to cast at the crosshair location."] = "在準星位置施放的地面法術。"
L["TARGET LOCK"] = "目標鎖定"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "鎖定目標以防止誤切換，並在單位間循環以優先處理特定單位。"
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "警告：目標鎖定會使用你的專注目標。其他任何設定專注目標的功能都會與之衝突。"
L["Target Lock Keybind"] = "目標鎖定按鍵"
L["Lock the reticle to a target, preventing it from swapping."] =
  "將準星鎖定在目標上，防止其切換。"
L["Cycle Lock - Next"] = "循環鎖定 - 下一個"
L["Moves Target Lock to the next nearby target."] =
  "將目標鎖定切換到下一個附近目標。"
L["Cycle Lock - Previous"] = "循環鎖定 - 上一個"
L["Moves Target Lock to the previous nearby target."] =
  "將目標鎖定切換到上一個附近目標。"
L["Target Lock Behavior"] = "目標鎖定行為"
L["What the Target Lock key does when you press it."] = "按下目標鎖定鍵時的行為。"
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "鎖定你的目標或準星下的單位。再次點按可解除鎖定。"
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "鎖定準星下的單位，並取代目前的鎖定。準星下沒有目標時點按可解除鎖定。瞄準已鎖定的單位則維持鎖定。"
L["Auto Target Lock"] = "自動目標鎖定"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "將鏡頭拉向被鎖定的目標，使其保持在焦點中。僅對敵對目標有效。"
L["TARGETING INDICATORS"] = "目標指示"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "在世界中醒目標示目標的視覺指示，便於辨認。"
L["Target Outline"] = "目標輪廓"
L["Show an outline effect on your target."] = "在你的目標上顯示輪廓效果。"
L["Only available on Retail"] = "僅在正式服可用"
L["Selection Circle"] = "選取圈"
L["Which target gets Blizzard's selection circle."] = "哪個目標顯示暴雪的選取光圈。"
L["The circle under whatever you have targeted, enemy or friendly."] =
  "顯示在你選取的任何目標（無論敵友）腳下的圈。"
L["The circle only under your Target Lock."] = "僅顯示在你的鎖定目標腳下。"
L["Leaves it to the game."] = "交給遊戲決定。"
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "暴雪會從角色模型前方的扇形區域中選取軟目標，不會考慮準星位置或越肩偏移。"
L["No selection circle."] = "不顯示選取圈。"

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "準星"
L["CROSSHAIR"] = "準星"
L["SITUATIONAL CROSSHAIR"] = "情境準星"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "會對目標和戰鬥狀態做出反應的動態準星，可提升精準度並引導準星瞄準。"
L["Enable Crosshair"] = "啟用準星"
L["Shows a reactive crosshair while in Mouse Look."] = "在滑鼠視角下顯示動態準星。"
L["Cast Feedback"] = "施法回饋"
L["Crosshair provides visual feedback while casting."] = "施法時準星會提供視覺回饋。"
L["Inactive"] = "未啟用"
L["Scale"] = "縮放"
L["Scales the size of the crosshair."] = "縮放準星的大小。"
L["Vertical Position"] = "垂直位置"
L["Move the crosshair up or down from screen center."] =
  "將準星從螢幕中心上移或下移。"
L["ASSIST HUD"] = "輔助HUD"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "瞄準敵人時引導技能循環，並顯示互動提示的HUD。"
L["Next-cast Suggestion"] = "下一個施法建議"
L["Shows the Assisted Highlight's next spell on your target."] =
  "瞄準目標時顯示輔助醒目提示的下一個法術。"
L["Always"] = "始終"
L["Only In Combat"] = "僅戰鬥中"
L["Hold"] = "按住"
L["Interactable Name"] = "可互動目標名稱"
L["Position"] = "位置"
L["Which side of the crosshair the HUD appears on."] = "HUD顯示在準星的哪一側。"
L["Left"] = "左"
L["Right"] = "右"
L["Scales the size of the HUD."] = "縮放HUD的大小。"

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "已修改的暴雪動作"
L["Blizzard Actions"] = "暴雪動作"
L["Base"] = "基礎"
L["Shift"] = "Shift"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "清除目標"
L["Target Crosshair"] = "以準星選取目標"
L["Clear Focus"] = "清除專注目標"
L["Start Attack"] = "開始攻擊"
L["Lock and Attack"] = "鎖定並攻擊"
L["Pet Attack"] = "寵物攻擊"
L["Toggle Focus Enemy"] = "切換專注目標（敵人）"
L["Run MACRO"] = "執行 MACRO"
L["— none —"] = "— 無 —"
L["Override this click during Mouse Look."] = "在滑鼠視角期間覆蓋此次點擊。"
L["Action"] = "動作"
L["Macro"] = "巨集"
L["Select a macro"] = "選擇巨集"
L["No targeting"] = "無瞄準"
L["Left Click"] = "左鍵點擊"
L["Right Click"] = "右鍵點擊"
L["Shift + Left Click"] = "Shift + 左鍵點擊"
L["Shift + Right Click"] = "Shift + 右鍵點擊"
L["Ctrl + Left Click"] = "Ctrl + 左鍵點擊"
L["Ctrl + Right Click"] = "Ctrl + 右鍵點擊"
L["Alt + Left Click"] = "Alt + 左鍵點擊"
L["Alt + Right Click"] = "Alt + 右鍵點擊"
L["Click Casting"] = "點擊施法"
L["CLICK CASTING"] = "點擊施法"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "為左鍵和右鍵點擊指定在滑鼠視角期間生效的覆蓋動作。"
L["Account-Wide Binds"] = "帳號通用綁定"
L["Share Click Casting binds across all characters."] =
  "在所有角色之間共享點擊施法綁定。"
L["Click Binds"] = "點擊綁定"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "基礎、Shift、Ctrl 和 Alt 各自擁有獨立的左鍵和右鍵點擊動作。"

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "輪盤選單的輪盤"
L["Forever"] = "Forever"
L["Minimal"] = "極簡"
L["Clear Slice"] = "清空扇區"
L["Add Action"] = "新增動作"
L["Make First"] = "設為第一個"
L["Remove Action"] = "移除動作"
L["A slice holds up to %d actions."] = "一個扇區最多有 %d 個動作。"
L["Right-click to remove this slice."] = "按右鍵移除此扇區。"
L["Right-click to remove this action."] = "按右鍵移除此動作。"
L["Action %d of %d. Scroll to see the others."] =
  "第 %d 個動作，共 %d 個。捲動滑鼠滾輪查看其他動作。"
L["UI Actions"] = "介面動作"
L["Emotes"] = "表情"
L["Commands"] = "指令"
L["Markers"] = "標記"
L["Slice"] = "扇區"
L["Choose an action"] = "選擇動作"
L["Presets"] = "預設"
L["New Wheel"] = "新輪盤"
L["Wheel"] = "輪盤"
L["You can have up to %d wheels."] = "最多可以有 %d 個輪盤。"
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "無法放入輪盤。請使用法術、物品、玩具、坐騎或巨集。"
L["Replace %s"] = "替換%s"
L["Click to replace the shown action or manage the slice."] =
  "點擊可替換目前顯示的動作或管理該扇區。"
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "點擊 + 新增另一個動作，或將法術、物品、玩具、坐騎或巨集拖到這裡。"
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "在此扇區新增另一個動作（已用 %d / %d）。轉盤開啟時，指向該扇區並滾動滑鼠滾輪即可切換動作。"
L["Empty Slice"] = "空扇區"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "將法術、物品、玩具、坐騎或巨集拖到此處，或點擊以設定動作。空扇區不會出現在輪盤中。"
L["A wheel needs at least one slice."] = "輪盤至少需要一個扇區。"
L["Click to rename this wheel"] = "點擊重新命名此輪盤"
L["Previous wheel"] = "上一個輪盤"
L["Next wheel"] = "下一個輪盤"
L["Click to select this wheel, drag to reorder"] = "點擊選擇此輪盤，拖曳可重新排序"
L["Add Slice"] = "新增扇區"
L["A wheel holds up to %d slices."] = "一個輪盤最多有 %d 個扇區。"
L["Remove Wheel"] = "移除輪盤"
L["Deletes this wheel and all of its slices."] = "刪除此輪盤及其所有扇區。"
L["You need at least one wheel."] = "至少需要一個輪盤。"
L["Remove this wheel and all of its slices?"] = "要移除此輪盤及其所有扇區嗎？"
L["Add Wheel"] = "新增輪盤"
L["Pick a preset wheel or a blank one."] = "選擇預設輪盤或空白輪盤。"
L["Add an action"] = "新增動作"
L["Click a slice's + (up to %d per slice)."] =
  "點擊扇區上的 +（每個扇區最多 %d 個）。"
L["See actions"] = "查看動作"
L["Scroll over the slice."] = "在扇區上滾動滑鼠滾輪。"
L["Replace"] = "替換"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "點擊扇區，或將法術、物品、玩具、坐騎或巨集拖到扇區上。"
L["Reorder"] = "調整順序"
L["Drag a slice around the wheel."] = "沿輪盤拖曳扇區。"
L["Remove"] = "移除"
L["Right-click."] = "右鍵點擊。"
L["RADIAL MENU"] = "輪盤選單"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "為法術、物品、巨集、表情和介面捷徑建立快速存取輪盤。"
L["Radial Menu Keybind"] = "輪盤選單按鍵"
L["Hold to open, aim, then release."] = "按住開啟，瞄準後放開。"
L["Radial Menu Style"] = "輪盤選單樣式"
L["Choose the appearance of the Radial Menu wheels."] = "選擇輪盤選單的外觀。"
L["Radial Menu Scale"] = "輪盤選單縮放"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "縮放輪盤選單和隊伍輪盤的大小。"
L["Party Wheel Spells"] = "隊伍輪盤法術"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "按住按鍵時會開啟隊伍選取輪盤的增益法術。"
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "手動解鎖後會保持解鎖，直到條件變為假再變為真。"
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "手動鎖定後會保持鎖定，直到條件變為假再變為真。"
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "當法術命中準星下的敵人時生效。治療專精預設開啟。"
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "動態俯仰會在你移動鏡頭時讓它傾斜。數值越低，傾斜越小，角色在畫面上的位置越高。"
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "切換視窗後，遊戲可能仍佔用你的游標。此按鍵會開啟再關閉滑鼠視角來釋放游標。"
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "瞄準某個扇區時滾動滾輪，可切換它的動作。在其他位置滾動則切換輪盤。"
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "施放這些法術前不會選取目標，它們會依遊戲預設方式施放，通常是對你的當前目標。"
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "按一下即可在準星處施放法術，無需再點擊指示圈。只加入指向地面的法術。"
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "把你的輔助法術放在這一頁。退出輔助模式後會回到第 1 頁。"
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "退出輔助模式後，會恢復你原本的名條設定。"
L["Flick and release"] = "滑動並放開"
L["Casts on that party member."] = "對該隊友施法。"
L["Return to center"] = "回到中心"
L["Casts on yourself."] = "對自己施法。"
L["Tap"] = "輕按"
L["Casts on your friendly target, or yourself if none is selected."] =
  "對友方目標施法，未選擇目標時對自己施法。"
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "編輯每個輪盤的扇區、重新命名輪盤，以及新增或移除輪盤。"

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "頂部"
L["Bottom"] = "底部"
L["Ally Cycle"] = "友方循環"
L["ALLY CYCLE"] = "友方循環"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "戰鬥與輔助無縫銜接：增益法術以友方為目標，而傷害法術仍鎖定準星下的敵方目標。"
L["Ally Cycle - Next"] = "友方循環 - 下一個"
L["Target the next group member."] = "選定下一位隊伍成員。"
L["Ally Cycle - Previous"] = "友方循環 - 上一個"
L["Target the previous group member."] = "選定上一位隊伍成員。"
L["Your Pet"] = "你的寵物"
L["Keep Ally After Harm"] = "攻擊後保留友方"
L["Re-targets your ally after a harmful spell."] = "施放傷害法術後重新選取友方。"
L["Disabled while Auto Target Lock is on"] = "自動目標鎖定開啟時已停用"
L["Show Ally HUD"] = "顯示友方 HUD"
L["Scales the size of the Ally HUD."] = "縮放友方 HUD 的大小。"

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "輔助模式"
L["Support Mode Self-Cast"] = "輔助模式自我施法"
L["support mode keybinding"] = "輔助模式按鍵綁定"
L["support mode self-cast keybinding"] = "輔助模式自我施法按鍵綁定"
L["SUPPORT MODE"] = "輔助模式"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "一種以支援為核心的模式：啟用後會將主動作列切換到所選的輔助快捷列頁。透過點擊施法，該頁上的增益法術可以以準星下的友方單位為目標。"
L["Support Mode Keybind"] = "輔助模式按鍵"
L["Self-Cast Keybind"] = "自我施法按鍵"
L["Hold to cast helpful click-casts on yourself."] =
  "按住可將點擊施法的增益法術施放給自己。"
L["Your target and Target Lock don't change."] = "你的目標和目標鎖定不會改變。"
L["Prioritize Crosshair Target"] = "優先準星目標"
L["Favors the ally under your crosshair."] = "優先選擇準星下的友方。"
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "準星下的友方優先於你的友方目標（例如用友方循環選中的目標）。"
L["Your selected target comes first."] = "優先已選取的目標。"
L["Tap to toggle Support Mode on or off."] = "點按以開啟或關閉輔助模式。"
L["Support Bar Page"] = "輔助快捷列頁"
L["The action bar shown in Support Mode."] = "輔助模式中顯示的快捷列。"
L["Don't Swap"] = "不切換"
L["Page %d"] = "第 %d 頁"
L["Requires Reticle Targeting"] = "需要準星瞄準"
L["Support"] = "輔助"
L["Nameplates"] = "名條"
L["Which nameplates show in Support Mode."] = "輔助模式中顯示哪些名條。"
L["Don't Change"] = "不變更"
L["Friendly Only"] = "僅友方"
L["Friendly and Enemy"] = "友方和敵方"
L["Hide All"] = "全部隱藏"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "自動解鎖"
L["AUTO UNLOCK"] = "自動解鎖"
L["INTERACTION"] = "互動"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "選擇互動鍵對準星下目標的作用方式。"
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "在需要時自動釋放游標，例如開啟視窗、使用信號、聊天或騎乘特定坐騎時。"
L["Unlock Mounts"] = "解鎖坐騎"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "騎乘這些坐騎時，游標保持解鎖。"
L["Extra Windows"] = "額外視窗"
L["Other windows that free your cursor while open."] = "開啟時會釋放游標的其他視窗。"

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "進階"
L["SOUNDS"] = "音效"
L["Control the sound cues used by some of the other features."] =
  "控制其他一些功能所使用的提示音。"
L["Lua code that keeps Mouse Look on while true."] =
  "為真時保持滑鼠視角開啟的 Lua 程式碼。"
L["Lock Once"] = "僅鎖定一次"
L["Acts only when the condition first turns true."] = "僅在條件剛變為真時生效。"
L["Lua code that keeps Mouse Look off while true."] =
  "為真時保持滑鼠視角關閉的 Lua 程式碼。"
L["Unlock Once"] = "僅解鎖一次"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "只要自訂 Lua 條件為真，就更換準星外觀。"
L["Edit"] = "編輯"
L["Situational Appearance"] = "情境外觀"
L["Crosshair textures used while that condition is true."] =
  "該條件為真時使用的準星材質。"
L["Situational Condition"] = "情境條件"
L["Lua code that switches to the Situational Appearance while true."] =
  "為真時切換為情境外觀的 Lua 程式碼。"
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "修改 Action Combat Mode 預設的準星瞄準 CVar 和瞄準巨集前置行。"
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "警告：編輯這些值可能會導致準星瞄準和目標鎖定失效。"
L["Reticle Targeting CVar Editor"] = "準星瞄準 CVar 編輯器"
L["Targeting Macro Prelines Editor"] = "瞄準巨集前置行編輯器"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "上一步"
L["Next"] = "下一步"
L["Finish"] = "完成"
L["Skip tour"] = "跳過導覽"
L["Learn more about this feature"] = "了解此功能的更多資訊"
L["Assist HUD"] = "輔助 HUD"
L["Target Lock"] = "目標鎖定"
L["Party Wheel"] = "隊伍輪盤"
L["Set a Mouse Look key"] = "設定滑鼠視角按鍵"
L["Set an Interact key"] = "設定互動按鍵"
L["Set a Target Lock key"] = "設定目標鎖定按鍵"
L["Set a Cycle Lock - Next key"] = "設定「循環鎖定 - 下一個」按鍵"
L["Set a Cycle Lock - Previous key"] = "設定「循環鎖定 - 上一個」按鍵"
L["Set a Radial Menu key"] = "設定輪盤選單按鍵"
L["Set an Ally Cycle - Next key"] = "設定「友方循環 - 下一個」按鍵"
L["Set an Ally Cycle - Previous key"] = "設定「友方循環 - 上一個」按鍵"
L["Set a Support Mode key"] = "設定支援模式按鍵"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "一種以支援為核心的模式：啟用後會將主動作列切換到所選的{輔助快捷列頁}。透過{點擊施法}，該頁上的{增益法術}可以以準星下的友方單位為目標。\n\n請設定你的按鍵。"
L["Turning Reticle Targeting on or off reloads the UI."] =
  "開啟或關閉準星瞄準會重新載入介面。"
L["Needs Reticle Targeting."] = "需要準星瞄準。"
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "按鍵的作用如下：\n• {點按}滑鼠視角鍵可開啟或關閉\n• {按住}可在按住期間釋放游標\n• {點按}互動鍵可與瞄準的目標互動\n• 對玩家{按住}互動鍵可開啟其選單"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "透過巨集編輯器產生的巨集會在你變更瞄準選項時自動更新。\n\n請注意，巨集限制為 255 個字元。"
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "目標鎖定使用遊戲的專注目標，因此其他設定專注的插件或巨集會造成干擾。\n• 準星變為固定的圓點，並有標記跟隨被鎖定的名牌；{目標鎖定標記}旁的齒輪可移動該標記\n• 準星瞄準的施法仍會作用於被鎖定的單位\n• {自動目標鎖定}會自動鎖定你所攻擊的敵人；選擇{敵人 + 友方（輔助模式）}時還會鎖定你在該模式下治療的友方"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "輪盤每頁顯示 8 名成員，包含頭像、生命值和職責；{捲動}滑鼠滾輪可翻頁。死亡、離線或超出範圍的成員會變暗，離線成員無法選取。\n\n不在此清單中的法術照常施放。{Esc} 或{右鍵}可關閉輪盤而不施法。"
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{解鎖時機}決定哪些情況會釋放游標：開啟視窗、按住訊號鍵或在聊天中輸入。\n\n有兩個清單可以自行加入：\n• {解鎖坐騎}：兼具商人功能的坐騎，使用時游標保持自由\n• {額外視窗}：任何其他視窗；輸入名稱搜尋，或用檢查按鈕找到它\n\n如需自訂的規則，可在進階分頁中填寫 Lua 條件。"
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "模式開啟時，點擊施法按鈕上的增益法術會依序作用於下列第一個存在的目標：\n• 你{目標鎖定}的盟友\n• 你的友方目標（例如{友方循環}選中的人）\n• 準星下的盟友\n• 你面前的盟友\n\n{優先準星目標}會把準星處的盟友排在友方目標之前。沒有盟友時，由遊戲的自我施法設定決定是否施放在你身上。\n\n傷害法術仍以敵人為目標，{名條}決定顯示哪些名條。這一切在戰鬥中同樣有效。"
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "準星瞄準只會選擇{敵人}。增益法術保留你的友方目標，因此請用{友方循環}、{輔助模式}或{隊伍輪盤}來選中盟友。\n\n另外值得了解：\n• 巨集按鈕上的法術需要使用下方{巨集編輯器}建立的巨集\n• {排除的法術}中的法術會跳過瞄準邏輯\n• 目標鎖定分頁中的{自動目標鎖定}會鎖定你攻擊的敵人，使準星不再切換"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "通常，透過準星瞄準施放的地面指向法術會暫時關閉滑鼠視角，讓你手動選擇位置。此清單中的法術則會自動施放在準星所指的地面位置。\n\n典型的例子有{暴風雪}、{英勇躍擊}或{死亡與腐朽}。如果某個地面法術仍會暫停滑鼠視角讓你手動放置，就把它加到這裡。"
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "綁定僅在滑鼠視角開啟時生效。開啟準星瞄準後，綁定的法術會先以準星下的敵人為目標，增益法術則保留你的友方目標。\n\n{帳號通用綁定}讓你所有角色共用同一套綁定。"
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "每個輪盤最多有{8個扇區}，每個扇區最多有{5個動作}，最多可保留{5個輪盤}。在下方編輯器中：\n• 點擊扇區上的 {+} 新增更多動作\n• {點擊}扇區可選擇捷徑或表情，替換目前顯示的動作\n• 把法術、物品、坐騎或巨集{拖到}扇區上即可新增\n• 在扇區上{捲動滾輪}查看其他動作\n• {右鍵}移除顯示的動作或扇區\n• 拖動可移動位置\n\n輪盤開啟時按{Esc}或{右鍵}會取消，不使用任何內容。"
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "將游標鎖定在螢幕中央，透過移動滑鼠來轉向，無需再按住右鍵。\n\n設定一個{切換按鍵}，以及一個與瞄準目標{互動的按鍵}。"
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "可依據目標和戰鬥狀態自動變化、完全可自訂的準星。"
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "瞄準敵人時，準星旁的 HUD 會建議你的{下一個法術}並顯示其按鍵。\n\n瞄準可互動的目標時，則顯示其{名稱}和你的{互動按鍵}。"
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "只需瞄準即可選定敵人，並將指向性法術和範圍技能直接施放在準星所指之處，無需 Tab 選目標。"
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "應在準星位置施放的指向性法術。\n\n輸入{法術名稱或 ID}即可新增。"
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "作為巨集的動作按鈕無法自行繼承準星瞄準。\n\n點擊 {+} 開啟{巨集編輯器}，在其中編寫巨集，系統會自動為其加入瞄準邏輯。\n\n然後將它從此清單拖到你的動作列上；{右鍵點擊}圖示可進行編輯。"
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "一鍵鎖定目標，讓準星不再切換。鎖定期間，循環按鍵會跳到附近的敵人，在輔助模式下則跳到附近的盟友。\n\n{目標鎖定行為}決定再次按鍵是解除鎖定（{切換}），還是將鎖定轉移到準星下的目標（{切換目標}）。\n\n設定你的按鍵。"
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "在滑鼠視角下將滑鼠點擊變為動作，例如用{左鍵和右鍵}施放動作列上的法術。\n\n選擇每次點擊的功能，可搭配或不搭配{修飾鍵}。"
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "在戰鬥中也可使用的{法術、物品、巨集和捷徑}輪盤。\n\n按住按鍵，將滑鼠移向某個扇區，放開即可使用。\n\n{滾動滾輪}可切換所瞄準扇區的動作，或切換輪盤。"
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "按住此處列出的{增益法術}的按鍵，開啟隊伍成員輪盤。移向某位成員並放開即可對其施放，回到{中心}則對自己施放。\n\n{輕按}按鍵則對你的友方目標施放，沒有目標時對自己施放。\n\n輸入{法術名稱或 ID}即可新增。"
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "在滑鼠視角下循環切換隊伍成員，讓{增益法術}作用於友方，而{傷害法術}仍打向敵人。\n\n{友方 HUD}會顯示目前選中的成員。\n\n設定你的循環按鍵。"
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "開啟{背包、地圖或其他視窗}時滑鼠視角會暫停，關閉後恢復。\n\n新增同樣需要使其暫停的{坐騎或額外框架}。"

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "新增內容"
L["See what's new in this version"] = "查看此版本的新增內容"
L["Link"] = "連結"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "複製 %s 的連結（Ctrl+C），然後貼上到瀏覽器中。"
L["Character-specific option."] = "角色專屬選項。"
L["ON"] = "開"
L["OFF"] = "關"
L["Are you sure?"] = "確定嗎？"
L["> Press key (ESC clears) <"] = "> 請按鍵（ESC 清除）<"
L["WoW API Documentation"] = "WoW API 文件"
L["Pick a frame on screen"] = "在螢幕上選取框架"
L["Pick a frame"] = "選取框架"
L["Silence Alerts"] = "靜默提示"
L["Debug Mode"] = "偵錯模式"
L["Reset to Defaults"] = "還原預設值"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "將 Action Combat Mode 的所有設定還原為預設值並重新載入嗎？"
L["Uninstall"] = "解除安裝"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "要解除安裝 Action Combat Mode 嗎？\n\n這將還原你之前的鏡頭和目標設定，停用此插件並重新載入。"
L["View the changelog"] = "查看更新日誌"
L["Run the setup wizard again?"] = "要重新執行設定精靈嗎？"
L["Run the setup wizard"] = "執行設定精靈"
L["GitHub Repository"] = "GitHub 儲存庫"
L["Discord Server"] = "Discord 伺服器"
L["%s · Section"] = "%s · 區段"
L["Sidebar"] = "側邊欄"
L["Search options..."] = "搜尋選項..."
L["No matching options"] = "沒有符合的選項"
L["Section"] = "區段"
L["Tab"] = "分頁"
L["Color"] = "顏色"
L["All Ranks"] = "所有等級"
L["Type spell name or ID…"] = "輸入法術名稱或 ID…"
L["Type mount name or spell ID…"] = "輸入坐騎名稱或法術 ID…"
L["Type a frame name…"] = "輸入框架名稱…"
L["Blizzard"] = "暴雪"
L["Addon"] = "插件"
L["open"] = "已開啟"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "點擊一個框架即可將其加入清單。右鍵點擊或按 Esc 取消。"
L["Line %d: %s"] = "第 %d 行：%s"
L["Unknown API: %s - did you mean %s?"] = "未知 API：%s，你是想輸入 %s 嗎？"
L["Unknown API: %s"] = "未知 API：%s"
L["%s (+%d more)"] = "%s（另有 %d 個）"
L["Version: %s"] = "版本：%s"
L["Use the button below to open Action Combat Mode options."] =
  "使用下方按鈕開啟 Action Combat Mode 選項。"
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "你也可以在聊天視窗中輸入 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r。"
L["Open Options"] = "開啟選項"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d 個字元"
L["%s (over the macro limit)"] = "%s（超出巨集長度限制）"
L["Auto Target Lock: %s"] = "自動目標鎖定：%s"
L["Strict Crosshair adds %d characters to your lines."] =
  "嚴格準星會為你的內容加入 %d 個字元。"
L["Preline: No Auto Lock"] = "前置行：無自動鎖定"
L["Preline: Auto Lock"] = "前置行：自動鎖定"
L["Macro Composer"] = "巨集編輯器"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "與你目前準星瞄準設定相符的瞄準前置行會自動加到你的行之前，作為巨集中的醒目部分。如需修改，請使用「%s」下的前置行編輯器。"
L["Macro Name"] = "巨集名稱"
L["Enter a macro name"] = "輸入巨集名稱"
L["Saved to your general macros."] = "將儲存到你的通用巨集中。"
L["Saved to your character macros."] = "將儲存到你的角色巨集中。"
L["Macro Text"] = "巨集內容"
L["Delete Macro"] = "刪除巨集"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "刪除此巨集？使用它的所有動作列按鈕都會被清空。"
L["Save Macro"] = "儲存巨集"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "前置行不得超過 %d 個字元（需在巨集的 255 字元上限內為 /click 留出空間）。"
L["Inactive — Auto Target Lock is OFF"] = "未啟用 — 自動目標鎖定已關閉"
L["Inactive — Auto Target Lock is ON"] = "未啟用 — 自動目標鎖定已開啟"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "自訂啟用準星瞄準時在每個技能前注入的瞄準前置行。\n\n• 只有與你目前 %s 設定相符的前置行處於啟用狀態。\n• 每條前置行最多 %s 個字元——SecureActionButton 巨集上限為 %s，其餘部分保留給結尾的 %s 行。"
L["Use %s to reload and pick up edits."] = "使用 %s 重新載入並套用修改。"
L["Apply Changes"] = "套用變更"
L["Hostile"] = "敵對"
L["NPC"] = "NPC"
L["Player"] = "玩家"
L["Object"] = "物件"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "選擇一個分頁，自訂準星在瞄準不同類型單位時的顏色和透明度。\n\n• %s和%s動畫使用敵對顏色。\n• 未啟用的準星狀態使用基礎樣式。"
L["Reset to Default"] = "還原預設"
L["Reset All Colors"] = "還原所有顏色預設值"
L["Show the inactive crosshair"] = "顯示未啟用的準星"
L["Show the active crosshair"] = "顯示啟用的準星"
L["Show the mounted crosshair"] = "顯示騎乘時的準星"
L["Show the disabled crosshair"] = "顯示已停用的準星"
L["Hide the inactive crosshair"] = "隱藏未啟用的準星"
L["Hide the active crosshair"] = "隱藏啟用的準星"
L["Hide the mounted crosshair"] = "隱藏騎乘時的準星"
L["Hide the disabled crosshair"] = "隱藏已停用的準星"
L["Nothing is drawn while you are not aiming at anything."] =
  "未瞄準任何目標時不顯示任何內容。"
L["Nothing is drawn while you are aiming at a unit or object."] =
  "瞄準單位或物件時不顯示任何內容。"
L["Nothing is drawn while you are mounted."] = "騎乘時不顯示任何內容。"
L["Nothing is drawn while Target Lock holds the reticle."] =
  "目標鎖定持有準星期間不顯示任何內容。"
L["Not aiming at anything"] = "未瞄準任何目標"
L["Aiming at a unit or object"] = "正在瞄準單位或物件"
L["While you are mounted"] = "騎乘時"
L["While Target Lock holds"] = "目標鎖定期間"
L["SUPPORT"] = "輔助"
L["Use a Support Mode crosshair"] = "使用輔助模式準星"
L["Use the normal crosshair in Support Mode"] = "在輔助模式中使用一般準星"
L["Support Mode keeps your Inactive and Active textures."] =
  "輔助模式沿用你的未啟用和已啟用材質。"
L["While Support Mode is on, in place of Inactive and Active"] =
  "輔助模式開啟時，取代未啟用和已啟用"
L["Brings back the texture you had before hiding it."] = "還原隱藏之前使用的紋理。"
L["Crosshair Appearance"] = "準星外觀"
L["Reaction Colors"] = "反應顏色"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "選擇一個狀態，然後在下方選擇紋理，或套用預設以獲得精心搭配的外觀。"
L["INACTIVE"] = "未啟用"
L["ACTIVE"] = "啟用"
L["MOUNTED"] = "騎乘中"
L["DISABLED"] = "已停用"
L["PRESETS"] = "預設"
L["ALL TEXTURES"] = "所有紋理"
L["Action Combat Mode (Reticle CVar Editor)"] = "Action Combat Mode（準星 CVar 編輯器）"
L["External change (CVAR_UPDATE)"] = "外部變更（CVAR_UPDATE）"
L["Description"] = "描述"
L["Value"] = "數值"
L["Default Value:"] = "預設值："
L["Last Modified By:"] = "最後修改者："
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "按兩下某一列進行編輯。覆寫設定對整個帳號生效，並會取代 CombatMode 的預設值。"

-- Radial Menu: actions and preset wheels
L["Character Info"] = "角色資訊"
L["Spellbook"] = "法術書"
L["Legacy"] = "傳承"
L["Talents & Spellbook"] = "天賦與法術書"
L["Talents"] = "天賦"
L["World Map"] = "世界地圖"
L["All Bags"] = "所有背包"
L["Professions"] = "專業技能"
L["Achievements"] = "成就"
L["Quest Log"] = "任務日誌"
L["Guild & Communities"] = "公會與社群"
L["Group Finder"] = "隊伍搜尋器"
L["Collections"] = "收藏"
L["Housing Dashboard"] = "住宅面板"
L["Adventure Guide"] = "冒險指南"
L["Calendar"] = "行事曆"
L["Friends & Social"] = "好友與社交"
L["ACM Options"] = "ACM 選項"
L["Wave"] = "揮手"
L["Dance"] = "跳舞"
L["Cheer"] = "歡呼"
L["Bow"] = "鞠躬"
L["Salute"] = "敬禮"
L["Laugh"] = "大笑"
L["Flex"] = "炫耀肌肉"
L["Roar"] = "咆哮"
L["Thank"] = "感謝"
L["Clap"] = "鼓掌"
L["Point"] = "指向"
L["Cry"] = "哭泣"
L["Sit"] = "坐下"
L["Kneel"] = "跪下"
L["Reputation"] = "聲望"
L["Currency"] = "貨幣"
L["Mount Journal"] = "坐騎日誌"
L["Pet Journal"] = "寵物日誌"
L["Toy Box"] = "玩具箱"
L["Macros"] = "巨集"
L["Hello"] = "你好"
L["Bye"] = "再見"
L["Applaud"] = "喝采"
L["Shrug"] = "聳肩"
L["Yes"] = "是"
L["No"] = "否"
L["Kiss"] = "飛吻"
L["Flirt"] = "調情"
L["Rude"] = "無禮"
L["Ready"] = "準備好"
L["Victory"] = "勝利"
L["Ready Check"] = "準備確認"
L["Roll (1-100)"] = "擲骰子（1-100）"
L["Reload UI"] = "重新載入介面"
L["Leave Party"] = "離開隊伍"
L["Reset Instances"] = "重置副本"
L["Pull Countdown (10s)"] = "開怪倒數（10 秒）"
L["Role Check"] = "職責確認"
L["Convert to Raid"] = "轉換為團隊"
L["Summon Random Mount"] = "召喚隨機坐騎"
L["Take Screenshot"] = "截圖"
L["Sheathe / Unsheathe Weapons"] = "收起/拔出武器"
L["Loot Spec: Current Spec"] = "拾取專精：目前專精"
L["Invite Target"] = "邀請目標"
L["Focus Target"] = "設定專注目標"
L["Cancel Form"] = "取消形態"
L["Follow Target"] = "跟隨目標"
L["Duel Target"] = "決鬥目標"
L["Inspect Target"] = "觀察目標"
L["Toggle AFK"] = "切換暫離狀態"
L["Toggle Do Not Disturb"] = "切換勿擾狀態"
L["Camp (Log Out)"] = "露營（登出）"
L["Dismount"] = "下坐騎"
L["Leave Vehicle"] = "離開載具"
L["Mark Target: %s"] = "標記目標：%s"
L["Clear Target Mark"] = "清除目標標記"
L["World Marker: %s"] = "世界標記：%s"
L["Clear World Markers"] = "清除世界標記"
L["Interface"] = "介面"
L["Misc"] = "雜項"
L["Wheel %d"] = "輪盤 %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "你的角色巨集列表已滿。"
L["Your general macro list is full."] = "你的通用巨集列表已滿。"
L["Cannot delete a macro while in combat."] = "戰鬥中無法刪除巨集。"
L["Cannot save a macro while in combat."] = "戰鬥中無法儲存巨集。"
L["Enter a macro name."] = "請輸入巨集名稱。"
L["Macro names are limited to %d characters."] = "巨集名稱最多 %d 個字元。"
L["Enter the macro text to run after the targeting preline."] =
  "請輸入在瞄準前置行之後執行的巨集內容。"
L["Macro is %d characters over the %d limit."] =
  "巨集超出長度上限 %d 個字元（上限 %d）。"
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "巨集「%s」與目前前置行合併後已超出長度限制；請在準星瞄準巨集中編輯。"
L["Click to print URL to chat"] = "點擊將 URL 輸出到聊天"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "播放音效"
L["Yourself"] = "自己"
L["Other Players' Pets"] = "其他玩家的寵物"
L["Cycle Through"] = "循環範圍"
L["UI panels open"] = "介面視窗開啟時"
L["Ping key held"] = "按住標記鍵時"
L["Typing in chat"] = "在聊天中輸入時"
L["Unlock When"] = "解鎖時機"
L["Interaction Prompts"] = "互動提示"
L["Always shown"] = "始終顯示"
L["Hidden, hold %s to show"] = "隱藏，按住%s顯示"
L["Close windows when toggled on"] = "開啟時關閉視窗"
L["Sheath weapons"] = "收起武器"
L["Pulse cursor when toggled off"] = "關閉時閃動游標"
L["When Mouse Look Toggles"] = "切換滑鼠視角時"
L["Tooltips In Mouse Look"] = "滑鼠視角中的提示"
L["Tooltip visibility while in Mouse Look."] = "滑鼠視角下浮動提示的顯示方式。"
L["Enemies"] = "敵人"
L["Enemies + allies (Support Mode)"] = "敵人 + 友方（輔助模式）"
L["Nearest players"] = "最近的玩家"
L["Nearest, including NPCs and pets"] = "最近的，包括NPC和寵物"
L["Group order"] = "隊伍順序"
L["Group order, including pets"] = "隊伍順序，包括寵物"
L["Cycle Lock Order"] = "循環鎖定順序"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "它僅在滑鼠視角開啟時顯示，顏色會隨瞄準的對象變化。{施法回饋}會讓它在你施法時產生反應。\n\n{啟用準星}旁的齒輪可更改紋理和{反應顏色}。\n\n目標鎖定期間它會變成固定的圓點，輔助模式則使用專屬紋理。"
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "瞄準玩家一秒後，{互動提示}會顯示該玩家；按住互動鍵可開啟其選單。\n\n當此處的{NPC}和{物件}都勾選時，暴雪內建的互動圖示會隱藏，避免重複顯示。"
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "循環會跳過離線成員和位於其他區域的成員。\n• {循環範圍}會把你自己和寵物加入循環\n• {攻擊後保留友方}會在你施放有害法術後保留友方\n• {友方 HUD}還會顯示生命值和職責\n\n在輔助模式下，除非開啟{優先準星目標}，否則你選擇的友方優先於準星下的目標。"

-- Distance sliders.
L["Distance"] = "距離"
L["Distance between the HUD and the crosshair."] = "HUD與準星之間的距離。"
L["Distance between the Ally HUD and the crosshair."] = "友方 HUD 與準星之間的距離。"

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "選擇哪些功能會播放提示音。"
L["Turning Mouse Look on and off."] = "開啟和關閉滑鼠視角。"
L["Setting, clearing and cycling a Target Lock."] = "設定、清除和切換目標鎖定。"
L["Aiming and picking on Radial Menu wheels."] = "在輪盤選單的輪盤上瞄準和選擇。"
L["Ally Cycle moving to another ally."] = "友方循環切換到另一名友方。"
L["Who else Ally Cycle can stop on besides your group."] =
  "除了你的隊伍，友方循環還可以停在誰身上。"
L["Includes you in the cycle."] = "將你自己加入循環。"
L["Includes your own pet, after the group."] =
  "將你自己的寵物加入循環，排在隊伍之後。"
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "將隊伍或團隊中其他所有人的寵物加入循環，排在隊伍之後。"
L["Shows a unit frame for the selected group member."] = "顯示所選隊友的單位框架。"
L["Where the Ally HUD sits relative to the crosshair."] = "友方 HUD 相對於準星的位置。"
L["Shows a prompt when you aim at something interactable."] =
  "瞄準可互動目標時顯示提示。"
L["NPCs"] = "NPC"
L["Objects"] = "物件"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "對商人、任務給予者、屍體和其他生物顯示提示。"
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "對草藥、礦石、寶箱、郵箱和其他物件顯示提示。"
L["Release the cursor automatically in these situations."] =
  "在這些情況下自動釋放游標。"
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "遊戲視窗開啟期間釋放游標，視窗關閉後恢復滑鼠視角。"
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "按住標記鍵時釋放游標，讓你可以自由瞄準標記。"
L["Releases the cursor while you type in chat."] = "在聊天中輸入時釋放游標。"
L["How much the camera tilts. 0 keeps it level."] =
  "鏡頭傾斜的幅度。0 表示保持水平。"
L["Extra actions when Mouse Look turns on or off."] =
  "滑鼠視角開啟或關閉時的額外動作。"
L["Closes every open window when Mouse Look turns on."] =
  "滑鼠視角開啟時關閉所有已開啟的視窗。"
L["Sheaths your weapons together with Mouse Look."] = "隨滑鼠視角一起收起武器。"
L["Flashes the cursor when Mouse Look turns off."] = "滑鼠視角關閉時閃動游標。"
L["Locks targets you attack or heal."] = "自動鎖定你攻擊或治療的目標。"
L["Target Lock only engages when you press its key."] =
  "目標鎖定僅在你按下其按鍵時啟用。"
L["Switching between Off and the other options reloads the UI."] =
  "在「關閉」和其他選項之間切換會重新載入介面。"
L["Locks the enemy you attack."] = "鎖定你攻擊的敵人。"
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "還會鎖定你在輔助模式下治療的友方。有害法術在此模式下不會自動鎖定。"
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "輔助模式下鎖定切換鍵如何選擇下一個友方。"
L["The closest players."] = "最近的玩家。"
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "排除NPC和寵物時，友方寵物的名條會被隱藏。"
L["The closest friendly units, including NPCs and pets."] =
  "最近的友方單位，包括NPC和寵物。"
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "依隊伍或團隊順序。第一次按鍵會鎖定第一名成員（下一個）或最後一名成員（上一個）。"
L["Group order, with pets after the group."] = "依隊伍順序，寵物排在隊伍之後。"

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "按住開啟玩家選單"
L["Hold the Interact Key on a player for their menu."] =
  "對玩家按住互動鍵開啟其選單。"
L["Shows the prompt after aiming at a player for one second."] =
  "瞄準玩家一秒後顯示提示。"
L["Apply Shoulder Offset"] = "套用越肩偏移"
L["Whether the offset stays on when Mouse Look is off."] =
  "滑鼠視角關閉時偏移是否保持。"
L["Shoulder Offset stays constant at all times."] = "越肩偏移始終保持不變。"
L["Only In Mouse Look"] = "僅在滑鼠視角中"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "滑鼠視角關閉時，越肩偏移會平滑回到0。"
L["Pull camera to target"] = "鏡頭拉向目標"
L["Hide Blizzard focus frame"] = "隱藏暴雪專注目標框架"
L["While Locked"] = "鎖定目標時"
L["Optional extras that go with Target Lock."] = "與目標鎖定搭配的可選附加功能。"
L["Marks the locked target's nameplate."] = "在鎖定目標的名條上顯示標記。"
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "需要準星瞄準。 動態暈眩保護開啟時無法使用"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "隱藏暴雪的專注目標框架。專注目標與目標鎖定會保留。"

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "目標鎖定標記"
L["Marker Position"] = "標記位置"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "將標記拖到你希望它在鎖定目標名條上顯示的位置。"
L["Locked Target"] = "鎖定的目標"
L["X: %d   Y: %d"] = "X: %d   Y: %d"

-- TabTargetLock.lua: Target Lock Behavior, Toggle (Crosshair Only)
L["Toggle (Crosshair Only)"] = "切換（僅準星）"
L["Locks only the unit under the crosshair. Tap again to unlock. With no lock and nothing under the crosshair, it clears your target."] =
  "只鎖定準星下的單位。再次點按可解除鎖定。沒有鎖定且準星下沒有單位時，會清除你的目標。"
