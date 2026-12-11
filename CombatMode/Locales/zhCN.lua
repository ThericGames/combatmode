---------------------------------------------------------------------------------------
--  Locales/zhCN.lua — LOCALES — Chinese (Simplified) strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the zhCN client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "zhCN", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "zhCN" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "欢迎使用 Action Combat Mode！"
L["The configuration panel will open after you close this message."] =
  "关闭此消息后将打开设置面板。"
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "你可以随时使用 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r 重新打开。"
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090要恢复之前的设置，请使用选项面板中的|cffff5555卸载|r按钮。|r"
L["Mouse Look"] = "鼠标视角"
L["Flip Camera"] = "翻转镜头"
L["Swap Shoulder"] = "切换肩部视角"
L["Reset Mouse Look"] = "重置鼠标视角"
L["Ally Cycle Next"] = "友方循环：下一个"
L["Ally Cycle Previous"] = "友方循环：上一个"
L["Toggle Focus Target"] = "切换焦点目标"
L["Cycle Focus Next"] = "焦点循环：下一个"
L["Cycle Focus Previous"] = "焦点循环：上一个"
L["Radial Menu"] = "轮盘菜单"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "按键绑定更改"
L["deferred %s until combat ends."] = "%s已推迟到战斗结束后。"
L["failed to apply %s: %s"] = "应用%s失败：%s"
L["applied deferred binding updates."] = "已应用推迟的按键绑定更新。"
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50检测到 %s！|r 正在移交转向速度、肩部视角和动态俯仰。"
L["Cannot uninstall while in combat."] = "战斗中无法卸载。"
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "已恢复你之前的镜头/目标设置和默认的鼠标镜头按键绑定，并已禁用此插件。"
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "输入 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r 打开设置。"
L["camera and targeting CVars restored."] = "已恢复镜头和目标选择 CVar。"
L["Cannot open settings while in combat."] = "战斗中无法打开设置。"
L["Cannot open this editor while in combat."] = "战斗中无法打开此编辑器。"
L["Cannot open editor while in combat."] = "战斗中无法打开编辑器。"
L["cannot edit Reticle Targeting CVars while in combat."] =
  "战斗中无法编辑准星选目标的 CVar。"
L["cannot reset Reticle Targeting CVars while in combat."] =
  "战斗中无法重置准星选目标的 CVar。"
L["MOVEANDSTEER unbind"] = "解除 MOVEANDSTEER 绑定"
L["restore default mouse camera bindings"] = "恢复默认的鼠标镜头按键绑定"
L["Minimum Zoom"] = "最小缩放"
L["ally cycle bindings"] = "友方循环按键绑定"
L["radial menu"] = "轮盘菜单"
L["target lock keybinding"] = "锁定目标按键绑定"
L["cycle focus next keybinding"] = "焦点循环下一个按键绑定"
L["cycle focus previous keybinding"] = "焦点循环上一个按键绑定"
L["ally cycle next keybinding"] = "友方循环下一个按键绑定"
L["ally cycle previous keybinding"] = "友方循环上一个按键绑定"
L["radial menu keybinding"] = "轮盘菜单按键绑定"
L["reticle interact keybinding"] = "准星交互按键绑定"
L["mouse look keybinding"] = "鼠标视角按键绑定"
L["flip camera keybinding"] = "翻转镜头按键绑定"
L["reset mouse look keybinding"] = "重置鼠标视角按键绑定"
L["swap shoulder keybinding"] = "切换肩部视角按键绑定"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "鼠标视角"
L["CONTROLS"] = "操作"
L["ACTION CAMERA"] = "动作镜头"
L["VIGNETTE"] = "暗角"
L["MOUSE LOOK CONDITIONS"] = "鼠标视角条件"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "当自定义 Lua 条件为真时，保持鼠标视角开启或关闭。"
L["Force Lock Condition"] = "强制锁定条件"
L["Force Unlock Condition"] = "强制解锁条件"
L["SPELL RULES"] = "法术规则"
L["MACRO COMPOSER"] = "宏编辑器"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "选择哪些法术不使用准星瞄准、在准星处施放，或用队伍轮盘瞄准。"
L["Camera Features"] = "镜头功能"
L["Crosshair Target"] = "准星目标"
L["Soft Target"] = "软目标"
L["Mouse Look is on"] = "鼠标视角已开启"
L["In combat"] = "战斗中"
L["Talking to an NPC"] = "与NPC对话中"
L["Any checked"] = "任一勾选项"
L["All checked"] = "所有勾选项"
L["Off"] = "关闭"
L["Control relinquished to %s"] = "已将控制权交给 %s"
L["Disabled while Motion Sickness Protection is on"] = "动态眩晕保护开启时不可用"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "将光标锁定在准星位置，移动鼠标即可转向，无需按住右键。"
L["Mouse Look Keybind"] = "鼠标视角按键"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "点按切换鼠标视角，按住释放光标。"
L["Interact Keybind"] = "交互按键"
L["Tap to interact."] = "点按即可互动。"
L["Players"] = "玩家"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "瞄准玩家一秒后，辅助HUD会显示提示，此时长按该键即可打开其右键菜单。"
L["NPCs and objects"] = "NPC和物体"
L["Interacts as normal with what you chose in Interact With."] =
  "照常与“交互对象”中选择的目标交互。"
L["Interact With"] = "交互对象"
L["What the Interact Key acts on."] = "交互键作用于什么。"
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "仅限准星正下方的对象。更精确，但需要瞄准。"
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "你的当前目标；没有目标时由游戏在你面前选取。更宽松，无需精确瞄准。"
L["Flip Camera Keybind"] = "翻转镜头按键"
L["Tap to flip the camera, or hold to peek behind you."] =
  "点按翻转镜头，按住则可回头查看。"
L["Fixes a stuck cursor on macOS."] = "修复 macOS 上卡住的光标。"
L["Motion Sickness Protection"] = "动态眩晕保护"
L["Leaves Blizzard's Motion Sickness settings untouched."] = "不改动暴雪的晕动症设置。"
L["Turn Speed"] = "转向速度"
L["How fast the camera turns in Mouse Look."] = "鼠标视角下镜头的转动速度。"
L["Closest the camera can zoom in. 0 turns it off."] =
  "镜头最近可拉近的距离。0 为关闭。"
