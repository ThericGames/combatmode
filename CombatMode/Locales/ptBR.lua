---------------------------------------------------------------------------------------
--  Locales/ptBR.lua — LOCALES — Portuguese (Brazil) strings
---------------------------------------------------------------------------------------
--  What it does: Translations for the ptBR client. Keys are the English text from
--  Locales/enUS.lua; a missing key falls back to English in game.
--  Architecture / how it works:
--    • Returns early unless GetLocale() == "ptBR", so only the active table runs.
--    • Machine-drafted; needs native review. Keep placeholders (%s, %d), colour codes
--      (|cffxxxxxx...|r) and the name "Action Combat Mode" exactly as in the key.
--  Does not: Add keys that are not in enUS.lua (scripts/check-repo.ps1 fails on those).
--  Related: Locales/enUS.lua, Locales/Locale.lua, .claude/rules/localization.md
---------------------------------------------------------------------------------------
local _, CM = ...

if _G.GetLocale() ~= "ptBR" then
  return
end

-- selene: allow(unused_variable)
local L = CM.L

-- Constants/Assets.lua: welcome popup and Key Bindings labels
L["Welcome to Action Combat Mode!"] = "Bem-vindo ao Action Combat Mode!"
L["The configuration panel will open after you close this message."] =
  "O painel de configuração será aberto depois que você fechar esta mensagem."
L["You can reopen it anytime with |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r."] =
  "Você pode reabri-lo a qualquer momento com |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r."
L["|cff909090To restore your previous settings, use the |cffff5555Uninstall|r button in the options panel.|r"] =
  "|cff909090Para restaurar suas configurações anteriores, use o botão |cffff5555Desinstalar|r no painel de opções.|r"
L["Mouse Look"] = "Visão pelo mouse"
L["Flip Camera"] = "Inverter câmera"
L["Swap Shoulder"] = "Trocar ombro"
L["Reset Mouse Look"] = "Redefinir visão pelo mouse"
L["Ally Cycle Next"] = "Alternar aliado: próximo"
L["Ally Cycle Previous"] = "Alternar aliado: anterior"
L["Toggle Focus Target"] = "Alternar alvo de foco"
L["Cycle Focus Next"] = "Alternar foco: próximo"
L["Cycle Focus Previous"] = "Alternar foco: anterior"
L["Radial Menu"] = "Menu radial"

-- Core messages: chat output, binding queue contexts, combat-lockdown notices
L["binding change"] = "alteração de atalho"
L["deferred %s until combat ends."] = "%s adiado até o fim do combate."
L["failed to apply %s: %s"] = "falha ao aplicar %s: %s"
L["applied deferred binding updates."] = "atualizações de atalhos adiadas aplicadas."
L["|cffE52B50%s detected!|r Handing over turn speed, shoulder, and dynamic pitch."] =
  "|cffE52B50%s detectado!|r Repassando velocidade de giro, ombro e inclinação dinâmica."
L["Cannot uninstall while in combat."] = "Não é possível desinstalar em combate."
L["restored your previous camera/targeting settings and default mouse camera binds, then disabled the addon."] =
  "suas configurações anteriores de câmera/mira e os atalhos padrão da câmera pelo mouse foram restaurados, e o addon foi desativado."
L["Type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r for settings."] =
  "Digite |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r para abrir as configurações."
L["camera and targeting CVars restored."] = "CVars de câmera e mira restauradas."
L["Cannot open settings while in combat."] =
  "Não é possível abrir as configurações em combate."
L["Cannot open this editor while in combat."] = "Não é possível abrir este editor em combate."
L["Cannot open editor while in combat."] = "Não é possível abrir o editor em combate."
L["cannot edit Reticle Targeting CVars while in combat."] =
  "não é possível editar as CVars da mira por retículo em combate."
L["cannot reset Reticle Targeting CVars while in combat."] =
  "não é possível redefinir as CVars da mira por retículo em combate."
L["MOVEANDSTEER unbind"] = "remoção do atalho MOVEANDSTEER"
L["restore default mouse camera bindings"] =
  "restauração dos atalhos padrão da câmera pelo mouse"
L["Minimum Zoom"] = "Zoom mínimo"
L["ally cycle bindings"] = "atalhos de alternar aliado"
L["radial menu"] = "menu radial"
L["target lock keybinding"] = "atalho de travar alvo"
L["cycle focus next keybinding"] = "atalho de alternar foco: próximo"
L["cycle focus previous keybinding"] = "atalho de alternar foco: anterior"
L["ally cycle next keybinding"] = "atalho de alternar aliado: próximo"
L["ally cycle previous keybinding"] = "atalho de alternar aliado: anterior"
L["radial menu keybinding"] = "atalho do menu radial"
L["reticle interact keybinding"] = "atalho de interação com o retículo"
L["mouse look keybinding"] = "atalho de visão pelo mouse"
L["flip camera keybinding"] = "atalho de inverter câmera"
L["reset mouse look keybinding"] = "atalho de redefinir visão pelo mouse"
L["swap shoulder keybinding"] = "atalho de trocar ombro"

-- TabGeneral.lua: Mouse Look tab
L["MOUSE LOOK"] = "VISÃO PELO MOUSE"
L["CONTROLS"] = "CONTROLES"
L["ACTION CAMERA"] = "CÂMERA DE AÇÃO"
L["VIGNETTE"] = "VINHETA"
L["MOUSE LOOK CONDITIONS"] = "CONDIÇÕES: VISÃO PELO MOUSE"
L["Keep Mouse Look on or off for as long as a custom Lua condition is true."] =
  "Mantém Visão pelo mouse ligado ou desligado enquanto uma condição Lua personalizada for verdadeira."
L["Force Lock Condition"] = "Condição de travamento forçado"
L["Force Unlock Condition"] = "Condição de destravamento forçado"
L["SPELL RULES"] = "REGRAS DE FEITIÇOS"
L["MACRO COMPOSER"] = "COMPOSITOR DE MACROS"
L["Choose spells to leave out of Reticle Targeting, cast at the crosshair, or aim with the Party Wheel."] =
  "Escolha feitiços para deixar fora da Mira de Alvo, lançar na mira ou apontar com a roda do grupo."
L["Camera Features"] = "Recursos da câmera"
L["Crosshair Target"] = "Alvo da mira"
L["Soft Target"] = "Alvo flexível"
L["Mouse Look is on"] = "A visão pelo mouse está ativa"
L["In combat"] = "Em combate"
L["Talking to an NPC"] = "Falando com um NPC"
L["Any checked"] = "Qualquer marcada"
L["All checked"] = "Todas as marcadas"
L["Off"] = "Desativado"
L["Control relinquished to %s"] = "Controle cedido a %s"
L["Disabled while Motion Sickness Protection is on"] =
  "Desativado enquanto a Proteção contra Enjoo de Movimento estiver ativa"
L["Lock the cursor to the position of the Crosshair and steer by moving the mouse without holding right-click."] =
  "Trava o cursor na posição da mira e permite direcionar movendo o mouse sem segurar o botão direito."
L["Mouse Look Keybind"] = "Tecla de visão pelo mouse"
L["Tap to toggle Mouse Look, hold to free the cursor."] =
  "Toque para alternar, segure para o cursor."
L["Interact Keybind"] = "Tecla de interação"
L["Tap to interact."] = "Toque para interagir."
L["Players"] = "Jogadores"
L["Aim at a player for a second and the Assist HUD shows a prompt. Hold the key then to open their context menu."] =
  "Mire em um jogador por um segundo e o HUD de assistência mostra um aviso. Segure a tecla para abrir o menu de contexto dele."
L["NPCs and objects"] = "NPCs e objetos"
L["Interacts as normal with what you chose in Interact With."] =
  "Interage normalmente com o que você escolheu em Interagir com."
L["Interact With"] = "Interagir com"
L["What the Interact Key acts on."] = "Em que a tecla de interação atua."
L["Only what is right under your crosshair. More accurate, but you have to aim at it."] =
  "Somente o que está sob a sua mira. Mais preciso, mas você precisa mirar."
L["Your target, or what the game picks in front of you if you have none. More forgiving, no precise aim needed."] =
  "Seu alvo ou, se não tiver um, o que o jogo escolher à sua frente. Mais tolerante, sem precisar de mira precisa."
L["Flip Camera Keybind"] = "Tecla de girar câmera"
L["Tap to flip the camera, or hold to peek behind you."] =
  "Toque para virar a câmera ou segure para espiar atrás."
L["Fixes a stuck cursor on macOS."] = "Corrige o cursor travado no macOS."
L["Motion Sickness Protection"] = "Proteção contra Enjoo de Movimento"
L["Leaves Blizzard's Motion Sickness settings untouched."] =
  "Não altera as opções de enjoo de movimento da Blizzard."
L["Turn Speed"] = "Velocidade de giro"
L["How fast the camera turns in Mouse Look."] = "Velocidade de giro na visão pelo mouse."
L["Closest the camera can zoom in. 0 turns it off."] = "Zoom mais próximo permitido. 0 desativa."
L["Pitch Strength"] = "Intensidade da inclinação"
L["Shoulder Offset"] = "Deslocamento de ombro"
L["Moves the camera left or right of your character."] =
  "Move a câmera para um lado do personagem."
L["Swap Shoulder Keybind"] = "Tecla de trocar ombro"
L["Mirrors Shoulder Offset to the other side."] = "Passa o deslocamento para o outro lado."
L["Remember Last State"] = "Lembrar último estado"
L["On"] = "Ligado"
L["Initial Mouse Look State"] = "Estado inicial do Mouse Look"
L["Mouse Look's state after a loading screen."] = "Estado do Mouse Look após o carregamento."
L["Vignette Shows When"] = "A vinheta aparece quando"
L["Darkens the screen edges in these situations."] =
  "Escurece as bordas da tela nestas situações."