L["Pitch Strength"] = "俯仰强度"
L["Shoulder Offset"] = "越肩偏移"
L["Moves the camera left or right of your character."] = "将镜头移到角色左侧或右侧。"
L["Swap Shoulder Keybind"] = "切换肩膀按键"
L["Mirrors Shoulder Offset to the other side."] = "将越肩偏移镜像到另一侧。"
L["Remember Last State"] = "记住上次状态"
L["On"] = "开启"
L["Initial Mouse Look State"] = "鼠标视角初始状态"
L["Mouse Look's state after a loading screen."] = "载入界面后鼠标视角的初始状态。"
L["Vignette Shows When"] = "暗角显示条件"
L["Darkens the screen edges in these situations."] = "在这些情况下使屏幕边缘变暗。"
L["Vignette Match"] = "暗角匹配方式"
L["One situation is enough."] = "满足一种情况即可。"
L["Every checked situation at once."] = "所有勾选的情况同时满足。"
L["How the checked situations combine."] = "勾选的情况如何组合。"

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "任何硬目标"
L["Locked Target Only"] = "仅锁定的目标"
L["Soft Target (Blizzard)"] = "软目标（暴雪）"
L["Hidden"] = "隐藏"
L["Toggle"] = "切换"
L["Switch Target"] = "切换目标"
L["A UI Reload is required when making this change. Proceed?"] =
  "进行此更改需要重载界面。是否继续？"
L["Create New Macro"] = "创建新宏"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "编写一个以准星瞄准前置行开头的宏。"
L["Unavailable in combat."] = "战斗中不可用。"
L["Drag to a button on your action bars to use."] = "拖到动作条按钮上即可使用。"
L["Right-click to edit"] = "右键编辑"
L["+%d more in /macro"] = "/macro 中还有 %d 个"
L["Reticle Targeting Macros"] = "准星瞄准宏"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "你自己编写的宏不带准星瞄准。请在此处创建，然后拖到动作条上。"
L["Reticle Targeting"] = "准星瞄准"
L["Reticle Targeting Behavior"] = "准星瞄准行为"
L["RETICLE TARGETING"] = "准星瞄准"
L["TARGETING EDITORS"] = "瞄准编辑器"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "启用基于瞄准的单位选取，并可精确放置地面法术和范围技能。"
L["Aim at units to target them, instead of Tab."] = "瞄准单位即可选取目标，无需 Tab。"
L["Standard"] = "标准"
L["Strict Crosshair"] = "严格准星"
L["Tab-targeting as the game normally does it."] = "使用游戏默认的 Tab 切换目标方式。"
L["Switching to or from Off reloads the UI."] =
  "切换到“关闭”或从“关闭”切换时会重载界面。"
L["Click Casting Only"] = "仅点击施法"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "仅对点击施法绑定应用准星瞄准逻辑。"
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "如果其他插件管理你的动作条，或准星瞄准导致兼容性问题，请开启此项：你的按键绑定将保持原样。使用 Bartender4、Dominos 或 ElvUI 时会自动开启。"
L["Start Auto Attack With Abilities"] = "使用技能时开始自动攻击"
L["Harmful abilities also start auto attack."] = "伤害性技能同时启动自动攻击。"
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "通过准星选取目标的按键使用伤害性技能时，即使该技能暂时无法使用，也会开始自动攻击。"
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "自动攻击可能打破闷棍或变形术等控制效果，也可能破除潜行。"
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "用准星瞄准单位即可选中目标，并有一定余地：准星下没有目标时，游戏可以选取你面前的敌人（软目标选取）。"
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "必须精确瞄准敌人：没有备选目标，且在没有敌对目标时你的攻击不会生效。"
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "你自己编写的宏不会获得此目标选取方式。请使用宏编辑器创建，它会自动为你添加。"
L["Your custom targeting preline is in use"] = "正在使用你的自定义瞄准前置行"
L["Excluded Spells"] = "排除的法术"
L["Spells that ignore Reticle Targeting."] = "忽略准星瞄准的法术。"
L["Cast At Crosshair"] = "在准星处施放"
L["Ground spells to cast at the crosshair location."] = "在准星位置施放的地面法术。"
L["TARGET LOCK"] = "目标锁定"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "锁定目标以防止误切换，并在单位间循环以优先处理特定单位。"
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "警告：目标锁定会使用你的焦点目标。其他任何设置焦点的功能都会与之冲突。"
L["Target Lock Keybind"] = "目标锁定按键"
L["Lock the reticle to a target, preventing it from swapping."] =
  "将准星锁定在目标上，防止其切换。"
L["Cycle Lock - Next"] = "循环锁定 - 下一个"
L["Moves Target Lock to the next nearby target."] =
  "将目标锁定切换到下一个附近目标。"
L["Cycle Lock - Previous"] = "循环锁定 - 上一个"
L["Moves Target Lock to the previous nearby target."] =
  "将目标锁定切换到上一个附近目标。"
L["Target Lock Behavior"] = "目标锁定行为"
L["What the Target Lock key does when you press it."] = "按下目标锁定键时的行为。"
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "锁定你的目标或准星下的单位。再次点按可解除锁定。"
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "锁定准星下的单位，并替换当前的锁定。准星下没有目标时点按可解除锁定。瞄准已锁定的单位则保持锁定。"
L["Auto Target Lock"] = "自动目标锁定"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "将镜头拉向被锁定的目标，使其保持在焦点中。仅对敌对目标有效。"
L["TARGETING INDICATORS"] = "目标指示"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "在世界中高亮显示目标的视觉指示，便于辨认。"
L["Target Outline"] = "目标轮廓"
L["Show an outline effect on your target."] = "在你的目标上显示轮廓效果。"
L["Only available on Retail"] = "仅在正式服可用"
L["Selection Circle"] = "选择圈"
L["Which target gets Blizzard's selection circle."] = "哪个目标显示暴雪的选中光圈。"
L["The circle under whatever you have targeted, enemy or friendly."] =
  "显示在你选中的任何目标（无论敌友）脚下的圈。"
L["The circle only under your Target Lock."] = "仅显示在你的锁定目标脚下。"
L["Leaves it to the game."] = "交给游戏决定。"
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "暴雪会从角色模型前方的扇形区域中选取软目标，不会考虑准星位置或越肩偏移。"
L["No selection circle."] = "不显示选择圈。"

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "准星"
L["CROSSHAIR"] = "准星"
L["SITUATIONAL CROSSHAIR"] = "情境准星"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "会对目标和战斗状态做出反应的动态准星，可提升精度并引导准星瞄准。"
L["Enable Crosshair"] = "启用准星"
L["Shows a reactive crosshair while in Mouse Look."] = "在鼠标视角下显示动态准星。"
L["Cast Feedback"] = "施法反馈"
L["Crosshair provides visual feedback while casting."] = "施法时准星会提供视觉反馈。"
L["Inactive"] = "未激活"
L["Scale"] = "缩放"
L["Scales the size of the crosshair."] = "缩放准星的大小。"
L["Vertical Position"] = "垂直位置"
L["Move the crosshair up or down from screen center."] =
  "将准星从屏幕中心上移或下移。"