L["Vignette Match"] = "Correspondência da vinheta"
L["One situation is enough."] = "Uma situação basta."
L["Every checked situation at once."] = "Todas as situações marcadas ao mesmo tempo."
L["How the checked situations combine."] = "Como as situações marcadas se combinam."

-- TabReticleTargeting.lua: Reticle Targeting tab
L["Any Hard Target"] = "Qualquer alvo fixo"
L["Locked Target Only"] = "Apenas alvo travado"
L["Soft Target (Blizzard)"] = "Alvo suave (Blizzard)"
L["Hidden"] = "Oculto"
L["Toggle"] = "Alternar"
L["Switch Target"] = "Trocar alvo"
L["A UI Reload is required when making this change. Proceed?"] =
  "Esta alteração exige recarregar a interface. Continuar?"
L["Create New Macro"] = "Criar novo macro"
L["Write a macro that starts with your Reticle Targeting preline."] =
  "Escreva um macro que comece com a pré-linha de Mira de Alvo."
L["Unavailable in combat."] = "Indisponível em combate."
L["Drag to a button on your action bars to use."] =
  "Arraste para um botão das suas barras de ação para usar."
L["Right-click to edit"] = "Clique direito para editar"
L["+%d more in /macro"] = "+%d mais em /macro"
L["Reticle Targeting Macros"] = "Macros de mira de alvo"
L["Your own macros don't get Reticle Targeting. Create them here, then drag them to your bars."] =
  "Suas próprias macros não recebem a Mira de Alvo. Crie-as aqui e depois arraste-as para suas barras."
L["Reticle Targeting"] = "Mira de Alvo"
L["Reticle Targeting Behavior"] = "Comportamento da Mira de Alvo"
L["RETICLE TARGETING"] = "MIRA DE ALVO"
L["TARGETING EDITORS"] = "EDITORES DE ALVO"
L["Enables aim-based unit targeting and precise placement of ground-targeted spells and AoE abilities."] =
  "Permite selecionar unidades mirando e posicionar com precisão feitiços de solo e habilidades em área."
L["Aim at units to target them, instead of Tab."] = "Mire para escolher alvos, sem usar o Tab."
L["Standard"] = "Padrão"
L["Strict Crosshair"] = "Mira estrita"
L["Tab-targeting as the game normally does it."] = "Seleção com a tecla Tab, como no jogo."
L["Switching to or from Off reloads the UI."] =
  "Mudar para Desativado, ou sair dele, recarrega a interface."
L["Click Casting Only"] = "Apenas lançamento por clique"
L["Apply reticle targeting logic only to Click Casting binds."] =
  "Usa a Mira de Alvo só nos cliques de lançamento."
L["Turn this on if another addon manages your action bars, or if Reticle Targeting causes compatibility issues: your keybinds are then left alone. With Bartender4, Dominos or ElvUI it turns on by itself."] =
  "Ative se outro addon gerencia suas barras de ação ou se a Mira de Alvo causar problemas de compatibilidade: assim seus atalhos não são alterados. Com Bartender4, Dominos ou ElvUI, ela é ativada sozinha."
L["Start Auto Attack With Abilities"] = "Autoataque com habilidades"
L["Harmful abilities also start auto attack."] = "Habilidades ofensivas iniciam o autoataque."
L["Using a harmful ability from a Reticle Targeting key also starts auto attack, even if the ability itself can't be used yet."] =
  "Usar uma habilidade ofensiva por uma tecla de seleção por mira também inicia o ataque automático, mesmo que a habilidade ainda não possa ser usada."
L["Auto attacks can break crowd control such as Sap or Polymorph, and can break stealth."] =
  "Ataques automáticos podem quebrar controles como Aturdir ou Polimorfia, e podem quebrar a furtividade."
L["Aim the crosshair at units to target them, with some leeway: with nothing under it, the game can pick an enemy in front of you (soft targeting)."] =
  "Aponte a mira para as unidades para selecioná-las, com certa folga: sem nada sob ela, o jogo pode escolher um inimigo à sua frente (seleção suave)."
L["You have to aim precisely at hostiles: there's no fallback, and your attacks do nothing without a hostile target."] =
  "Você precisa mirar com precisão nos inimigos: não há alternativa, e seus ataques não fazem nada sem um alvo hostil."
L["Macros you write yourself don't get this targeting. Create them with the Macro Composer, which adds it for you."] =
  "As macros que você mesmo escreve não recebem esta seleção de alvos. Crie-as com o Compositor de macros, que a adiciona para você."
L["Your custom targeting preline is in use"] =
  "Sua pré-linha de seleção de alvo personalizada está em uso"
L["Excluded Spells"] = "Feitiços excluídos"
L["Spells that ignore Reticle Targeting."] = "Feitiços que ignoram a Mira de Alvo."
L["Cast At Crosshair"] = "Lançar na mira"
L["Ground spells to cast at the crosshair location."] =
  "Feitiços de solo para lançar na posição da mira."
L["TARGET LOCK"] = "TRAVAR ALVO"
L["Lock onto a target to prevent accidental switching, and cycle between units to prioritize specific ones."] =
  "Trave um alvo para evitar trocas acidentais e alterne entre unidades para priorizar unidades específicas."
L["Warning: Target Lock uses your Focus Target. Anything else that sets your focus will interfere with it."] =
  "Aviso: Travar alvo usa o seu alvo de foco. Qualquer outra coisa que defina o foco interferirá."
L["Target Lock Keybind"] = "Tecla de travar alvo"
L["Lock the reticle to a target, preventing it from swapping."] =
  "Trava a mira em um alvo, impedindo que ele troque."
L["Cycle Lock - Next"] = "Alternar trava – Próximo"
L["Moves Target Lock to the next nearby target."] = "Trava o próximo alvo próximo."
L["Cycle Lock - Previous"] = "Alternar trava – Anterior"
L["Moves Target Lock to the previous nearby target."] = "Trava o alvo próximo anterior."
L["Target Lock Behavior"] = "Comportamento de travar alvo"
L["What the Target Lock key does when you press it."] =
  "O que a tecla de travar alvo faz quando pressionada."
L["Locks your target, or the unit under the crosshair. Tap again to unlock."] =
  "Trava o seu alvo ou a unidade sob a mira. Toque novamente para destravar."
L["Locks the unit under the crosshair, replacing any current lock. Tap with nothing under the crosshair to unlock. Aiming at the unit you already locked keeps the lock."] =
  "Trava a unidade sob a mira, substituindo qualquer trava atual. Toque sem nada sob a mira para destravar. Mirar na unidade já travada mantém a trava."
L["Auto Target Lock"] = "Travar alvo automaticamente"
L["Pulls the camera toward your locked target, keeping it in focus. Works on hostile targets only."] =
  "Puxa a câmera em direção ao alvo travado, mantendo-o em foco. Funciona apenas com alvos hostis."
L["TARGETING INDICATORS"] = "INDICADORES DE ALVO"
L["Visual indicators that highlight targets in the world for easier identification."] =
  "Indicadores visuais que destacam alvos no mundo para facilitar a identificação."
L["Target Outline"] = "Contorno do alvo"
L["Show an outline effect on your target."] = "Mostra um efeito de contorno no seu alvo."
L["Only available on Retail"] = "Disponível apenas no Retail"
L["Selection Circle"] = "Círculo de seleção"
L["Which target gets Blizzard's selection circle."] = "Qual alvo recebe o círculo da Blizzard."
L["The circle under whatever you have targeted, enemy or friendly."] =
  "O círculo sob qualquer alvo selecionado, inimigo ou aliado."
L["The circle only under your Target Lock."] = "O círculo apenas sob o seu alvo travado."
L["Leaves it to the game."] = "Deixa por conta do jogo."
L["Blizzard picks the soft target from an arc in front of your character model. It does not take the crosshair position or the Shoulder Offset into account."] =
  "A Blizzard escolhe o alvo suave em um arco à frente do modelo do personagem. Não leva em conta a posição da mira nem o deslocamento de ombro."
L["No selection circle."] = "Sem círculo de seleção."

-- TabCrosshair.lua: Crosshair tab
L["Crosshair"] = "Mira"
L["CROSSHAIR"] = "MIRA"
L["SITUATIONAL CROSSHAIR"] = "MIRA SITUACIONAL"
L["A dynamic crosshair that reacts to targets and combat states, enhancing precision and guiding Reticle Targeting."] =
  "Uma mira dinâmica que reage a alvos e estados de combate, aumenta a precisão e orienta a Mira de Alvo."
L["Enable Crosshair"] = "Ativar mira"
L["Shows a reactive crosshair while in Mouse Look."] =
  "Mostra uma mira reativa na visão pelo mouse."
L["Cast Feedback"] = "Feedback de lançamento"
L["Crosshair provides visual feedback while casting."] =
  "A mira fornece feedback visual durante o lançamento."
L["Inactive"] = "Inativa"
L["Scale"] = "Escala"
L["Scales the size of the crosshair."] = "Ajusta o tamanho da mira."
L["Vertical Position"] = "Posição vertical"
L["Move the crosshair up or down from screen center."] = "Sobe ou desce a mira a partir do centro."
L["ASSIST HUD"] = "HUD DE ASSISTÊNCIA"
L["A HUD that guides spell rotation when targeting enemies and displays interaction prompts."] =
  "Um HUD que orienta a rotação de feitiços ao mirar em inimigos e exibe avisos de interação."
L["Next-cast Suggestion"] = "Sugestão do próximo feitiço"
L["Shows the Assisted Highlight's next spell on your target."] =
  "Mostra o próximo feitiço do Destaque Assistido."
L["Always"] = "Sempre"
L["Only In Combat"] = "Apenas em combate"
L["Hold"] = "Segure"
L["Interactable Name"] = "Nome do alvo"
L["Position"] = "Posição"
L["Which side of the crosshair the HUD appears on."] = "Em qual lado da mira o HUD aparece."
L["Left"] = "Esquerda"
L["Right"] = "Direita"
L["Scales the size of the HUD."] = "Ajusta o tamanho do HUD."

-- TabClickCasting.lua: Click Casting tab
L["Action Combat Mode"] = "Action Combat Mode"
L["Modified Blizzard Actions"] = "Ações da Blizzard modificadas"
L["Blizzard Actions"] = "Ações da Blizzard"
L["Base"] = "Base"
L["Shift"] = "Shift"
L["Ctrl"] = "Ctrl"
L["Alt"] = "Alt"
L["Clear Target"] = "Limpar alvo"
L["Target Crosshair"] = "Mirar no retículo"
L["Clear Focus"] = "Limpar foco"
L["Start Attack"] = "Iniciar ataque"
L["Lock and Attack"] = "Fixar alvo e atacar"
L["Pet Attack"] = "Ataque do ajudante"
L["Toggle Focus Enemy"] = "Alternar foco (inimigo)"
L["Run MACRO"] = "Executar MACRO"
L["— none —"] = "— nenhuma —"
L["Override this click during Mouse Look."] = "Substitui este clique durante a visão pelo mouse."
L["Action"] = "Ação"
L["Macro"] = "Macro"
L["Select a macro"] = "Selecione uma macro"
L["No targeting"] = "Sem mira"
L["Left Click"] = "Clique esquerdo"
L["Right Click"] = "Clique direito"
L["Shift + Left Click"] = "Shift + Clique esquerdo"
L["Shift + Right Click"] = "Shift + Clique direito"
L["Ctrl + Left Click"] = "Ctrl + Clique esquerdo"
L["Ctrl + Right Click"] = "Ctrl + Clique direito"
L["Alt + Left Click"] = "Alt + Clique esquerdo"
L["Alt + Right Click"] = "Alt + Clique direito"
L["Click Casting"] = "Lançamento por clique"
L["CLICK CASTING"] = "LANÇAMENTO POR CLIQUE"
L["Assign override actions to left and right clicks that are active during Mouse Look."] =
  "Atribui ações substitutas aos cliques esquerdo e direito, ativas durante a visão pelo mouse."
L["Account-Wide Binds"] = "Atalhos para toda a conta"
L["Share Click Casting binds across all characters."] =
  "Compartilha o lançamento por clique entre personagens."
L["Click Binds"] = "Atalhos de clique"
L["Base, Shift, Ctrl and Alt each have their own Left and Right Click actions."] =
  "Base, Shift, Ctrl e Alt têm, cada um, as próprias ações de clique esquerdo e direito."

-- TabRadialMenu.lua: Radial Menu tab
L["Radial Menu Wheels"] = "Rodas do menu radial"
L["Forever"] = "Forever"
L["Minimal"] = "Minimalista"
L["Clear Slice"] = "Limpar fatia"
L["Add Action"] = "Adicionar ação"
L["Make First"] = "Colocar em primeiro"
L["Remove Action"] = "Remover ação"
L["A slice holds up to %d actions."] = "Uma fatia comporta até %d ações."
L["Right-click to remove this slice."] = "Clique com o botão direito para remover esta fatia."
L["Right-click to remove this action."] = "Clique com o botão direito para remover esta ação."
L["Action %d of %d. Scroll to see the others."] =
  "Ação %d de %d. Role o mouse para ver as outras."
L["UI Actions"] = "Ações da interface"
L["Emotes"] = "Emotes"
L["Commands"] = "Comandos"
L["Markers"] = "Marcadores"
L["Slice"] = "Fatia"
L["Choose an action"] = "Escolha uma ação"
L["Presets"] = "Predefinições"
L["New Wheel"] = "Nova roda"
L["Wheel"] = "Roda"
L["You can have up to %d wheels."] = "Você pode ter até %d rodas."
L["That can't go on a wheel. Use a spell, item, toy, mount or macro."] =
  "Isso não pode ir em uma roda. Use uma magia, item, brinquedo, montaria ou macro."
L["Replace %s"] = "Substituir %s"
L["Click to replace the shown action or manage the slice."] =
  "Clique para substituir a ação exibida ou gerenciar a fatia."
L["Click the + to add another action, or drag a spell, item, toy, mount or macro here."] =
  "Clique no + para adicionar outra ação, ou arraste para cá um feitiço, item, brinquedo, montaria ou macro."
L["Adds another action to this slice (%d of %d used). With the wheel open, aim at the slice and scroll to switch between them."] =
  "Adiciona outra ação a esta fatia (%d de %d usadas). Com a roda aberta, mire na fatia e use a roda do mouse para alternar entre elas."
L["Empty Slice"] = "Fatia vazia"
L["Drag a spell, item, toy, mount or macro here, or click to set an action. Empty slices are left out of the wheel."] =
  "Arraste uma magia, item, brinquedo, montaria ou macro para cá, ou clique para definir uma ação. Fatias vazias ficam fora da roda."
L["A wheel needs at least one slice."] = "Uma roda precisa de pelo menos uma fatia."
L["Click to rename this wheel"] = "Clique para renomear esta roda"
L["Previous wheel"] = "Roda anterior"
L["Next wheel"] = "Próxima roda"
L["Click to select this wheel, drag to reorder"] =
  "Clique para selecionar esta roda, arraste para reordenar"
L["Add Slice"] = "Adicionar fatia"
L["A wheel holds up to %d slices."] = "Uma roda comporta até %d fatias."
L["Remove Wheel"] = "Remover roda"
L["Deletes this wheel and all of its slices."] = "Exclui esta roda e todas as suas fatias."
L["You need at least one wheel."] = "Você precisa de pelo menos uma roda."
L["Remove this wheel and all of its slices?"] = "Remover esta roda e todas as suas fatias?"
L["Add Wheel"] = "Adicionar roda"
L["Pick a preset wheel or a blank one."] = "Escolha uma roda predefinida ou uma em branco."
L["Add an action"] = "Adicionar uma ação"
L["Click a slice's + (up to %d per slice)."] = "Clique no + de uma fatia (até %d por fatia)."
L["See actions"] = "Ver as ações"
L["Scroll over the slice."] = "Use a roda do mouse sobre a fatia."
L["Replace"] = "Substituir"
L["Click the slice, or drop a spell, item, toy, mount or macro on it."] =
  "Clique na fatia, ou solte nela um feitiço, item, brinquedo, montaria ou macro."
L["Reorder"] = "Reordenar"
L["Drag a slice around the wheel."] = "Arraste uma fatia ao redor da roda."
L["Remove"] = "Remover"
L["Right-click."] = "Clique direito."
L["RADIAL MENU"] = "MENU RADIAL"
L["Create quick access wheels for spells, items, macros, emotes, and interface shortcuts."] =
  "Crie rodas de acesso rápido para magias, itens, macros, emotes e atalhos da interface."
L["Radial Menu Keybind"] = "Atalho do menu radial"
L["Hold to open, aim, then release."] = "Segure para abrir, mire e solte."
L["Radial Menu Style"] = "Estilo do menu radial"
L["Choose the appearance of the Radial Menu wheels."] =
  "Escolha a aparência das rodas do menu radial."
L["Radial Menu Scale"] = "Escala do menu radial"
L["Scales the size of the Radial Menu and Party Wheel."] =
  "Ajusta o tamanho do menu radial e da roda de grupo."
L["Party Wheel Spells"] = "Magias da roda de grupo"
L["Helpful spells that open a party targeting wheel while their key is held."] =
  "Magias benéficas que abrem uma roda de alvos do grupo enquanto a tecla é mantida."
L["If you unlock manually, it stays unlocked until the condition turns false and then true again."] =
  "Se você destravar manualmente, continua destravado até a condição ficar falsa e depois verdadeira de novo."
L["If you lock manually, it stays locked until the condition turns false and then true again."] =
  "Se você travar manualmente, continua travado até a condição ficar falsa e depois verdadeira de novo."
L["Applies when the spell hits the enemy under your crosshair. On by default for healer specs."] =
  "Vale quando o feitiço atinge o inimigo sob a mira. Ativado por padrão em especializações de curador."
L["Dynamic Pitch tilts the camera as you move it. Lower values tilt less and keep your character higher on screen."] =
  "A inclinação dinâmica inclina a câmera conforme você a move. Valores baixos inclinam menos e mantêm o personagem mais alto na tela."
L["Switching windows can leave the game holding your cursor. This key grabs and releases Mouse Look to free it."] =
  "Ao trocar de janela, o jogo pode ficar preso ao cursor. Esta tecla ativa e solta a visão pelo mouse para liberar o cursor."
L["Scroll while aiming at a slice to cycle its actions. Scroll anywhere else to switch wheels."] =
  "Role a rolagem mirando em uma fatia para alternar as ações dela. Fora dela, troca de roda."
L["No target is picked before these spells cast, so they go where the game would normally send them, usually your current target."] =
  "Nenhum alvo é escolhido antes desses feitiços, então eles vão para onde o jogo normalmente os enviaria, em geral o seu alvo atual."
L["One press drops the spell at your crosshair, with no targeting circle to click. Only add ground-targeted spells."] =
  "Um toque solta o feitiço na sua mira, sem círculo de seleção para clicar. Adicione apenas feitiços de área no chão."