L["ASSIST HUD"] = "辅助HUD"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "瞄准敌人时引导技能循环，并显示交互提示的HUD。"
L["Next-cast Suggestion"] = "下一个施法建议"
L["Shows the Assisted Highlight's next spell on your target."] =
  "瞄准目标时显示辅助高亮的下一个法术。"
L["Always"] = "始终"
L["Only In Combat"] = "仅战斗中"
L["Hold"] = "按住"
L["Interactable Name"] = "可交互目标名称"
L["Position"] = "位置"
L["Which side of the crosshair the HUD appears on."] = "HUD显示在准星的哪一侧。"
L["Left"] = "左"
L["Right"] = "右"
L["Scales the size of the HUD."] = "缩放HUD的大小。"

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "已修改的暴雪动作"
L["Blizzard Actions"] = "暴雪动作"
L["Base"] = "基础"
L["Shift"] = "Shift"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "清除目标"
L["Target Crosshair"] = "以准星选取目标"
L["Clear Focus"] = "清除焦点"
L["Start Attack"] = "开始攻击"
L["Lock and Attack"] = "锁定并攻击"
L["Pet Attack"] = "宠物攻击"
L["Toggle Focus Enemy"] = "切换焦点（敌人）"
L["Run MACRO"] = "运行 MACRO"
L["— none —"] = "— 无 —"
L["Override this click during Mouse Look."] = "在鼠标视角期间覆盖此次点击。"
L["Action"] = "动作"
L["Macro"] = "宏"
L["Select a macro"] = "选择宏"
L["No targeting"] = "无瞄准"
L["Left Click"] = "左键点击"
L["Right Click"] = "右键点击"
L["Shift + Left Click"] = "Shift + 左键点击"
L["Shift + Right Click"] = "Shift + 右键点击"
L["Ctrl + Left Click"] = "Ctrl + 左键点击"
L["Ctrl + Right Click"] = "Ctrl + 右键点击"
L["Alt + Left Click"] = "Alt + 左键点击"
L["Alt + Right Click"] = "Alt + 右键点击"
L["Click Casting"] = "点击施法"
L["CLICK CASTING"] = "点击施法"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "为左键和右键点击指定在鼠标视角期间生效的覆盖动作。"
L["Account-Wide Binds"] = "账号通用绑定"
L["Share Click Casting binds across all characters."] =
  "在所有角色之间共享点击施法绑定。"
L["Click Binds"] = "点击绑定"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "基础、Shift、Ctrl 和 Alt 各自拥有独立的左键和右键点击动作。"

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "轮盘菜单的轮盘"
L["Forever"] = "Forever"
L["Minimal"] = "极简"
L["Clear Slice"] = "清空扇区"
L["Add Action"] = "添加动作"
L["Make First"] = "设为第一个"
L["Remove Action"] = "移除动作"
L["A slice holds up to %d actions."] = "一个扇区最多有 %d 个动作。"
L["Right-click to remove this slice."] = "右键点击移除此扇区。"
L["Right-click to remove this action."] = "右键点击移除此动作。"
L["Action %d of %d. Scroll to see the others."] =
  "第 %d 个动作，共 %d 个。滚动鼠标滚轮查看其他动作。"
L["UI Actions"] = "界面动作"
L["Emotes"] = "表情"
L["Commands"] = "命令"
L["Markers"] = "标记"
L["Slice"] = "扇区"
L["Choose an action"] = "选择动作"
L["Presets"] = "预设"
L["New Wheel"] = "新轮盘"
L["Wheel"] = "轮盘"
L["You can have up to %d wheels."] = "最多可以有 %d 个轮盘。"
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "无法放入轮盘。请使用法术、物品、玩具、坐骑或宏。"
L["Replace %s"] = "替换%s"
L["Click to replace the shown action or manage the slice."] =
  "点击可替换当前显示的动作或管理该扇区。"
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "点击 + 添加另一个动作，或将法术、物品、玩具、坐骑或宏拖到这里。"
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "向该扇区添加另一个动作（已用 %d / %d）。轮盘打开时，指向该扇区并滚动鼠标滚轮即可切换动作。"
L["Empty Slice"] = "空扇区"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "将法术、物品、玩具、坐骑或宏拖到此处，或点击以设置动作。空扇区不会出现在轮盘中。"
L["A wheel needs at least one slice."] = "轮盘至少需要一个扇区。"
L["Click to rename this wheel"] = "点击重命名此轮盘"
L["Previous wheel"] = "上一个轮盘"
L["Next wheel"] = "下一个轮盘"
L["Click to select this wheel, drag to reorder"] = "点击选择此轮盘，拖动可重新排序"
L["Add Slice"] = "添加扇区"
L["A wheel holds up to %d slices."] = "一个轮盘最多有 %d 个扇区。"
L["Remove Wheel"] = "移除轮盘"
L["Deletes this wheel and all of its slices."] = "删除此轮盘及其所有扇区。"
L["You need at least one wheel."] = "至少需要一个轮盘。"
L["Remove this wheel and all of its slices?"] = "要移除此轮盘及其所有扇区吗？"
L["Add Wheel"] = "添加轮盘"
L["Pick a preset wheel or a blank one."] = "选择预设轮盘或空白轮盘。"
L["Add an action"] = "添加动作"
L["Click a slice's + (up to %d per slice)."] =
  "点击扇区上的 +（每个扇区最多 %d 个）。"
L["See actions"] = "查看动作"
L["Scroll over the slice."] = "在扇区上滚动鼠标滚轮。"
L["Replace"] = "替换"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "点击扇区，或将法术、物品、玩具、坐骑或宏拖到扇区上。"
L["Reorder"] = "调整顺序"
L["Drag a slice around the wheel."] = "沿轮盘拖动扇区。"
L["Remove"] = "移除"
L["Right-click."] = "右键点击。"
L["RADIAL MENU"] = "轮盘菜单"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "为法术、物品、宏、表情和界面快捷方式创建快速访问轮盘。"
L["Radial Menu Keybind"] = "轮盘菜单按键"
L["Hold to open, aim, then release."] = "按住打开，瞄准后松开。"
L["Radial Menu Style"] = "轮盘菜单样式"
L["Choose the appearance of the Radial Menu wheels."] = "选择轮盘菜单的外观。"
L["Radial Menu Scale"] = "轮盘菜单缩放"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "缩放轮盘菜单和队伍轮盘的大小。"
L["Party Wheel Spells"] = "队伍轮盘法术"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "按住按键时会打开队伍选取轮盘的增益法术。"
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "手动解锁后会保持解锁，直到条件变为假再变为真。"
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "手动锁定后会保持锁定，直到条件变为假再变为真。"
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "当法术命中准星下的敌人时生效。治疗专精默认开启。"
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "动态俯仰会在你移动镜头时让它倾斜。数值越低，倾斜越小，角色在屏幕上的位置越高。"
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "切换窗口后，游戏可能仍占用你的光标。此按键会开启再关闭鼠标视角来释放光标。"
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "瞄准某个扇区时滚动滚轮，可切换它的动作。在其他位置滚动则切换轮盘。"
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "施放这些法术前不会选取目标，它们会按游戏默认方式施放，通常是对你的当前目标。"
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "按一下即可在准星处施放法术，无需再点击指示圈。只添加指向地面的法术。"
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "把你的辅助法术放在这一页。退出辅助模式后会回到第 1 页。"
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "退出辅助模式后，会恢复你原来的姓名板设置。"
L["Flick and release"] = "滑动并松开"
L["Casts on that party member."] = "对该队友施法。"
L["Return to center"] = "回到中心"
L["Casts on yourself."] = "对自己施法。"
L["Tap"] = "轻按"
L["Casts on your friendly target, or yourself if none is selected."] =
  "对友方目标施法，未选择目标时对自己施法。"
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "编辑每个轮盘的扇区，重命名轮盘，以及添加或移除轮盘。"

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "顶部"
L["Bottom"] = "底部"
L["Ally Cycle"] = "友方循环"
L["ALLY CYCLE"] = "友方循环"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "战斗与辅助无缝衔接：增益法术以友方为目标，而伤害法术仍锁定准星下的敌方目标。"
L["Ally Cycle - Next"] = "友方循环 - 下一个"
L["Target the next group member."] = "选定下一位队伍成员。"
L["Ally Cycle - Previous"] = "友方循环 - 上一个"
L["Target the previous group member."] = "选定上一位队伍成员。"
L["Your Pet"] = "你的宠物"
L["Keep Ally After Harm"] = "攻击后保留友方"
L["Re-targets your ally after a harmful spell."] = "施放伤害法术后重新选中友方。"
L["Disabled while Auto Target Lock is on"] = "自动目标锁定开启时已禁用"
L["Show Ally HUD"] = "显示友方 HUD"
L["Scales the size of the Ally HUD."] = "缩放友方 HUD 的大小。"

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "辅助模式"
L["Support Mode Self-Cast"] = "辅助模式自我施法"
L["support mode keybinding"] = "辅助模式按键绑定"
L["support mode self-cast keybinding"] = "辅助模式自我施法按键绑定"
L["SUPPORT MODE"] = "辅助模式"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "一种以支援为核心的模式：启用后会将主动作条切换到所选的辅助动作条页。通过点击施法，该页上的增益法术可以以准星下的友方单位为目标。"
L["Support Mode Keybind"] = "辅助模式按键"
L["Self-Cast Keybind"] = "自我施法按键"
L["Hold to cast helpful click-casts on yourself."] =
  "按住可将点击施法的增益法术施放给自己。"
L["Your target and Target Lock don't change."] = "你的目标和目标锁定不会改变。"
L["Prioritize Crosshair Target"] = "优先准星目标"
L["Favors the ally under your crosshair."] = "优先选择准星下的友方。"
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "准星下的友方优先于你的友方目标（例如用友方循环选中的目标）。"
L["Your selected target comes first."] = "优先已选中的目标。"
L["Tap to toggle Support Mode on or off."] = "点按以开启或关闭辅助模式。"
L["Support Bar Page"] = "辅助动作条页"
L["The action bar shown in Support Mode."] = "辅助模式中显示的动作条。"
L["Don't Swap"] = "不切换"
L["Page %d"] = "第 %d 页"
L["Requires Reticle Targeting"] = "需要准星瞄准"
L["Support"] = "辅助"
L["Nameplates"] = "姓名板"
L["Which nameplates show in Support Mode."] = "辅助模式中显示哪些姓名板。"
L["Don't Change"] = "不更改"
L["Friendly Only"] = "仅友方"
L["Friendly and Enemy"] = "友方和敌方"
L["Hide All"] = "全部隐藏"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "自动解锁"
L["AUTO UNLOCK"] = "自动解锁"
L["INTERACTION"] = "交互"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "选择交互键对准星下目标的作用方式。"
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "在需要时自动释放光标，例如打开窗口、使用信号、聊天或骑乘特定坐骑时。"
L["Unlock Mounts"] = "解锁坐骑"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "骑乘这些坐骑时，光标保持解锁。"
L["Extra Windows"] = "额外窗口"
L["Other windows that free your cursor while open."] = "打开时会释放光标的其他窗口。"

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "高级"
L["SOUNDS"] = "音效"
L["Control the sound cues used by some of the other features."] =
  "控制其他一些功能所使用的提示音。"
L["Lua code that keeps Mouse Look on while true."] =
  "为真时保持鼠标视角开启的 Lua 代码。"
L["Lock Once"] = "仅锁定一次"
L["Acts only when the condition first turns true."] = "仅在条件刚变为真时生效。"
L["Lua code that keeps Mouse Look off while true."] =
  "为真时保持鼠标视角关闭的 Lua 代码。"
L["Unlock Once"] = "仅解锁一次"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "只要自定义 Lua 条件为真，就更换准星外观。"
L["Edit"] = "编辑"
L["Situational Appearance"] = "情境外观"
L["Crosshair textures used while that condition is true."] =
  "该条件为真时使用的准星材质。"
L["Situational Condition"] = "情境条件"
L["Lua code that switches to the Situational Appearance while true."] =
  "为真时切换为情境外观的 Lua 代码。"
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "修改 Action Combat Mode 默认的准星瞄准 CVar 和瞄准宏前置行。"
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "警告：编辑这些值可能会导致准星瞄准和目标锁定失效。"
L["Reticle Targeting CVar Editor"] = "准星瞄准 CVar 编辑器"
L["Targeting Macro Prelines Editor"] = "瞄准宏前置行编辑器"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "上一步"
L["Next"] = "下一步"
L["Finish"] = "完成"
L["Skip tour"] = "跳过引导"
L["Learn more about this feature"] = "了解此功能的更多信息"
L["Assist HUD"] = "辅助 HUD"
L["Target Lock"] = "目标锁定"
L["Party Wheel"] = "队伍轮盘"
L["Set a Mouse Look key"] = "设置鼠标视角按键"
L["Set an Interact key"] = "设置交互按键"
L["Set a Target Lock key"] = "设置目标锁定按键"
L["Set a Cycle Lock - Next key"] = "设置“循环锁定 - 下一个”按键"
L["Set a Cycle Lock - Previous key"] = "设置“循环锁定 - 上一个”按键"
L["Set a Radial Menu key"] = "设置轮盘菜单按键"
L["Set an Ally Cycle - Next key"] = "设置“友方循环 - 下一个”按键"
L["Set an Ally Cycle - Previous key"] = "设置“友方循环 - 上一个”按键"
L["Set a Support Mode key"] = "设置支援模式按键"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "一种以支援为核心的模式：启用后会将主动作条切换到所选的{辅助动作条页}。通过{点击施法}，该页上的{增益法术}可以以准星下的友方单位为目标。\n\n请设置你的按键。"
L["Turning Reticle Targeting on or off reloads the UI."] =
  "开启或关闭准星瞄准会重新加载界面。"