L["Put your support spells on this page. Leaving Support Mode returns you to Page 1."] =
  "Coloque seus feitiços de suporte nesta página. Ao sair do Modo de Suporte, você volta à página 1."
L["Your normal nameplate settings come back when you leave Support Mode."] =
  "Ao sair do Modo de Suporte, suas configurações normais de placas voltam."
L["Flick and release"] = "Mover e soltar"
L["Casts on that party member."] = "Lança naquele membro do grupo."
L["Return to center"] = "Voltar ao centro"
L["Casts on yourself."] = "Lança em você."
L["Tap"] = "Toque rápido"
L["Casts on your friendly target, or yourself if none is selected."] =
  "Lança no seu alvo amigável, ou em você se não houver nenhum."
L["Edit the slices of each wheel, rename wheels and add or remove wheels."] =
  "Edite as fatias de cada roda, renomeie rodas e adicione ou remova rodas."

-- TabAllyCycle.lua: Ally Cycle tab
L["Top"] = "Superior"
L["Bottom"] = "Inferior"
L["Ally Cycle"] = "Ciclo de aliados"
L["ALLY CYCLE"] = "CICLO DE ALIADOS"
L["Seamless combat and support by allowing helpful spells to target allies, while harmful spells remain focused on the hostile crosshair target."] =
  "Combate e suporte fluidos: magias benéficas têm como alvo os aliados, enquanto as nocivas continuam no inimigo sob a mira."
L["Ally Cycle - Next"] = "Ciclo de aliados – Próximo"
L["Target the next group member."] = "Seleciona o próximo membro do grupo."
L["Ally Cycle - Previous"] = "Ciclo de aliados – Anterior"
L["Target the previous group member."] = "Seleciona o membro anterior do grupo."
L["Your Pet"] = "Seu bicho de estimação"
L["Keep Ally After Harm"] = "Manter aliado após dano"
L["Re-targets your ally after a harmful spell."] =
  "Volta a selecionar seu aliado após um feitiço nocivo."
L["Disabled while Auto Target Lock is on"] =
  "Desativado enquanto Travar alvo automático estiver ativo"
L["Show Ally HUD"] = "Mostrar HUD de aliados"
L["Scales the size of the Ally HUD."] = "Ajusta o tamanho do HUD de aliados."

-- Support Mode: keybind label, notices and options tab (SupportMode.lua, TabSupportMode.lua)
L["Support Mode"] = "Modo de Suporte"
L["Support Mode Self-Cast"] = "Modo de Suporte: autolançamento"
L["support mode keybinding"] = "atalho do modo de suporte"
L["support mode self-cast keybinding"] = "atalho de autolançamento do modo de suporte"
L["SUPPORT MODE"] = "MODO DE SUPORTE"
L["A support-focused mode that, when active, switches your main action bar to the selected Support Bar Page. With Click Casting, the helpful spells on that page can target the friendly unit under your crosshair."] =
  "Um modo focado em apoio que, quando ativo, muda sua barra de ação principal para a página escolhida em Página da barra de suporte. Com o Lançamento por clique, as magias benéficas dessa página podem mirar a unidade amigável sob a mira."
L["Support Mode Keybind"] = "Atalho do Modo de Suporte"
L["Self-Cast Keybind"] = "Atalho de autolançamento"
L["Hold to cast helpful click-casts on yourself."] =
  "Segure para usar em você os cliques benéficos."
L["Your target and Target Lock don't change."] = "Seu alvo e o alvo travado não mudam."
L["Prioritize Crosshair Target"] = "Priorizar o alvo da mira"
L["Favors the ally under your crosshair."] = "Prioriza o aliado sob a sua mira."
L["The ally under your crosshair comes before your friendly target, such as an Ally Cycle pick."] =
  "O aliado sob a mira vem antes do seu alvo amigável, como um escolhido pelo ciclo de aliados."
L["Your selected target comes first."] = "O alvo selecionado vem primeiro."
L["Tap to toggle Support Mode on or off."] = "Toque para ligar ou desligar o Modo de Suporte."
L["Hold Support Mode Key"] = "Segurar o atalho do Modo de Suporte"
L["Support Mode stays on only while you hold its key."] =
  "O Modo de Suporte só fica ligado enquanto você segura o atalho."
L["Support Mode turns on when you press the key and off when you release it."] =
  "O Modo de Suporte liga quando você pressiona o atalho e desliga quando você o solta."
L["Each press turns Support Mode on or off."] = "Cada toque liga ou desliga o Modo de Suporte."
L["Support Bar Page"] = "Página da barra de suporte"
L["The action bar shown in Support Mode."] = "A barra de ação exibida no Modo de Suporte."
L["Don't Swap"] = "Não trocar"
L["Page %d"] = "Página %d"
L["Requires Reticle Targeting"] = "Requer Mira de Alvo"
L["Support"] = "Suporte"
L["Nameplates"] = "Placas de identificação"
L["Which nameplates show in Support Mode."] = "Placas de nome exibidas no Modo de Suporte."
L["Don't Change"] = "Não alterar"
L["Friendly Only"] = "Somente amigáveis"
L["Friendly and Enemy"] = "Amigáveis e inimigas"
L["Hide All"] = "Ocultar todas"

-- TabGeneral.lua: Auto Unlock section
L["Auto Unlock"] = "Desbloqueio automático"
L["AUTO UNLOCK"] = "DESBLOQUEIO AUTOMÁTICO"
L["INTERACTION"] = "INTERAÇÃO"
L["Choose how the Interact key behaves on the unit under your crosshair."] =
  "Escolha como a tecla de interação age na unidade sob a mira."
L["Frees your cursor on its own when you need it, such as for open windows, pings, chat or certain mounts."] =
  "Libera o cursor sozinho quando você precisa, como em janelas abertas, pings, no chat ou em certas montarias."
L["Unlock Mounts"] = "Montarias que desbloqueiam"
L["While riding one of these mounts, the cursor stays unlocked."] =
  "Enquanto você estiver em uma destas montarias, o cursor permanece liberado."
L["Extra Windows"] = "Janelas adicionais"
L["Other windows that free your cursor while open."] =
  "Outras janelas que liberam o cursor enquanto abertas."

-- TabAdvanced.lua: Advanced tab
L["Advanced"] = "Avançado"
L["SOUNDS"] = "SONS"
L["Control the sound cues used by some of the other features."] =
  "Controle os sinais sonoros usados por alguns outros recursos."
L["Lua code that keeps Mouse Look on while true."] =
  "Código Lua que mantém a visão pelo mouse ativa enquanto for verdadeiro."
L["Lock Once"] = "Travar uma vez"
L["Acts only when the condition first turns true."] =
  "Age apenas quando a condição passa a ser verdadeira."
L["Lua code that keeps Mouse Look off while true."] =
  "Código Lua que mantém a visão pelo mouse desligada enquanto for verdadeiro."
L["Unlock Once"] = "Destravar uma vez"
L["Swaps the crosshair's appearance for as long as a custom Lua condition is true."] =
  "Troca a aparência da mira enquanto uma condição Lua personalizada for verdadeira."
L["Edit"] = "Editar"
L["Situational Appearance"] = "Aparência situacional"
L["Crosshair textures used while that condition is true."] =
  "Texturas da mira enquanto a condição for verdadeira."
L["Situational Condition"] = "Condição situacional"
L["Lua code that switches to the Situational Appearance while true."] =
  "Código Lua que muda para a aparência situacional enquanto for verdadeiro."
L["Modify Action Combat Mode's default Reticle Targeting CVars and Targeting Macro Prelines."] =
  "Modifique as CVars padrão da Mira de Alvo e as prélinhas de macro de alvo do Action Combat Mode."
L["Warning: editing these values could break Reticle Targeting and Target Lock."] =
  "Aviso: editar esses valores pode quebrar a Mira de Alvo e o travamento de alvo."
L["Reticle Targeting CVar Editor"] = "Editor de CVars da Mira de Alvo"
L["Targeting Macro Prelines Editor"] = "Editor de prélinhas de macro de alvo"

-- SetupWizard.lua / Spotlight.lua: setup wizard
L["Back"] = "Voltar"
L["Next"] = "Avançar"
L["Finish"] = "Concluir"
L["Skip tour"] = "Pular tour"
L["Learn more about this feature"] = "Saiba mais sobre este recurso"
L["Assist HUD"] = "HUD de assistência"
L["Target Lock"] = "Travar alvo"
L["Party Wheel"] = "Roda do grupo"
L["Set a Mouse Look key"] = "Defina uma tecla de visão pelo mouse"
L["Set an Interact key"] = "Defina uma tecla de interação"
L["Set a Target Lock key"] = "Defina uma tecla de travar alvo"
L["Set a Cycle Lock - Next key"] = "Defina uma tecla de Ciclo de trava – Próximo"
L["Set a Cycle Lock - Previous key"] = "Defina uma tecla de Ciclo de trava – Anterior"
L["Set a Radial Menu key"] = "Defina uma tecla do menu radial"
L["Set an Ally Cycle - Next key"] = "Defina uma tecla de Ciclo de aliados – Próximo"
L["Set an Ally Cycle - Previous key"] = "Defina uma tecla de Ciclo de aliados – Anterior"
L["Set a Support Mode key"] = "Defina uma tecla de Modo de apoio"
L["A support-focused mode that, when active, switches your main action bar to the selected {Support Bar Page}. With {Click Casting}, the {helpful spells} on that page can target the friendly unit under your crosshair.\n\nSet your key."] =
  "Um modo focado em apoio que, quando ativo, muda sua barra de ação principal para a página escolhida em {Página da barra de suporte}. Com o {Lançamento por clique}, as {magias benéficas} dessa página podem mirar a unidade amigável sob a mira.\n\nDefina sua tecla."