L["Needs Reticle Targeting."] = "需要准星瞄准。"
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "按键的作用如下：\n• {点按}鼠标视角键可开启或关闭\n• {按住}可在按住期间释放光标\n• {点按}交互键可与瞄准的目标交互\n• 对玩家{按住}交互键可打开其菜单"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "通过宏编辑器生成的宏会在你更改瞄准选项时自动更新。\n\n请注意，宏限制为 255 个字符。"
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "目标锁定使用游戏的焦点目标，因此其他设置焦点的插件或宏会造成干扰。\n• 准星变为固定的圆点，并有标记跟随被锁定的姓名板；{目标锁定标记}旁的齿轮可移动该标记\n• 准星瞄准的施法仍会作用于被锁定的单位\n• {自动目标锁定}会自动锁定你所攻击的敌人；选择{敌人 + 友方（辅助模式）}时还会锁定你在该模式下治疗的友方"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "轮盘每页显示 8 名成员，包含头像、生命值和职责；{滚动}鼠标滚轮可翻页。死亡、离线或超出范围的成员会变暗，离线成员无法选取。\n\n不在此列表中的法术照常施放。{Esc} 或{右键}可关闭轮盘而不施法。"
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{解锁时机}决定哪些情况会释放光标：打开窗口、按住信号键或在聊天中输入。\n\n有两个列表可以自行添加：\n• {解锁坐骑}：兼具商人功能的坐骑，使用时光标保持自由\n• {额外窗口}：任何其他窗口；输入名称搜索，或用检查按钮找到它\n\n如需完全自定义的规则，可在高级标签页中填写 Lua 条件。"
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "模式开启时，点击施法按钮上的增益法术会依次作用于下列第一个存在的目标：\n• 你{目标锁定}的盟友\n• 你的友方目标（例如{友方循环}选中的人）\n• 准星下的盟友\n• 你面前的盟友\n\n{优先准星目标}会把准星处的盟友排在友方目标之前。没有盟友时，由游戏的自我施法设置决定是否施放在你身上。\n\n伤害法术仍以敌人为目标，{姓名板}决定显示哪些姓名板。这一切在战斗中同样有效。"
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "准星瞄准只会选择{敌人}。增益法术保留你的友方目标，因此请用{友方循环}、{辅助模式}或{队伍轮盘}来选中盟友。\n\n另外值得了解：\n• 宏按钮上的法术需要使用下方{宏编辑器}创建的宏\n• {排除的法术}中的法术会跳过瞄准逻辑\n• 目标锁定标签页中的{自动目标锁定}会锁定你攻击的敌人，使准星不再切换"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "通常，通过准星瞄准施放的地面指向法术会暂时关闭鼠标视角，让你手动选择位置。此列表中的法术则会自动施放在准星所指的地面位置。\n\n典型的例子有{暴风雪}、{英勇飞跃}或{枯萎凋零}。如果某个地面法术仍会暂停鼠标视角让你手动放置，就把它加到这里。"
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "绑定仅在鼠标视角开启时生效。开启准星瞄准后，绑定的法术会先以准星下的敌人为目标，增益法术则保留你的友方目标。\n\n{账号通用绑定}让你所有角色共用同一套绑定。"
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "每个轮盘最多有{8个扇区}，每个扇区最多有{5个动作}，最多可保留{5个轮盘}。在下方编辑器中：\n• 点击扇区上的 {+} 添加更多动作\n• {点击}扇区可选择快捷方式或表情，替换当前显示的动作\n• 把法术、物品、坐骑或宏{拖到}扇区上即可添加\n• 在扇区上{滚动滚轮}查看其他动作\n• {右键}移除显示的动作或扇区\n• 拖动可移动位置\n\n轮盘打开时按{Esc}或{右键}会取消，不使用任何内容。"
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "将光标锁定在屏幕中央，通过移动鼠标来转向，无需再按住右键。\n\n设置一个{切换按键}，以及一个与瞄准目标{交互的按键}。"
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "可根据目标和战斗状态自动变化、完全可自定义的准星。"
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "瞄准敌人时，准星旁的 HUD 会建议你的{下一个法术}并显示其按键。\n\n瞄准可交互的目标时，则显示其{名称}和你的{交互按键}。"
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "只需瞄准即可选定敌人，并将指向性法术和范围技能直接释放在准星所指之处，无需 Tab 选目标。"
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "应在准星位置释放的指向性法术。\n\n输入{法术名称或 ID}即可添加。"
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "作为宏的动作按钮无法自行继承准星瞄准。\n\n点击 {+} 打开{宏编辑器}，在其中编写宏，系统会自动为其添加瞄准逻辑。\n\n然后将它从此列表拖到你的动作条上；{右键点击}图标可进行编辑。"
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "一键锁定目标，让准星不再切换。锁定期间，循环按键会跳到附近的敌人，在辅助模式下则跳到附近的盟友。\n\n{目标锁定行为}决定再次按键是解除锁定（{切换}），还是将锁定转移到准星下的目标（{切换目标}）。\n\n设置你的按键。"
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "在鼠标视角下将鼠标点击变为动作，例如用{左键和右键}施放动作条上的法术。\n\n选择每次点击的功能，可搭配或不搭配{修饰键}。"
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "在战斗中也可使用的{法术、物品、宏和快捷方式}轮盘。\n\n按住按键，将鼠标移向某个扇区，松开即可使用。\n\n{滚动滚轮}可切换所瞄准扇区的动作，或切换轮盘。"
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "按住此处列出的{增益法术}的按键，打开队伍成员轮盘。移向某位成员并松开即可对其施放，回到{中心}则对自己施放。\n\n{轻按}按键则对你的友方目标施放，没有目标时对自己施放。\n\n输入{法术名称或 ID}即可添加。"
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "在鼠标视角下循环切换队伍成员，让{增益法术}作用于友方，而{伤害法术}仍打向敌人。\n\n{友方 HUD}会显示当前选中的成员。\n\n设置你的循环按键。"
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "打开{背包、地图或其他窗口}时鼠标视角会暂停，关闭后恢复。\n\n添加同样需要使其暂停的{坐骑或额外框体}。"

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "新增内容"
L["See what's new in this version"] = "查看此版本的新增内容"
L["Link"] = "链接"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "复制 %s 的链接（Ctrl+C），然后粘贴到浏览器中。"
L["Character-specific option."] = "角色专属选项。"
L["ON"] = "开"
L["OFF"] = "关"
L["Are you sure?"] = "确定吗？"
L["> Press key (ESC clears) <"] = "> 请按键（ESC 清除）<"
L["WoW API Documentation"] = "WoW API 文档"
L["Pick a frame on screen"] = "在屏幕上选取框体"
L["Pick a frame"] = "选取框体"
L["Silence Alerts"] = "静默提示"
L["Debug Mode"] = "调试模式"
L["Reset to Defaults"] = "恢复默认设置"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "将 Action Combat Mode 的所有设置恢复为默认值并重新加载吗？"
L["Uninstall"] = "卸载"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "要卸载 Action Combat Mode 吗？\n\n这将恢复你之前的镜头和目标设置，禁用此插件并重新加载。"
L["View the changelog"] = "查看更新日志"
L["Run the setup wizard again?"] = "要重新运行设置向导吗？"
L["Run the setup wizard"] = "运行设置向导"
L["GitHub Repository"] = "GitHub 仓库"
L["Discord Server"] = "Discord 服务器"
L["%s · Section"] = "%s · 分区"
L["Sidebar"] = "侧边栏"
L["Search options..."] = "搜索选项..."
L["No matching options"] = "没有匹配的选项"
L["Section"] = "分区"
L["Tab"] = "标签页"
L["Color"] = "颜色"
L["All Ranks"] = "所有等级"
L["Type spell name or ID…"] = "输入法术名称或 ID…"
L["Type mount name or spell ID…"] = "输入坐骑名称或法术 ID…"
L["Type a frame name…"] = "输入框体名称…"
L["Blizzard"] = "暴雪"
L["Addon"] = "插件"
L["open"] = "已打开"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "点击一个框体即可将其添加到列表。右键点击或按 Esc 取消。"
L["Line %d: %s"] = "第 %d 行：%s"
L["Unknown API: %s - did you mean %s?"] = "未知 API：%s，你是想输入 %s 吗？"
L["Unknown API: %s"] = "未知 API：%s"
L["%s (+%d more)"] = "%s（另有 %d 个）"
L["Version: %s"] = "版本：%s"
L["Use the button below to open Action Combat Mode options."] =
  "使用下方按钮打开 Action Combat Mode 选项。"
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "你也可以在聊天框中输入 |cff69ccf0/acm|r 或 |cff69ccf0/actioncombatmode|r。"
L["Open Options"] = "打开选项"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d 个字符"
L["%s (over the macro limit)"] = "%s（超出宏长度限制）"
L["Auto Target Lock: %s"] = "自动目标锁定：%s"
L["Strict Crosshair adds %d characters to your lines."] =
  "严格准星会为你的内容添加 %d 个字符。"