L["Turning Reticle Targeting on or off reloads the UI."] =
  "Ativar ou desativar a Mira de Alvo recarrega a interface."
L["Needs Reticle Targeting."] = "Requer a Mira de Alvo."
L["How the keys behave:\n• {Tap} the Mouse Look key to turn it on or off\n• {Hold} it to free your cursor for as long as you hold\n• {Tap} the Interact key to interact with what you aim at\n• {Hold} it on a player to open their menu"] =
  "Como as teclas funcionam:\n• {Toque} na tecla de Mouse Look para ativá-lo ou desativá-lo\n• {Segure-a} para liberar o cursor enquanto estiver pressionada\n• {Toque} na tecla de interação para interagir com o que você mira\n• {Segure-a} sobre um jogador para abrir o menu dele"
L["Composed macros update automatically whenever you change your targeting options.\n\nKeep in mind that macros are limited to 255 characters."] =
  "As macros compostas são atualizadas automaticamente quando você muda as opções de alvo.\n\nLembre-se de que as macros são limitadas a 255 caracteres."
L["Target Lock uses the game's Focus Target, so other addons or macros that set a focus will interfere with it.\n• The reticle becomes a steady dot and a marker follows the locked nameplate; the cog beside {Target Lock Marker} moves it\n• Reticle Targeting casts keep going to the locked unit\n• {Auto Target Lock} locks the enemy you attack on its own; {Enemies + allies (Support Mode)} also locks the ally you heal there"] =
  "Travar alvo usa o alvo de foco do jogo, então outros addons ou macros que definem um foco podem interferir.\n• A mira vira um ponto fixo e um marcador acompanha a placa de nome travada; a engrenagem ao lado de {Marcador de trava de alvo} o move\n• Os lançamentos da Mira de Alvo continuam indo para a unidade travada\n• {Travar alvo automaticamente} trava sozinho o inimigo que você ataca; {Inimigos + aliados (Modo de Suporte)} também trava o aliado que você cura nesse modo"
L["The wheel shows 8 members per page with portrait, health and role; {scroll} to change page. Dead, offline and out-of-range members are dimmed, and offline ones can't be picked.\n\nSpells that aren't in this list cast as usual. {Esc} or {right-click} closes the wheel without casting."] =
  "A roda mostra 8 membros por página com retrato, vida e função; use a {rodinha} para trocar de página. Membros mortos, offline ou fora de alcance ficam esmaecidos, e os offline não podem ser escolhidos.\n\nOs feitiços que não estão nesta lista são lançados normalmente. {Esc} ou {clique direito} fecha a roda sem lançar nada."
L["{Unlock When} picks what frees your cursor: open windows, a held Ping key or typing in chat.\n\nTwo lists let you add your own:\n• {Unlock Mounts}: mounts that act as vendors, so your cursor is free while you use them\n• {Extra Windows}: any other window; type its name to search, or use the inspect button to find it\n\nFor fully custom rules, the Advanced tab accepts a Lua condition."] =
  "{Desbloquear quando} define o que libera o cursor: janelas abertas, uma tecla de ping segurada ou digitar no chat.\n\nDuas listas permitem adicionar as suas:\n• {Montarias que desbloqueiam}: montarias que funcionam como vendedor, deixando o cursor livre enquanto você as usa\n• {Janelas adicionais}: qualquer outra janela; digite o nome para buscar ou use o botão de inspeção para encontrá-la\n\nPara regras totalmente próprias, a aba Avançado aceita uma condição em Lua."
L["While the mode is on, a helpful spell on a click-cast button goes to the first of these that exists:\n• Your {Target Lock} ally\n• Your friendly target (such as an {Ally Cycle} pick)\n• The ally under your crosshair\n• The ally in front of you\n\n{Prioritize Crosshair Target} puts the crosshair ally ahead of your friendly target. With no ally, the game's {Self Cast} setting decides whether it lands on you.\n\nHarmful spells keep targeting enemies, and {Nameplates} picks which nameplates show. It all works in combat."] =
  "Enquanto o modo está ativo, um feitiço de ajuda em um botão de lançamento por clique vai para o primeiro destes que existir:\n• Seu aliado de {Travar alvo}\n• Seu alvo amigável (como uma escolha do {Ciclo de aliados})\n• O aliado sob a mira\n• O aliado à sua frente\n\n{Priorizar o alvo da mira} coloca o aliado da mira antes do seu alvo amigável. Sem aliado, a configuração de autolançamento do jogo decide se cai em você.\n\nFeitiços ofensivos continuam mirando inimigos, e {Placas de identificação} escolhe quais placas aparecem. Tudo funciona em combate."
L["Reticle Targeting only picks {enemies}. Helpful spells keep your friendly target, so use {Ally Cycle}, {Support Mode} or the {Party Wheel} to reach allies.\n\nAlso worth knowing:\n• Spells on macro buttons need a macro from the {Macro Composer} below\n• Spells in {Excluded Spells} skip the targeting logic\n• {Auto Target Lock}, on the Target Lock tab, locks the enemy you attack so the reticle stops swapping"] =
  "A Mira de Alvo escolhe apenas {inimigos}. Feitiços de ajuda mantêm seu alvo amigável, então use {Ciclo de aliados}, {Modo de Suporte} ou a {Roda do grupo} para alcançar aliados.\n\nVale saber:\n• Feitiços em botões de macro precisam de uma macro do {Compositor de macros} abaixo\n• Os de {Feitiços excluídos} ignoram a lógica de alvo\n• {Travar alvo automaticamente}, na aba Travar alvo, trava o inimigo que você ataca para que a mira pare de trocar"
L["Normally a ground-targeted spell cast through Reticle Targeting will temporarily disable Mouse Look so you can place it manually. Spells listed here are automatically cast on the ground at your crosshair location instead.\n\nSpells like {Blizzard}, {Heroic Leap} or {Death and Decay} are typical examples. If a ground spell still stops Mouse Look so you can place it, add it here."] =
  "Normalmente, um feitiço de chão lançado pela Mira de Alvo desativa temporariamente a visão pelo mouse para que você o posicione manualmente. Os feitiços desta lista são lançados automaticamente no chão, na posição da mira.\n\n{Nevasca}, {Salto Heroico} e {Morte e Decomposição} são exemplos típicos. Se um feitiço de chão ainda pausa o Mouse Look para você posicioná-lo, adicione-o aqui."
L["Binds only work while Mouse Look is on. With Reticle Targeting on, a bound spell targets the enemy under your crosshair first, and helpful spells keep your friendly target.\n\n{Account-Wide Binds} shares one set of binds between all your characters."] =
  "Os atalhos só funcionam com a visão pelo mouse ativa. Com a Mira de Alvo ativa, um feitiço atribuído mira primeiro o inimigo sob a mira, e os de ajuda mantêm seu alvo amigável.\n\n{Atalhos para toda a conta} compartilha um único conjunto de atalhos entre todos os seus personagens."
L["Each wheel holds up to {8 slices} with up to {5 actions} each, and you can keep up to {5 wheels}. In the editor below:\n• Click its {+} to add another action\n• {Click} the slice to pick a shortcut or emote, replacing the shown action\n• {Drop} a spell, item, mount or macro onto it to add it\n• {Scroll} over it to see its other actions\n• {Right-click} it to remove the shown action, or the slice\n• Drag it to move it\n\n{Esc} or {right-click} while the wheel is open cancels without using anything."] =
  "Cada roda comporta até {8 fatias} com até {5 ações} cada, e você pode ter até {5 rodas}. No editor abaixo:\n• Clique no {+} dela para adicionar outra ação\n• {Clique} na fatia para escolher um atalho ou emote que substitui a ação exibida\n• {Solte} um feitiço, item, montaria ou macro nela para adicioná-lo\n• {Role o mouse} sobre ela para ver as outras ações\n• {Clique com o botão direito} para remover a ação mostrada ou a fatia\n• Arraste para movê-la\n\n{Esc} ou {clique direito} com a roda aberta cancela sem usar nada."
L["Lock your cursor to the center of the screen and steer by moving the mouse, no more holding right-click.\n\nSet a {key to toggle it}, and {one to interact with} whatever you're aiming at."] =
  "Prenda o cursor no centro da tela e direcione movendo o mouse, sem segurar o clique direito.\n\nDefina uma {tecla para alternar} e {outra para interagir} com o que você estiver mirando."
L["A reactive, fully customizable crosshair that adapts to your target and combat state."] =
  "Uma mira reativa e totalmente personalizável que se adapta ao seu alvo e ao estado de combate."
L["Aim at an enemy and the HUD next to your crosshair suggests your {next spell} and shows its key.\n\nAim at something you can interact with and it shows its {name} and your {Interact key} instead."] =
  "Mire em um inimigo e o HUD ao lado da mira sugere sua {próxima magia} e mostra a tecla dela.\n\nMire em algo com que possa interagir e ele mostra o {nome} e sua {tecla de interação}."
L["Target enemies just by aiming at them, and drop ground-targeted spells and AoE abilities right where your crosshair points, with no tab-targeting."] =
  "Selecione inimigos apenas mirando neles e lance magias de área e habilidades em massa exatamente onde a mira aponta, sem seleção com Tab."
L["Ground-targeted spells that should be cast at the crosshair location.\n\nType a {spell name or ID} to add it."] =
  "Magias de área que devem ser lançadas na posição da mira.\n\nDigite o {nome ou ID da magia} para adicioná-la."