L["Preline: No Auto Lock"] = "前置行：无自动锁定"
L["Preline: Auto Lock"] = "前置行：自动锁定"
L["Macro Composer"] = "宏编辑器"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "与你当前准星瞄准设置相匹配的瞄准前置行会自动添加到你的行之前，作为宏中的高亮部分。如需修改，请使用“%s”下的前置行编辑器。"
L["Macro Name"] = "宏名称"
L["Enter a macro name"] = "输入宏名称"
L["Saved to your general macros."] = "将保存到你的通用宏中。"
L["Saved to your character macros."] = "将保存到你的角色宏中。"
L["Macro Text"] = "宏内容"
L["Delete Macro"] = "删除宏"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "删除此宏？使用它的所有动作条按钮都会被清空。"
L["Save Macro"] = "保存宏"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "前置行不得超过 %d 个字符（需在宏的 255 字符上限内为 /click 留出空间）。"
L["Inactive — Auto Target Lock is OFF"] = "未激活 — 自动目标锁定已关闭"
L["Inactive — Auto Target Lock is ON"] = "未激活 — 自动目标锁定已开启"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "自定义启用准星瞄准时在每个技能前注入的瞄准前置行。\n\n• 只有与你当前 %s 设置相匹配的前置行处于激活状态。\n• 每条前置行最多 %s 个字符——SecureActionButton 宏上限为 %s，其余部分保留给末尾的 %s 行。"
L["Use %s to reload and pick up edits."] = "使用 %s 重新加载并应用修改。"
L["Apply Changes"] = "应用更改"
L["Hostile"] = "敌对"
L["NPC"] = "NPC"
L["Player"] = "玩家"
L["Object"] = "物体"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "选择一个标签页，自定义准星在瞄准不同类型单位时的颜色和透明度。\n\n• %s和%s动画使用敌对颜色。\n• 未激活的准星状态使用基础样式。"
L["Reset to Default"] = "恢复默认"
L["Reset All Colors"] = "恢复所有颜色默认值"
L["Show the inactive crosshair"] = "显示未激活的准星"
L["Show the active crosshair"] = "显示激活的准星"
L["Show the mounted crosshair"] = "显示骑乘时的准星"
L["Show the disabled crosshair"] = "显示已禁用的准星"
L["Hide the inactive crosshair"] = "隐藏未激活的准星"
L["Hide the active crosshair"] = "隐藏激活的准星"
L["Hide the mounted crosshair"] = "隐藏骑乘时的准星"
L["Hide the disabled crosshair"] = "隐藏已禁用的准星"
L["Nothing is drawn while you are not aiming at anything."] =
  "未瞄准任何目标时不显示任何内容。"
L["Nothing is drawn while you are aiming at a unit or object."] =
  "瞄准单位或物体时不显示任何内容。"
L["Nothing is drawn while you are mounted."] = "骑乘时不显示任何内容。"
L["Nothing is drawn while Target Lock holds the reticle."] =
  "目标锁定持有准星期间不显示任何内容。"
L["Not aiming at anything"] = "未瞄准任何目标"
L["Aiming at a unit or object"] = "正在瞄准单位或物体"
L["While you are mounted"] = "骑乘时"
L["While Target Lock holds"] = "目标锁定期间"
L["SUPPORT"] = "辅助"
L["Use a Support Mode crosshair"] = "使用辅助模式准星"
L["Use the normal crosshair in Support Mode"] = "在辅助模式中使用普通准星"
L["Support Mode keeps your Inactive and Active textures."] =
  "辅助模式沿用你的未激活和已激活纹理。"