L["Action buttons that are macros cannot inherit Reticle Targeting on their own.\n\nPress {+} to open the {Macro Composer}, write your macro there and it gets the targeting logic added for you.\n\nThen drag it from this list onto your action bars; {right-click} an icon to edit it."] =
  "Botões de ação que são macros não conseguem herdar a Mira de Alvo por conta própria.\n\nPressione {+} para abrir o {Compositor de macros}, escreva sua macro ali e a lógica de alvo será adicionada para você.\n\nDepois arraste-a desta lista para suas barras de ação; {clique direito} em um ícone para editá-la."
L["Lock onto a target with one tap so the reticle stops swapping. While locked, the cycle keys jump to nearby enemies, or to nearby allies in Support Mode.\n\n{Target Lock Behavior} decides whether tapping again unlocks ({Toggle}) or moves the lock to whatever is under the crosshair ({Switch Target}).\n\nSet your keys."] =
  "Trave um alvo com um toque para a mira parar de trocar. Enquanto travado, as teclas de ciclo pulam para inimigos próximos, ou para aliados próximos no Modo de Suporte.\n\n{Comportamento de travar alvo} decide se tocar de novo destrava ({Alternar}) ou move a trava para o que estiver sob a mira ({Trocar alvo}).\n\nDefina suas teclas."
L["Turn your mouse clicks into actions while in Mouse Look, such as casting your action bar spells with {Left and Right Click}.\n\nPick what each click does, with or without a {modifier key}."] =
  "Transforme seus cliques do mouse em ações durante a visão pelo mouse, como lançar magias da barra de ação com {clique esquerdo e direito}.\n\nEscolha o que cada clique faz, com ou sem {tecla modificadora}."
L["A wheel of your {spells, items, macros and shortcuts} that works in combat.\n\nHold its key, move the mouse toward a slice and release to use it.\n\n{Scroll} to cycle the actions of the slice you aim at, or to switch between wheels."] =
  "Uma roda com seus {feitiços, itens, macros e atalhos} que funciona em combate.\n\nSegure a tecla, mova o mouse em direção a uma fatia e solte para usá-la.\n\n{Role} para percorrer as ações da fatia mirada ou para alternar entre rodas."
L["Hold the key of a {helpful spell} listed here to open a wheel of your group members. Move toward one and release to cast on them, or come back to the {center} to cast on yourself.\n\n{Tap} the key to cast on your friendly target, or yourself if you have none.\n\nType a {spell name or ID} to add it."] =
  "Segure a tecla de uma {magia benéfica} listada aqui para abrir uma roda com os membros do grupo. Mova em direção a um deles e solte para lançar nele, ou volte ao {centro} para lançar em você.\n\n{Toque} na tecla para lançar no seu alvo amigável, ou em você se não tiver nenhum.\n\nDigite o {nome ou ID da magia} para adicioná-la."
L["Cycle through group members in Mouse Look so {helpful spells} go to the ally while {harmful ones} keep hitting your enemy.\n\nThe {Ally HUD} shows who is selected.\n\nSet your cycle keys."] =
  "Alterne entre os membros do grupo na visão pelo mouse para que as {magias benéficas} vão para o aliado enquanto as {nocivas} continuam atingindo o inimigo.\n\nO {HUD de aliados} mostra quem está selecionado.\n\nDefina suas teclas de ciclo."
L["Mouse Look pauses when you open {bags, the map or other windows}, then resumes.\n\nAdd {mounts or extra windows} that should pause it too."] =
  "A visão pelo mouse pausa quando você abre {bolsas, o mapa ou outras janelas} e depois retoma.\n\nAdicione {montarias ou janelas extras} que também devem pausá-la."

-- Options UI: widgets, panel, search, pickers
L["What's New"] = "Novidades"
L["See what's new in this version"] = "Veja o que há de novo nesta versão"
L["Link"] = "link"
L["Copy the %s link (Ctrl+C), then paste it in your browser."] =
  "Copie o link de %s (Ctrl+C) e cole no seu navegador."
L["Character-specific option."] = "Opção específica do personagem."
L["ON"] = "LIG"
L["OFF"] = "DESL"
L["Are you sure?"] = "Tem certeza?"
L["> Press key (ESC clears) <"] = "> Pressione uma tecla (ESC limpa) <"
L["WoW API Documentation"] = "Documentação da API do WoW"
L["Pick a frame on screen"] = "Escolher um quadro na tela"
L["Pick a frame"] = "Escolher um quadro"
L["Silence Alerts"] = "Silenciar alertas"
L["Debug Mode"] = "Modo de depuração"
L["Reset to Defaults"] = "Restaurar padrões"
L["Reset all Action Combat Mode settings to defaults and reload?"] =
  "Restaurar todas as configurações do Action Combat Mode e recarregar?"
L["Uninstall"] = "Desinstalar"
L["Uninstall Action Combat Mode?\n\nThis will restore your previous camera and targeting settings, disable the addon, and reload."] =
  "Desinstalar o Action Combat Mode?\n\nIsso restaurará suas configurações anteriores de câmera e de alvo, desativará o addon e recarregará a interface."
L["View the changelog"] = "Ver o registro de alterações"
L["Run the setup wizard again?"] = "Executar o assistente de configuração novamente?"
L["Run the setup wizard"] = "Executar o assistente de configuração"
L["GitHub Repository"] = "Repositório do GitHub"
L["Discord Server"] = "Servidor do Discord"
L["%s · Section"] = "%s · Seção"
L["Sidebar"] = "Barra lateral"
L["Search options..."] = "Pesquisar opções..."
L["No matching options"] = "Nenhuma opção correspondente"
L["Section"] = "Seção"
L["Tab"] = "Aba"
L["Color"] = "Cor"
L["All Ranks"] = "Todos os graus"
L["Type spell name or ID…"] = "Digite o nome ou ID da magia…"
L["Type mount name or spell ID…"] = "Digite o nome da montaria ou o ID da magia…"
L["Type a frame name…"] = "Digite o nome de um quadro…"
L["Blizzard"] = "Blizzard"
L["Addon"] = "Addon"
L["open"] = "aberto"
L["Click a frame to add it to the list. Right-click or press Esc to cancel."] =
  "Clique em um quadro para adicioná-lo à lista. Clique direito ou Esc para cancelar."
L["Line %d: %s"] = "Linha %d: %s"
L["Unknown API: %s - did you mean %s?"] = "API desconhecida: %s – você quis dizer %s?"
L["Unknown API: %s"] = "API desconhecida: %s"
L["%s (+%d more)"] = "%s (+%d mais)"
L["Version: %s"] = "Versão: %s"
L["Use the button below to open Action Combat Mode options."] =
  "Use o botão abaixo para abrir as opções do Action Combat Mode."
L["You can also type |cff69ccf0/acm|r or |cff69ccf0/actioncombatmode|r in chat."] =
  "Você também pode digitar |cff69ccf0/acm|r ou |cff69ccf0/actioncombatmode|r no chat."
L["Open Options"] = "Abrir opções"

-- Editors: macro composer, prelines, crosshair colors and textures, CVar editor
L["%d / %d characters"] = "%d / %d caracteres"
L["%s (over the macro limit)"] = "%s (acima do limite da macro)"
L["Auto Target Lock: %s"] = "Travar alvo automaticamente: %s"
L["Strict Crosshair adds %d characters to your lines."] =
  "A mira estrita adiciona %d caracteres às suas linhas."
L["Preline: No Auto Lock"] = "Pré-linha: sem trava automática"
L["Preline: Auto Lock"] = "Pré-linha: trava automática"
L["Macro Composer"] = "Compositor de macros"
L["The targeting logic preline matching your current Reticle Targeting settings is added automatically before your lines, as the highlighted portion of the macro. To modify it, use the Prelines Editor under %s."] =
  "A pré-linha de alvo correspondente às suas configurações atuais de Mira de Alvo é adicionada automaticamente antes das suas linhas, como a parte destacada da macro. Para modificá-la, use o editor de pré-linhas em %s."
L["Macro Name"] = "Nome da macro"
L["Enter a macro name"] = "Digite um nome para a macro"
L["Saved to your general macros."] = "Salva nas suas macros gerais."
L["Saved to your character macros."] = "Salva nas macros do seu personagem."
L["Macro Text"] = "Texto da macro"
L["Delete Macro"] = "Excluir macro"
L["Delete this macro? Any action bar button using it will be emptied."] =
  "Excluir esta macro? Qualquer botão da barra de ação que a utilize ficará vazio."
L["Save Macro"] = "Salvar macro"
L["Preline must be %d characters or fewer (room for /click under the 255 macro limit)."] =
  "A pré-linha deve ter no máximo %d caracteres (espaço para /click dentro do limite de 255 da macro)."
L["Inactive — Auto Target Lock is OFF"] =
  "Inativa — A trava automática de alvo está DESLIGADA"
L["Inactive — Auto Target Lock is ON"] = "Inativa — A trava automática de alvo está LIGADA"
L["Customize the targeting prelines injected before each ability when Reticle Targeting is enabled.\n\n• Only the preline matching your current %s setting is active.\n• Max %s characters per preline — SecureActionButton macros are capped at %s; the rest is reserved for the trailing %s line."] =
  "Personalize as pré-linhas de alvo inseridas antes de cada habilidade quando a Mira de Alvo está ativada.\n\n• Somente a pré-linha correspondente às suas configurações atuais de %s está ativa.\n• Máximo de %s caracteres por pré-linha — macros SecureActionButton são limitadas a %s; o restante é reservado para a linha final %s."
L["Use %s to reload and pick up edits."] = "Use %s para recarregar e aplicar as alterações."
L["Apply Changes"] = "Aplicar alterações"
L["Hostile"] = "Hostil"
L["NPC"] = "NPC"
L["Player"] = "Jogador"
L["Object"] = "Objeto"
L["Select a tab to customize the color and alpha of the crosshair when targeting different types of units.\n\n• %s and %s animations use the Hostile color.\n• Inactive crosshair states use the Base style."] =
  "Selecione uma aba para personalizar a cor e a opacidade da mira ao mirar em diferentes tipos de unidades.\n\n• As animações de %s e %s usam a cor Hostil.\n• Os estados inativos da mira usam o estilo Base."
L["Reset to Default"] = "Restaurar padrão"
L["Reset All Colors"] = "Restaurar todas as cores"
L["Show the inactive crosshair"] = "Mostrar a mira inativa"
L["Show the active crosshair"] = "Mostrar a mira ativa"
L["Show the mounted crosshair"] = "Mostrar a mira de montaria"
L["Show the disabled crosshair"] = "Mostrar a mira desativada"
L["Hide the inactive crosshair"] = "Ocultar a mira inativa"
L["Hide the active crosshair"] = "Ocultar a mira ativa"
L["Hide the mounted crosshair"] = "Ocultar a mira de montaria"
L["Hide the disabled crosshair"] = "Ocultar a mira desativada"
L["Nothing is drawn while you are not aiming at anything."] =
  "Nada é desenhado enquanto você não estiver mirando em nada."
L["Nothing is drawn while you are aiming at a unit or object."] =
  "Nada é desenhado enquanto você estiver mirando em uma unidade ou objeto."
L["Nothing is drawn while you are mounted."] = "Nada é desenhado enquanto você estiver montado."
L["Nothing is drawn while Target Lock holds the reticle."] =
  "Nada é desenhado enquanto a trava de alvo prender a mira."
L["Not aiming at anything"] = "Sem mirar em nada"
L["Aiming at a unit or object"] = "Mirando em uma unidade ou objeto"
L["While you are mounted"] = "Enquanto você estiver montado"
L["While Target Lock holds"] = "Enquanto a trava de alvo estiver ativa"
L["SUPPORT"] = "SUPORTE"
L["Use a Support Mode crosshair"] = "Usar uma mira para o Modo de Suporte"
L["Use the normal crosshair in Support Mode"] = "Usar a mira normal no Modo de Suporte"
L["Support Mode keeps your Inactive and Active textures."] =
  "O Modo de Suporte mantém suas texturas Inativa e Ativa."
L["While Support Mode is on, in place of Inactive and Active"] =
  "Enquanto o Modo de Suporte está ativado, no lugar de Inativa e Ativa"
L["Brings back the texture you had before hiding it."] =
  "Restaura a textura que você tinha antes de ocultá-la."
L["Crosshair Appearance"] = "Aparência da mira"
L["Reaction Colors"] = "Cores de reação"
L["Select a state, then pick a texture below, or apply a preset for a curated appearance."] =
  "Selecione um estado e escolha uma textura abaixo, ou aplique uma predefinição para um visual cuidado."
L["INACTIVE"] = "INATIVA"
L["ACTIVE"] = "ATIVA"
L["MOUNTED"] = "MONTADO"
L["DISABLED"] = "DESATIVADA"
L["PRESETS"] = "PREDEFINIÇÕES"
L["ALL TEXTURES"] = "TODAS AS TEXTURAS"
L["Action Combat Mode (Reticle CVar Editor)"] = "Action Combat Mode (editor de CVars da mira)"
L["External change (CVAR_UPDATE)"] = "Alteração externa (CVAR_UPDATE)"
L["Description"] = "Descrição"
L["Value"] = "Valor"
L["Default Value:"] = "Valor padrão:"
L["Last Modified By:"] = "Última modificação por:"
L["Double-click a row to edit. Overrides are account-wide and replace CombatMode defaults."] =
  "Clique duas vezes em uma linha para editar. As substituições valem para toda a conta e substituem os padrões do CombatMode."

-- Radial Menu: actions and preset wheels
L["Character Info"] = "Personagem"
L["Spellbook"] = "Grimório"
L["Legacy"] = "Legado"
L["Talents & Spellbook"] = "Talentos e grimório"
L["Talents"] = "Talentos"
L["World Map"] = "Mapa-múndi"
L["All Bags"] = "Todas as bolsas"
L["Professions"] = "Profissões"
L["Achievements"] = "Conquistas"
L["Quest Log"] = "Registro de missões"
L["Guild & Communities"] = "Guilda e comunidades"
L["Group Finder"] = "Localizador de grupos"
L["Collections"] = "Coleções"
L["Housing Dashboard"] = "Painel de moradia"
L["Adventure Guide"] = "Guia de aventura"
L["Calendar"] = "Calendário"
L["Friends & Social"] = "Amigos e social"
L["ACM Options"] = "Opções do ACM"
L["Wave"] = "Acenar"
L["Dance"] = "Dançar"
L["Cheer"] = "Comemorar"
L["Bow"] = "Reverência"
L["Salute"] = "Continência"
L["Laugh"] = "Rir"
L["Flex"] = "Mostrar músculos"
L["Roar"] = "Rugir"
L["Thank"] = "Agradecer"
L["Clap"] = "Bater palmas"
L["Point"] = "Apontar"
L["Cry"] = "Chorar"
L["Sit"] = "Sentar"
L["Kneel"] = "Ajoelhar"
L["Reputation"] = "Reputação"
L["Currency"] = "Moeda"
L["Mount Journal"] = "Diário de montarias"
L["Pet Journal"] = "Diário de mascotes"
L["Toy Box"] = "Caixa de brinquedos"
L["Macros"] = "Macros"
L["Hello"] = "Olá"
L["Bye"] = "Tchau"
L["Applaud"] = "Aplaudir"
L["Shrug"] = "Dar de ombros"
L["Yes"] = "Sim"
L["No"] = "Não"
L["Kiss"] = "Beijar"
L["Flirt"] = "Flertar"
L["Rude"] = "Rude"
L["Ready"] = "Pronto"
L["Victory"] = "Vitória"
L["Ready Check"] = "Verificação de prontidão"
L["Roll (1-100)"] = "Rolar dados (1-100)"
L["Reload UI"] = "Recarregar interface"
L["Leave Party"] = "Sair do grupo"
L["Reset Instances"] = "Reiniciar instâncias"
L["Pull Countdown (10s)"] = "Contagem do pull (10 s)"
L["Role Check"] = "Verificação de função"
L["Convert to Raid"] = "Converter em raide"
L["Summon Random Mount"] = "Invocar montaria aleatória"
L["Take Screenshot"] = "Tirar captura de tela"
L["Sheathe / Unsheathe Weapons"] = "Guardar / sacar armas"
L["Loot Spec: Current Spec"] = "Saque: especialização atual"
L["Invite Target"] = "Convidar alvo"
L["Focus Target"] = "Definir foco"
L["Cancel Form"] = "Cancelar forma"
L["Follow Target"] = "Seguir alvo"
L["Duel Target"] = "Desafiar para duelo"
L["Inspect Target"] = "Inspecionar alvo"
L["Toggle AFK"] = "Alternar AFK"
L["Toggle Do Not Disturb"] = "Alternar Não perturbe"
L["Camp (Log Out)"] = "Acampar (sair)"
L["Dismount"] = "Desmontar"
L["Leave Vehicle"] = "Sair do veículo"
L["Mark Target: %s"] = "Marcar alvo: %s"
L["Clear Target Mark"] = "Remover marca do alvo"
L["World Marker: %s"] = "Marcador de mundo: %s"
L["Clear World Markers"] = "Remover marcadores de mundo"
L["Interface"] = "Interface"
L["Misc"] = "Diversos"
L["Wheel %d"] = "Roda %d"

-- Runtime: composed macro messages, changelog tooltip
L["Your character macro list is full."] = "Sua lista de macros do personagem está cheia."
L["Your general macro list is full."] = "Sua lista de macros gerais está cheia."
L["Cannot delete a macro while in combat."] = "Não é possível excluir uma macro em combate."
L["Cannot save a macro while in combat."] = "Não é possível salvar uma macro em combate."
L["Enter a macro name."] = "Digite um nome para a macro."
L["Macro names are limited to %d characters."] = "Os nomes de macro são limitados a %d caracteres."
L["Enter the macro text to run after the targeting preline."] =
  "Digite o texto da macro a executar após a pré-linha de alvo."
L["Macro is %d characters over the %d limit."] = "A macro excede em %d caracteres o limite de %d."
L["Macro “%s” no longer fits with the current preline; edit it from Reticle Targeting Macros."] =
  "A macro “%s” não cabe mais com a pré-linha atual; edite-a em Macros de Mira de Alvo."
L["Click to print URL to chat"] = "Clique para exibir a URL no chat"

-- Auto Unlock: optional cursor aiming for native Ping.

-- Target Lock: optional Blizzard focus frame hiding.

-- Auto Unlock: chat input.