L["While Support Mode is on, in place of Inactive and Active"] =
  "辅助模式开启时，取代未激活和已激活"
L["Brings back the texture you had before hiding it."] = "恢复隐藏之前使用的纹理。"
L["Crosshair Appearance"] = "准星外观"
L["Reaction Colors"] = "反应颜色"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "选择一个状态，然后在下方选择纹理，或应用预设以获得精心搭配的外观。"
L["INACTIVE"] = "未激活"
L["ACTIVE"] = "激活"
L["MOUNTED"] = "骑乘中"
L["DISABLED"] = "已禁用"
L["PRESETS"] = "预设"
L["ALL TEXTURES"] = "所有纹理"
L["Action Combat Mode (Reticle CVar Editor)"] = "Action Combat Mode（准星 CVar 编辑器）"
L["External change (CVAR_UPDATE)"] = "外部更改（CVAR_UPDATE）"
L["Description"] = "描述"
L["Value"] = "数值"
L["Default Value:"] = "默认值："
L["Last Modified By:"] = "最后修改者："
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "双击某一行进行编辑。覆盖设置对整个账号生效，并会替换 CombatMode 的默认值。"

-- Radial Menu: actions and preset wheels
L["Character Info"] = "角色信息"
L["Spellbook"] = "法术书"
L["Legacy"] = "传承"
L["Talents & Spellbook"] = "天赋和法术书"
L["Talents"] = "天赋"
L["World Map"] = "世界地图"
L["All Bags"] = "所有背包"
L["Professions"] = "专业技能"
L["Achievements"] = "成就"
L["Quest Log"] = "任务日志"
L["Guild & Communities"] = "公会与社区"
L["Group Finder"] = "队伍查找器"
L["Collections"] = "藏品"
L["Housing Dashboard"] = "住宅面板"
L["Adventure Guide"] = "冒险指南"
L["Calendar"] = "日历"
L["Friends & Social"] = "好友与社交"
L["ACM Options"] = "ACM 选项"
L["Wave"] = "挥手"
L["Dance"] = "跳舞"
L["Cheer"] = "欢呼"
L["Bow"] = "鞠躬"
L["Salute"] = "敬礼"
L["Laugh"] = "大笑"
L["Flex"] = "炫耀肌肉"
L["Roar"] = "咆哮"
L["Thank"] = "感谢"
L["Clap"] = "鼓掌"
L["Point"] = "指向"
L["Cry"] = "哭泣"
L["Sit"] = "坐下"
L["Kneel"] = "跪下"
L["Reputation"] = "声望"
L["Currency"] = "货币"
L["Mount Journal"] = "坐骑日志"
L["Pet Journal"] = "宠物日志"
L["Toy Box"] = "玩具箱"
L["Macros"] = "宏"
L["Hello"] = "你好"
L["Bye"] = "再见"
L["Applaud"] = "喝彩"
L["Shrug"] = "耸肩"
L["Yes"] = "是"
L["No"] = "否"
L["Kiss"] = "飞吻"
L["Flirt"] = "调情"
L["Rude"] = "无礼"
L["Ready"] = "准备好"
L["Victory"] = "胜利"
L["Ready Check"] = "就位确认"
L["Roll (1-100)"] = "掷骰子（1-100）"
L["Reload UI"] = "重新加载界面"
L["Leave Party"] = "离开队伍"
L["Reset Instances"] = "重置副本"
L["Pull Countdown (10s)"] = "开怪倒计时（10 秒）"
L["Role Check"] = "职责确认"
L["Convert to Raid"] = "转换为团队"
L["Summon Random Mount"] = "召唤随机坐骑"
L["Take Screenshot"] = "截图"
L["Sheathe / Unsheathe Weapons"] = "收起/拔出武器"
L["Loot Spec: Current Spec"] = "拾取专精：当前专精"
L["Invite Target"] = "邀请目标"
L["Focus Target"] = "设置焦点"
L["Cancel Form"] = "取消形态"
L["Follow Target"] = "跟随目标"
L["Duel Target"] = "决斗目标"
L["Inspect Target"] = "观察目标"
L["Toggle AFK"] = "切换离开状态"
L["Toggle Do Not Disturb"] = "切换勿扰状态"
L["Camp (Log Out)"] = "露营（登出）"
L["Dismount"] = "下坐骑"
L["Leave Vehicle"] = "离开载具"
L["Mark Target: %s"] = "标记目标：%s"
L["Clear Target Mark"] = "清除目标标记"
L["World Marker: %s"] = "世界标记：%s"
L["Clear World Markers"] = "清除世界标记"
L["Interface"] = "界面"
L["Misc"] = "杂项"
L["Wheel %d"] = "轮盘 %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "你的角色宏列表已满。"
L["Your general macro list is full."] = "你的通用宏列表已满。"
L["Cannot delete a macro while in combat."] = "战斗中无法删除宏。"
L["Cannot save a macro while in combat."] = "战斗中无法保存宏。"
L["Enter a macro name."] = "请输入宏名称。"
L["Macro names are limited to %d characters."] = "宏名称最多 %d 个字符。"
L["Enter the macro text to run after the targeting preline."] =
  "请输入在瞄准前置行之后执行的宏内容。"
L["Macro is %d characters over the %d limit."] =
  "宏超出长度上限 %d 个字符（上限 %d）。"
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "宏“%s”与当前前置行合并后已超出长度限制；请在准星瞄准宏中编辑。"
L["Click to print URL to chat"] = "点击将 URL 输出到聊天"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "播放音效"
L["Yourself"] = "自己"
L["Other Players' Pets"] = "其他玩家的宠物"
L["Cycle Through"] = "循环范围"
L["UI panels open"] = "界面窗口打开时"
L["Ping key held"] = "按住信号键时"
L["Typing in chat"] = "在聊天中输入时"
L["Unlock When"] = "解锁时机"
L["Interaction Prompts"] = "交互提示"
L["Always shown"] = "始终显示"
L["Hidden, hold %s to show"] = "隐藏，按住%s显示"
L["Close windows when toggled on"] = "开启时关闭窗口"
L["Sheath weapons"] = "收起武器"
L["Pulse cursor when toggled off"] = "关闭时闪动光标"
L["When Mouse Look Toggles"] = "切换鼠标视角时"
L["Tooltips In Mouse Look"] = "鼠标视角中的提示"
L["Tooltip visibility while in Mouse Look."] = "鼠标视角下鼠标提示的显示方式。"
L["Enemies"] = "敌人"
L["Enemies + allies (Support Mode)"] = "敌人 + 友方（辅助模式）"
L["Nearest players"] = "最近的玩家"
L["Nearest, including NPCs and pets"] = "最近的，包括NPC和宠物"
L["Group order"] = "队伍顺序"
L["Group order, including pets"] = "队伍顺序，包括宠物"
L["Cycle Lock Order"] = "循环锁定顺序"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "它仅在鼠标视角开启时显示，颜色会随瞄准的对象变化。{施法反馈}会让它在你施法时作出反应。\n\n{启用准星}旁的齿轮可更改纹理和{反应颜色}。\n\n目标锁定期间它会变成固定的圆点，辅助模式则使用专属纹理。"
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "瞄准玩家一秒后，{交互提示}会显示该玩家；按住交互键可打开其菜单。\n\n当此处的{NPC}和{物体}都勾选时，暴雪自带的互动图标会隐藏，避免重复显示。"
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "循环会跳过离线成员和位于其他区域的成员。\n• {循环范围}会把你自己和宠物加入循环\n• {攻击后保留友方}会在你施放有害法术后保留友方\n• {友方 HUD}还会显示生命值和职责\n\n在辅助模式下，除非开启{优先准星目标}，否则你选择的友方优先于准星下的目标。"

-- Distance sliders.
L["Distance"] = "距离"
L["Distance between the HUD and the crosshair."] = "HUD与准星之间的距离。"
L["Distance between the Ally HUD and the crosshair."] = "友方 HUD 与准星之间的距离。"

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "选择哪些功能会播放提示音。"
L["Turning Mouse Look on and off."] = "开启和关闭鼠标视角。"
L["Setting, clearing and cycling a Target Lock."] = "设置、清除和切换目标锁定。"
L["Aiming and picking on Radial Menu wheels."] = "在轮盘菜单的轮盘上瞄准和选择。"
L["Ally Cycle moving to another ally."] = "友方循环切换到另一名友方。"
L["Who else Ally Cycle can stop on besides your group."] =
  "除了你的队伍，友方循环还可以停在谁身上。"
L["Includes you in the cycle."] = "将你自己加入循环。"
L["Includes your own pet, after the group."] =
  "将你自己的宠物加入循环，排在队伍之后。"
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "将队伍或团队中其他所有人的宠物加入循环，排在队伍之后。"
L["Shows a unit frame for the selected group member."] = "显示所选队友的单位框体。"
L["Where the Ally HUD sits relative to the crosshair."] = "友方 HUD 相对于准星的位置。"
L["Shows a prompt when you aim at something interactable."] =
  "瞄准可互动目标时显示提示。"
L["NPCs"] = "NPC"
L["Objects"] = "物体"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "对商人、任务给予者、尸体和其他生物显示提示。"
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "对草药、矿石、宝箱、邮箱和其他物体显示提示。"
L["Release the cursor automatically in these situations."] =
  "在这些情况下自动释放光标。"
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "游戏窗口打开期间释放光标，窗口关闭后恢复鼠标视角。"
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "按住信号键时释放光标，让你可以自由瞄准信号。"
L["Releases the cursor while you type in chat."] = "在聊天中输入时释放光标。"
L["How much the camera tilts. 0 keeps it level."] =
  "镜头倾斜的幅度。0 表示保持水平。"
L["Extra actions when Mouse Look turns on or off."] =
  "鼠标视角开启或关闭时的额外操作。"
L["Closes every open window when Mouse Look turns on."] =
  "鼠标视角开启时关闭所有已打开的窗口。"
L["Sheaths your weapons together with Mouse Look."] = "随鼠标视角一起收起武器。"
L["Flashes the cursor when Mouse Look turns off."] = "鼠标视角关闭时闪动光标。"
L["Locks targets you attack or heal."] = "自动锁定你攻击或治疗的目标。"
L["Target Lock only engages when you press its key."] =
  "目标锁定仅在你按下其按键时启用。"
L["Switching between Off and the other options reloads the UI."] =
  "在“关闭”和其他选项之间切换会重载界面。"
L["Locks the enemy you attack."] = "锁定你攻击的敌人。"
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "还会锁定你在辅助模式下治疗的友方。有害法术在此模式下不会自动锁定。"
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "辅助模式下锁定切换键如何选择下一个友方。"
L["The closest players."] = "最近的玩家。"
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "排除NPC和宠物时，友方宠物的姓名板会被隐藏。"
L["The closest friendly units, including NPCs and pets."] =
  "最近的友方单位，包括NPC和宠物。"
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "按队伍或团队顺序。第一次按键会锁定第一名成员（下一个）或最后一名成员（上一个）。"
L["Group order, with pets after the group."] = "按队伍顺序，宠物排在队伍之后。"

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "按住打开玩家菜单"
L["Hold the Interact Key on a player for their menu."] =
  "对玩家按住互动键打开其菜单。"
L["Shows the prompt after aiming at a player for one second."] =
  "瞄准玩家一秒后显示提示。"
L["Apply Shoulder Offset"] = "应用越肩偏移"
L["Whether the offset stays on when Mouse Look is off."] =
  "鼠标视角关闭时偏移是否保持。"
L["Shoulder Offset stays constant at all times."] = "越肩偏移始终保持不变。"
L["Only In Mouse Look"] = "仅在鼠标视角中"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "鼠标视角关闭时，越肩偏移会平滑回到0。"
L["Pull camera to target"] = "镜头拉向目标"
L["Hide Blizzard focus frame"] = "隐藏暴雪焦点框体"
L["While Locked"] = "锁定目标时"
L["Optional extras that go with Target Lock."] = "与目标锁定配合的可选附加功能。"
L["Marks the locked target's nameplate."] = "在锁定目标的姓名板上显示标记。"
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "需要准星瞄准。 动态眩晕保护开启时不可用"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "隐藏暴雪的焦点框体。焦点和目标锁定会保留。"

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "目标锁定标记"
L["Marker Position"] = "标记位置"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "将标记拖到你希望它在锁定目标姓名板上显示的位置。"
L["Locked Target"] = "锁定的目标"
L["X: %d   Y: %d"] = "X: %d   Y: %d"

-- TabTargetLock.lua: Target Lock Behavior, Toggle (Crosshair Only)
L["Toggle (Crosshair Only)"] = "切换（仅准星）"
L["Locks only the unit under the crosshair. Tap again to unlock. With no lock and nothing under the crosshair, it clears your target."] =
  "只锁定准星下的单位。再次点按可解除锁定。没有锁定且准星下没有单位时，会清除你的目标。"