-- Options consolidation: merged checklists and dropdowns.
L["Play Sounds For"] = "Tocar sons para"
L["Yourself"] = "Você mesmo"
L["Other Players' Pets"] = "Ajudantes de outros jogadores"
L["Cycle Through"] = "Alternar entre"
L["UI panels open"] = "Painéis de interface abertos"
L["Ping key held"] = "Tecla de ping pressionada"
L["Typing in chat"] = "Ao digitar no chat"
L["Unlock When"] = "Desbloquear quando"
L["Interaction Prompts"] = "Indicações de interação"
L["Always shown"] = "Sempre exibidos"
L["Hidden, hold %s to show"] = "Ocultos, segure %s para exibir"
L["Close windows when toggled on"] = "Fechar janelas ao ativar"
L["Sheath weapons"] = "Embainhar armas"
L["Pulse cursor when toggled off"] = "Pulsar o cursor ao desativar"
L["When Mouse Look Toggles"] = "Ao alternar a visão pelo mouse"
L["Tooltips In Mouse Look"] = "Dicas na visão pelo mouse"
L["Tooltip visibility while in Mouse Look."] = "Visibilidade das dicas na visão pelo mouse."
L["Enemies"] = "Inimigos"
L["Enemies + allies (Support Mode)"] = "Inimigos + aliados (Modo de Suporte)"
L["Nearest players"] = "Jogadores mais próximos"
L["Nearest, including NPCs and pets"] = "Mais próximos, incluindo NPCs e ajudantes"
L["Group order"] = "Ordem do grupo"
L["Group order, including pets"] = "Ordem do grupo, incluindo ajudantes"
L["Cycle Lock Order"] = "Ordem de alternar trava"
L["It only shows while Mouse Look is on, and its color follows what you aim at. {Cast Feedback} makes it react as you cast.\n\nThe cog beside {Enable Crosshair} changes its textures and {Reaction Colors}.\n\nWhile Target Lock is active it becomes a steady dot, and Support Mode uses its own texture."] =
  "Só aparece com o Mouse Look ativo, e sua cor acompanha o que você mira. {Feedback de lançamento} faz com que ela reaja quando você lança feitiços.\n\nA engrenagem ao lado de {Ativar mira} muda as texturas e as {Cores de reação}.\n\nCom Travar alvo ativo, ela vira um ponto fixo, e o Modo de Suporte usa uma textura própria."
L["Aim at a player for a second and the {Interaction Prompts} show it; hold Interact to open their menu.\n\nWhile {NPCs} and {Objects} are both checked there, Blizzard's own interact icons are hidden, so you don't see them twice."] =
  "Mire em um jogador por um segundo e as {Indicações de interação} o mostram; segure Interagir para abrir o menu dele.\n\nEnquanto {PNJs} e {Objetos} estiverem marcados ali, os ícones de interação da Blizzard ficam ocultos, para você não vê-los duas vezes."
L["The cycle skips offline members and those in another zone.\n• {Cycle Through} adds yourself and pets to the cycle\n• {Keep Ally After Harm} keeps the ally after you cast a harmful spell\n• {Ally HUD} also shows health and role\n\nIn Support Mode, the ally you picked has priority over the one under your crosshair unless {Prioritize Crosshair Target} is on."] =
  "O ciclo ignora membros offline e os que estão em outra zona.\n• {Alternar entre} adiciona você e os ajudantes ao ciclo\n• {Manter aliado após dano} mantém o aliado depois de você lançar um feitiço nocivo\n• {HUD de aliados} também mostra vida e função\n\nNo Modo de Suporte, o aliado escolhido tem prioridade sobre o que está sob a mira, a menos que {Priorizar o alvo da mira} esteja ativado."

-- Distance sliders.
L["Distance"] = "Distância"
L["Distance between the HUD and the crosshair."] = "Distância entre o HUD e a mira."
L["Distance between the Ally HUD and the crosshair."] =
  "Distância entre o HUD de aliados e a mira."

-- Help tooltips for the merged options.
L["Pick which features play sound cues."] = "Escolha quais recursos tocam sons."
L["Turning Mouse Look on and off."] = "Ligar e desligar a visão pelo mouse."
L["Setting, clearing and cycling a Target Lock."] = "Definir, limpar e alternar uma Travar alvo."
L["Aiming and picking on Radial Menu wheels."] = "Mirar e escolher nas rodas do menu radial."
L["Ally Cycle moving to another ally."] = "O ciclo de aliados passa para outro aliado."
L["Who else Ally Cycle can stop on besides your group."] =
  "Quem mais o ciclo pode escolher além do grupo."
L["Includes you in the cycle."] = "Inclui você no ciclo."
L["Includes your own pet, after the group."] = "Inclui o seu próprio ajudante, depois do grupo."
L["Includes the pets of everyone else in your party or raid, after the group."] =
  "Inclui os ajudantes de todos os outros do seu grupo ou raide, depois do grupo."
L["Shows a unit frame for the selected group member."] = "Mostra um quadro do membro selecionado."
L["Where the Ally HUD sits relative to the crosshair."] =
  "Onde o HUD de aliados fica em relação à mira."
L["Shows a prompt when you aim at something interactable."] =
  "Mostra um aviso ao mirar em algo interativo."
L["NPCs"] = "PNJs"
L["Objects"] = "Objetos"
L["Shows the prompt for vendors, quest givers, corpses and other creatures."] =
  "Mostra o aviso para vendedores, doadores de missões, cadáveres e outras criaturas."
L["Shows the prompt for herbs, ore, chests, mailboxes and other objects."] =
  "Mostra o aviso para ervas, minérios, baús, caixas de correio e outros objetos."
L["Release the cursor automatically in these situations."] =
  "Libera o cursor automaticamente nestas situações."
L["Releases the cursor while a game window is open, and resumes Mouse Look when it closes."] =
  "Libera o cursor enquanto uma janela do jogo está aberta e retoma a visão pelo mouse quando ela fecha."
L["Releases the cursor while a Ping key is held, so you can aim a ping freely."] =
  "Libera o cursor enquanto uma tecla de ping está pressionada, para você mirar um ping livremente."
L["Releases the cursor while you type in chat."] = "Libera o cursor enquanto você digita no chat."
L["How much the camera tilts. 0 keeps it level."] =
  "Quanto a câmera se inclina. 0 a mantém nivelada."
L["Extra actions when Mouse Look turns on or off."] = "Ações ao ativar ou desativar a visão."
L["Closes every open window when Mouse Look turns on."] =
  "Fecha todas as janelas abertas quando a visão pelo mouse liga."
L["Sheaths your weapons together with Mouse Look."] =
  "Embainha suas armas junto com a visão pelo mouse."
L["Flashes the cursor when Mouse Look turns off."] =
  "Pisca o cursor quando a visão pelo mouse desliga."
L["Locks targets you attack or heal."] = "Trava os alvos que você ataca ou cura."
L["Target Lock only engages when you press its key."] =
  "Travar alvo só é ativado quando você pressiona a tecla dela."
L["Switching between Off and the other options reloads the UI."] =
  "Alternar entre Desativado e as outras opções recarrega a interface."
L["Locks the enemy you attack."] = "Trava o inimigo que você ataca."
L["Also locks the ally you heal in Support Mode. Harmful casts never auto-lock there."] =
  "Também trava o aliado que você cura no Modo de Suporte. Feitiços nocivos nunca travam automaticamente ali."
L["How the Cycle Lock keys pick the next ally in Support Mode."] =
  "Como as teclas de alternância escolhem o próximo aliado."
L["The closest players."] = "Os jogadores mais próximos."
L["While NPCs and pets are left out, friendly pet nameplates are hidden."] =
  "Enquanto NPCs e ajudantes ficam de fora, as placas de nome de ajudantes amigáveis ficam ocultas."
L["The closest friendly units, including NPCs and pets."] =
  "As unidades amigáveis mais próximas, incluindo NPCs e ajudantes."
L["Your party or raid order. The first press locks the first member (Next) or the last (Previous)."] =
  "A ordem do seu grupo ou raide. O primeiro toque trava o primeiro membro (Próximo) ou o último (Anterior)."
L["Group order, with pets after the group."] = "Ordem do grupo, com os ajudantes depois do grupo."

-- Options consolidation: While Locked, Apply Shoulder Offset, Player menu.
L["Hold For Player Menu"] = "Segurar para menu de jogador"
L["Hold the Interact Key on a player for their menu."] = "Segure interagir num jogador para o menu."
L["Shows the prompt after aiming at a player for one second."] =
  "Mostra a indicação depois de mirar em um jogador por um segundo."
L["Apply Shoulder Offset"] = "Aplicar deslocamento de ombro"
L["Whether the offset stays on when Mouse Look is off."] =
  "Se o deslocamento permanece sem a visão pelo mouse."
L["Shoulder Offset stays constant at all times."] =
  "O deslocamento de ombro permanece constante o tempo todo."
L["Only In Mouse Look"] = "Apenas na visão pelo mouse"
L["Shoulder Offset eases to 0 when Mouse Look turns off."] =
  "O deslocamento de ombro volta suavemente a 0 quando a visão pelo mouse desliga."
L["Pull camera to target"] = "Puxar câmera ao alvo"
L["Hide Blizzard focus frame"] = "Ocultar quadro de foco da Blizzard"
L["While Locked"] = "Com alvo travado"
L["Optional extras that go with Target Lock."] = "Extras opcionais que acompanham Travar alvo."
L["Marks the locked target's nameplate."] = "Marca a placa do alvo travado."
L["Needs Reticle Targeting. Off while Motion Sickness Protection is on."] =
  "Requer a Mira de Alvo. Desativado enquanto a Proteção contra Enjoo de Movimento estiver ativa"
L["Hides Blizzard's focus frame. Your focus and Target Lock are kept."] =
  "Oculta o quadro de foco da Blizzard. Seu foco e a trava de alvo são mantidos."

-- UI/Editors/TargetLockMarkerEditor.lua, Target Lock Marker option
L["Target Lock Marker"] = "Marcador de trava de alvo"
L["Marker Position"] = "Posição do marcador"
L["Drag the marker to where you want it to show on your locked target's nameplate."] =
  "Arraste o marcador até onde quer que ele apareça na placa de identificação do seu alvo travado."
L["Locked Target"] = "Alvo travado"
L["X: %d   Y: %d"] = "X: %d   Y: %d"
