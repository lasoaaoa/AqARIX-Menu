--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local PathfindingService = game:GetService("PathfindingService");
local TweenService = game:GetService("TweenService");
local player = Players.LocalPlayer;
local COLORS = {bg=Color3.fromRGB(31, 32, 38),panel=Color3.fromRGB(43, 44, 51),row=Color3.fromRGB(50, 51, 59),accent=Color3.fromRGB(151, 177, 255),text=Color3.fromRGB(237, 238, 243),muted=Color3.fromRGB(148, 151, 163)};
local LOCALES = {en={title="AqARIX MENU | THE SURVIVAL GAME",langButton="EN",visuals="Visuals",wallhack="Wallhack",wallhackDesc="Local highlight of players through objects",hitboxDisplay="Hitbox display",hitboxDisplayDesc="Local display of character parts",chams="Chams",chamsDesc="Local fill of player models",outline="Outline",outlineDesc="Local outline of characters",fullbright="Fullbright",fullbrightDesc="Increased brightness only on your screen",playerNames="Player names",playerNamesDesc="Names above characters",oreEsp="Ore ESP",oreEspDesc="Ores from Workspace.worldresources: highlight and name",combat="Combat",spinAura="Spin Aura",spinAuraDesc="Local orbit and activation of the equipped tool",showRadius="Show radius",showRadiusDesc="Show or hide the white radius line",liftHeight="Lift height",liftHeightDesc="Orbit height above the target (studs)",orbitRadius="Orbit radius",orbitRadiusDesc="Rotation radius (studs)",orbitSpeed="Orbit speed",orbitSpeedDesc="Movement speed (studs/sec, 16–40)",hitboxExpander="Hitbox Expander",hitboxExpanderDesc="Locally enlarges enemy hitboxes (client-side only)",hitboxScale="Hitbox scale",hitboxScaleDesc="Multiplier for enemy part sizes (1–5)",aimFov="Aim FOV",aimFovDesc="Rotates the camera toward the nearest player inside the FOV",aimFovSmoothing="Aim smoothing",aimFovSmoothingDesc="0 = instant snap, higher = softer turn",targetDisplay="Target display",targetDisplayDesc="Show a billboard and highlight over the current target",showFov="Show FOV",showFovDesc="Display the FOV circle indicator",fovSize="FOV size",fovSizeDesc="Circle diameter in pixels",binds="Key Binds",bindSpinAura="Bind: Spin Aura",bindSpinAuraDesc="Click, then press a side mouse button or a key",bindAimFov="Bind: Aim FOV",bindAimFovDesc="Click, then press a side mouse button or a key",bindNone="None",bindListening="Press a key...",bindMouseLeftRight="Left/Right mouse not allowed",bindsClearHint="Delete key clears bind (or all binds when not listening)",misc="Misc",walkSpeed="WalkSpeed",walkSpeedDesc="Local speed (16–40)",infiniteJump="Infinite jump",infiniteJumpDesc="Repeat jump in mid-air",noFallDamage="NoFallDamage",noFallDamageDesc="Disables fall damage",jesus="Jesus",jesusDesc="Invisible platform: surface at Y = 15",noBoulders="No Boulders",noBouldersDesc="Disables boulders",noAncientGate="No Ancient Gate",noAncientGateDesc="Disables the gate during the titan fight",noJungleSpikes="No jungle spikes",noJungleSpikesDesc="Will be added separately",exploits="Exploits",fly="Fly",flyDesc="Local control: WASD, Space, Ctrl",flySpeed="Fly speed",flySpeedDesc="Flight speed (1–40)",noclip="Noclip",noclipDesc="Locally disables character part collisions",autoFarm="Auto Farm",statusStopped="Status: stopped",autoFarmRow="Auto Farm",autoFarmRowDesc="Start/stop automatic ore mining",start="Start",stop="Stop",routeEsp="Route and ESP",routeEspDesc="Show route points and target highlight",on="On",off="Off",oresToMine="Ores to mine (target above Y=20)",statusBuildingRoute="Status: building route",statusGoingTo="Going to: %s",statusMining="Mining: %s",statusNoOre="No selected ore above Y=20 (or temporarily ignored)",statusRouteNotCompleted="Route not completed; retrying search from current point",statusBuildingDirect="Building direct route to %s (%d/2)",statusNoDirectPath="No direct path found: %s",statusFailedPath="Failed to build path to: %s",statusBuildingAnchor="Building path to the first anchor point",statusWalkingPoints="Walking through points %d/%d",statusExitBuilding="Iron mined; building path to exit",statusExiting="Exiting through points %d/%d",statusExitNotCompleted="Exit path not completed; continuing from current point",statusCharNotReady="Character not ready",statusNoTool="No first-slot tool found",statusEquipFailed="Failed to equip tool",statusToolError="Tool activation error",target="Target: %s"},ru={title="AqARIX MENU | THE SURVIVAL GAME",langButton="RU",visuals="Визуал",wallhack="Wallhack",wallhackDesc="Локальная подсветка игроков сквозь объекты",hitboxDisplay="Hitbox display",hitboxDisplayDesc="Локальное отображение частей персонажей",chams="Chams",chamsDesc="Локальная заливка моделей игроков",outline="Outline",outlineDesc="Локальная обводка персонажей",fullbright="Fullbright",fullbrightDesc="Повышенная яркость только на твоём экране",playerNames="Player names",playerNamesDesc="Имена над персонажами",oreEsp="Ore ESP",oreEspDesc="Руды из Workspace.worldresources: подсветка и название",combat="Бой",spinAura="Spin Aura",spinAuraDesc="Локальная орбита и активация экипированного инструмента",showRadius="Show radius",showRadiusDesc="Показывать или скрывать белую линию радиуса",liftHeight="Lift height",liftHeightDesc="Высота орбиты над целью (studs)",orbitRadius="Orbit radius",orbitRadiusDesc="Радиус вращения (studs)",orbitSpeed="Orbit speed",orbitSpeedDesc="Скорость движения (studs/sec, 16–40)",hitboxExpander="Hitbox Expander",hitboxExpanderDesc="Локально увеличивает хитбоксы врагов (только клиент)",hitboxScale="Масштаб хитбоксов",hitboxScaleDesc="Множитель размеров частей врагов (1–5)",aimFov="Aim FOV",aimFovDesc="Поворачивает камеру к ближайшему игроку внутри FOV",aimFovSmoothing="Плавность наведения",aimFovSmoothingDesc="0 = мгновенный снап, больше = мягче поворот",targetDisplay="Отображение цели",targetDisplayDesc="Показывать табличку и подсветку над текущей целью",showFov="Показывать FOV",showFovDesc="Отображать круг-индикатор FOV",fovSize="Размер FOV",fovSizeDesc="Диаметр круга в пикселях",binds="Бинды",bindSpinAura="Бинд: Spin Aura",bindSpinAuraDesc="Нажми, затем нажми боковую кнопку мыши или клавишу",bindAimFov="Бинд: Aim FOV",bindAimFovDesc="Нажми, затем нажми боковую кнопку мыши или клавишу",bindNone="Нет",bindListening="Нажми клавишу...",bindMouseLeftRight="ЛКМ/ПКМ нельзя",bindsClearHint="Delete очищает бинд (или все бинды, если не слушаешь)",misc="Разное",walkSpeed="WalkSpeed",walkSpeedDesc="Локальная скорость (16–40)",infiniteJump="Infinite jump",infiniteJumpDesc="Повторный прыжок в воздухе",noFallDamage="NoFallDamage",noFallDamageDesc="Отключает урон при падении",jesus="Jesus",jesusDesc="Невидимая платформа: поверхность на Y = 15",noBoulders="No Boulders",noBouldersDesc="Отключает валуны",noAncientGate="No Ancient Gate",noAncientGateDesc="Отключает ворота при битве с титаном",noJungleSpikes="No jungle spikes",noJungleSpikesDesc="Добавим отдельно",exploits="Эксплойты",fly="Fly",flyDesc="Локальное управление: WASD, Space, Ctrl",flySpeed="Fly speed",flySpeedDesc="Скорость полёта (1–40)",noclip="Noclip",noclipDesc="Локально отключает столкновения частей персонажа",autoFarm="Автофарм",statusStopped="Статус: остановлен",autoFarmRow="Автофарм",autoFarmRowDesc="Запуск/остановка автоматической добычи руды",start="Запустить",stop="Остановить",routeEsp="Маршрут и ESP",routeEspDesc="Показывать точки маршрута и подсветку цели",on="Вкл",off="Выкл",oresToMine="Руды для добычи (цель выше Y=20)",statusBuildingRoute="Статус: строю маршрут",statusGoingTo="Иду к: %s",statusMining="Добываю: %s",statusNoOre="Нет выбранной руды выше Y=20 (или она временно игнорируется)",statusRouteNotCompleted="Маршрут не завершён; повторяю поиск от текущей точки",statusBuildingDirect="Строю прямой маршрут к %s (%d/2)",statusNoDirectPath="Прямой путь не найден: %s",statusFailedPath="Не удалось построить путь к: %s",statusBuildingAnchor="Строю путь к первой опорной точке",statusWalkingPoints="Иду по точкам %d/%d",statusExitBuilding="Железо добыто; строю путь к выходу",statusExiting="Выхожу по точкам %d/%d",statusExitNotCompleted="Путь к выходу не завершён; продолжу с текущей точки",statusCharNotReady="Персонаж не готов",statusNoTool="Не найден инструмент первого слота",statusEquipFailed="Не удалось экипировать инструмент",statusToolError="Ошибка активации инструмента",target="Цель: %s"}};
local currentLang = "en";
local L = LOCALES[currentLang];
local translatable = {};
local function T(key, ...)
	local FlatIdent_95CAC = 0;
	local text;
	while true do
		if (FlatIdent_95CAC == 1) then
			return text;
		end
		if (FlatIdent_95CAC == 0) then
			text = L[key] or key;
			if (select("#", ...) > 0) then
				return string.format(text, ...);
			end
			FlatIdent_95CAC = 1;
		end
	end
end
local function registerText(obj, key)
	local FlatIdent_8D327 = 0;
	while true do
		if (FlatIdent_8D327 == 0) then
			table.insert(translatable, {obj=obj,key=key});
			return obj;
		end
	end
end
local gui = Instance.new("ScreenGui");
gui.Name = "HackerMenu";
gui.ResetOnSpawn = false;
gui.IgnoreGuiInset = true;
gui.Parent = player:WaitForChild("PlayerGui");
local function corner(parent, radius)
	local FlatIdent_24A02 = 0;
	local c;
	while true do
		if (FlatIdent_24A02 == 1) then
			c.Parent = parent;
			break;
		end
		if (FlatIdent_24A02 == 0) then
			c = Instance.new("UICorner");
			c.CornerRadius = UDim.new(0, radius or 8);
			FlatIdent_24A02 = 1;
		end
	end
end
local function label(parent, text, size, color, font)
	local FlatIdent_89ECE = 0;
	local l;
	while true do
		if (FlatIdent_89ECE == 1) then
			l.Text = text;
			l.TextColor3 = color or COLORS.text;
			FlatIdent_89ECE = 2;
		end
		if (FlatIdent_89ECE == 0) then
			l = Instance.new("TextLabel");
			l.BackgroundTransparency = 1;
			FlatIdent_89ECE = 1;
		end
		if (FlatIdent_89ECE == 4) then
			return l;
		end
		if (FlatIdent_89ECE == 2) then
			l.TextSize = size or 14;
			l.Font = font or Enum.Font.Gotham;
			FlatIdent_89ECE = 3;
		end
		if (FlatIdent_89ECE == 3) then
			l.TextXAlignment = Enum.TextXAlignment.Left;
			l.Parent = parent;
			FlatIdent_89ECE = 4;
		end
	end
end
local window = Instance.new("Frame");
window.Name = "Window";
window.Size = UDim2.fromOffset(760, 500);
window.Position = UDim2.new(0.5, -380, 0.5, -250);
window.BackgroundColor3 = COLORS.bg;
window.Parent = gui;
corner(window, 14);
local top = Instance.new("Frame");
top.Size = UDim2.new(1, 0, 0, 54);
top.BackgroundColor3 = COLORS.panel;
top.Parent = window;
corner(top, 14);
local title = label(top, T("title"), 15, COLORS.text, Enum.Font.GothamBold);
title.Position = UDim2.fromOffset(18, 0);
title.Size = UDim2.new(1, -180, 1, 0);
registerText(title, "title");
local langButton = Instance.new("TextButton");
langButton.Size = UDim2.fromOffset(50, 30);
langButton.Position = UDim2.new(1, -104, 0, 12);
langButton.BackgroundColor3 = COLORS.row;
langButton.Text = L.langButton;
langButton.TextSize = 12;
langButton.Font = Enum.Font.GothamBold;
langButton.TextColor3 = COLORS.text;
langButton.Parent = top;
corner(langButton, 7);
local function retranslateAll()
	local FlatIdent_31A5A = 0;
	while true do
		if (FlatIdent_31A5A == 1) then
			if bindBindLabels then
				for _, entry in ipairs(bindBindLabels) do
					if (entry.label and entry.label.Parent) then
						local FlatIdent_31905 = 0;
						local bind;
						while true do
							if (0 == FlatIdent_31905) then
								bind = getBind(entry.action);
								entry.label.Text = (bind and bind.display) or T("bindNone");
								break;
							end
						end
					end
				end
			end
			break;
		end
		if (FlatIdent_31A5A == 0) then
			for _, entry in ipairs(translatable) do
				if (entry.obj and entry.obj.Parent) then
					entry.obj.Text = T(entry.key);
				end
			end
			if (farmStatusLabel and farmStatusLabel.Parent) then
				farmStatusLabel.Text = T(farmStatusTextKey, table.unpack(farmStatusTextArgs));
			end
			FlatIdent_31A5A = 1;
		end
	end
end
local function setLanguage(lang)
	local FlatIdent_51F42 = 0;
	while true do
		if (FlatIdent_51F42 == 1) then
			L = LOCALES[lang];
			langButton.Text = L.langButton;
			FlatIdent_51F42 = 2;
		end
		if (FlatIdent_51F42 == 2) then
			retranslateAll();
			if startButton then
				startButton.Text = (farmRunning and T("stop")) or T("start");
			end
			FlatIdent_51F42 = 3;
		end
		if (FlatIdent_51F42 == 3) then
			if routeButton then
				routeButton.Text = (farmShowRoute and T("on")) or T("off");
			end
			for tabName, button in pairs(tabButtons) do
				button.Text = T(tabName);
			end
			break;
		end
		if (FlatIdent_51F42 == 0) then
			if not LOCALES[lang] then
				return;
			end
			currentLang = lang;
			FlatIdent_51F42 = 1;
		end
	end
end
langButton.MouseButton1Click:Connect(function()
	setLanguage(((currentLang == "en") and "ru") or "en");
end);
local close = Instance.new("TextButton");
close.Size = UDim2.fromOffset(34, 34);
close.Position = UDim2.new(1, -46, 0, 10);
close.BackgroundColor3 = COLORS.row;
close.Text = "×";
close.TextSize = 22;
close.TextColor3 = COLORS.text;
close.Font = Enum.Font.Gotham;
close.Parent = top;
corner(close, 8);
close.MouseButton1Click:Connect(function()
	gui.Enabled = false;
end);
local dragging, dragStart, startPos;
top.InputBegan:Connect(function(input)
	if ((input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.Touch)) then
		local FlatIdent_40CF = 0;
		while true do
			if (FlatIdent_40CF == 0) then
				dragging = true;
				dragStart = input.Position;
				FlatIdent_40CF = 1;
			end
			if (FlatIdent_40CF == 1) then
				startPos = window.Position;
				input.Changed:Connect(function()
					if (input.UserInputState == Enum.UserInputState.End) then
						dragging = false;
					end
				end);
				break;
			end
		end
	end
end);
UserInputService.InputChanged:Connect(function(input)
	if (dragging and ((input.UserInputType == Enum.UserInputType.MouseMovement) or (input.UserInputType == Enum.UserInputType.Touch))) then
		local delta = input.Position - dragStart;
		window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y);
	end
end);
local sidebar = Instance.new("Frame");
sidebar.Position = UDim2.fromOffset(12, 66);
sidebar.Size = UDim2.new(0, 150, 1, -78);
sidebar.BackgroundColor3 = COLORS.panel;
sidebar.Parent = window;
corner(sidebar, 10);
local tabList = Instance.new("UIListLayout");
tabList.Padding = UDim.new(0, 6);
tabList.SortOrder = Enum.SortOrder.LayoutOrder;
tabList.Parent = sidebar;
local tabPad = Instance.new("UIPadding");
tabPad.PaddingTop = UDim.new(0, 10);
tabPad.PaddingLeft = UDim.new(0, 9);
tabPad.PaddingRight = UDim.new(0, 9);
tabPad.Parent = sidebar;
local content = Instance.new("Frame");
content.Position = UDim2.fromOffset(174, 66);
content.Size = UDim2.new(1, -186, 1, -78);
content.BackgroundColor3 = COLORS.panel;
content.Parent = window;
corner(content, 10);
local pages, tabButtons = {}, {};
local function showPage(name)
	for pageName, page in pairs(pages) do
		page.Visible = pageName == name;
	end
	for tabName, button in pairs(tabButtons) do
		local FlatIdent_79536 = 0;
		local selected;
		while true do
			if (FlatIdent_79536 == 0) then
				selected = tabName == name;
				button.BackgroundColor3 = (selected and COLORS.accent) or COLORS.row;
				FlatIdent_79536 = 1;
			end
			if (FlatIdent_79536 == 1) then
				button.TextColor3 = (selected and Color3.fromRGB(25, 28, 38)) or COLORS.text;
				break;
			end
		end
	end
end
local function createPage(key, order)
	local FlatIdent_6A83E = 0;
	local button;
	local page;
	local list;
	local padding;
	while true do
		if (FlatIdent_6A83E == 5) then
			pages[key] = page;
			tabButtons[key] = button;
			button.MouseButton1Click:Connect(function()
				showPage(key);
			end);
			return page;
		end
		if (FlatIdent_6A83E == 3) then
			page.ScrollBarImageColor3 = COLORS.muted;
			page.AutomaticCanvasSize = Enum.AutomaticSize.Y;
			page.CanvasSize = UDim2.new();
			page.Visible = false;
			page.Parent = content;
			list = Instance.new("UIListLayout");
			FlatIdent_6A83E = 4;
		end
		if (FlatIdent_6A83E == 0) then
			button = Instance.new("TextButton");
			button.LayoutOrder = order;
			button.Size = UDim2.new(1, 0, 0, 40);
			button.BackgroundColor3 = COLORS.row;
			button.Text = T(key);
			button.TextColor3 = COLORS.text;
			FlatIdent_6A83E = 1;
		end
		if (FlatIdent_6A83E == 1) then
			button.TextSize = 14;
			button.Font = Enum.Font.GothamSemibold;
			button.Parent = sidebar;
			corner(button, 8);
			registerText(button, key);
			page = Instance.new("ScrollingFrame");
			FlatIdent_6A83E = 2;
		end
		if (FlatIdent_6A83E == 2) then
			page.Name = key;
			page.Size = UDim2.new(1, -16, 1, -16);
			page.Position = UDim2.fromOffset(8, 8);
			page.BackgroundTransparency = 1;
			page.BorderSizePixel = 0;
			page.ScrollBarThickness = 4;
			FlatIdent_6A83E = 3;
		end
		if (FlatIdent_6A83E == 4) then
			list.Padding = UDim.new(0, 8);
			list.SortOrder = Enum.SortOrder.LayoutOrder;
			list.Parent = page;
			padding = Instance.new("UIPadding");
			padding.PaddingBottom = UDim.new(0, 6);
			padding.Parent = page;
			FlatIdent_6A83E = 5;
		end
	end
end
local function makeRow(page, titleKey, subtitleKey, height)
	local FlatIdent_8BF78 = 0;
	local row;
	local nameLabel;
	while true do
		if (FlatIdent_8BF78 == 0) then
			row = Instance.new("Frame");
			row.Size = UDim2.new(1, -4, 0, height or (subtitleKey and 58) or 48);
			row.BackgroundColor3 = COLORS.row;
			row.Parent = page;
			FlatIdent_8BF78 = 1;
		end
		if (FlatIdent_8BF78 == 2) then
			nameLabel.TextYAlignment = (subtitleKey and Enum.TextYAlignment.Top) or Enum.TextYAlignment.Center;
			registerText(nameLabel, titleKey);
			if subtitleKey then
				local FlatIdent_9622C = 0;
				local detail;
				while true do
					if (FlatIdent_9622C == 1) then
						detail.Size = UDim2.new(1, -200, 0, 17);
						registerText(detail, subtitleKey);
						break;
					end
					if (FlatIdent_9622C == 0) then
						detail = label(row, T(subtitleKey), 11, COLORS.muted);
						detail.Position = UDim2.fromOffset(12, 31);
						FlatIdent_9622C = 1;
					end
				end
			end
			return row;
		end
		if (FlatIdent_8BF78 == 1) then
			corner(row, 8);
			nameLabel = label(row, T(titleKey), 14, COLORS.text, Enum.Font.GothamSemibold);
			nameLabel.Position = UDim2.fromOffset(12, (subtitleKey and 7) or 0);
			nameLabel.Size = UDim2.new(1, -200, 0, (subtitleKey and 22) or 48);
			FlatIdent_8BF78 = 2;
		end
	end
end
local function addInfo(page, nameKey, descKey)
	makeRow(page, nameKey, descKey);
end
local visualState = {wallhack=false,hitboxes=false,chams=false,outline=false,names=false};
local playerVisuals = {};
local function clearPlayerVisuals(target)
	local FlatIdent_75B50 = 0;
	local data;
	while true do
		if (FlatIdent_75B50 == 1) then
			if data.highlight then
				data.highlight:Destroy();
			end
			if data.billboard then
				data.billboard:Destroy();
			end
			FlatIdent_75B50 = 2;
		end
		if (FlatIdent_75B50 == 2) then
			if data.boxes then
				for _, item in ipairs(data.boxes) do
					item:Destroy();
				end
			end
			playerVisuals[target] = nil;
			break;
		end
		if (FlatIdent_75B50 == 0) then
			data = playerVisuals[target];
			if not data then
				return;
			end
			FlatIdent_75B50 = 1;
		end
	end
end
local function refreshPlayerVisuals(target)
	if (target == player) then
		return;
	end
	clearPlayerVisuals(target);
	local character = target.Character;
	if not character then
		return;
	end
	local active = visualState.wallhack or visualState.chams or visualState.outline or visualState.hitboxes or visualState.names;
	if not active then
		return;
	end
	local data = {boxes={}};
	playerVisuals[target] = data;
	if (visualState.wallhack or visualState.chams or visualState.outline) then
		local FlatIdent_61EE = 0;
		local h;
		while true do
			if (0 == FlatIdent_61EE) then
				h = Instance.new("Highlight");
				h.Name = "LocalPlayerHighlight";
				FlatIdent_61EE = 1;
			end
			if (1 == FlatIdent_61EE) then
				h.Adornee = character;
				h.DepthMode = (visualState.wallhack and Enum.HighlightDepthMode.AlwaysOnTop) or Enum.HighlightDepthMode.Occluded;
				FlatIdent_61EE = 2;
			end
			if (FlatIdent_61EE == 4) then
				h.Parent = workspace;
				data.highlight = h;
				break;
			end
			if (FlatIdent_61EE == 3) then
				h.FillTransparency = (visualState.chams and 0.45) or 1;
				h.OutlineTransparency = (visualState.outline and 0) or 1;
				FlatIdent_61EE = 4;
			end
			if (FlatIdent_61EE == 2) then
				h.FillColor = COLORS.accent;
				h.OutlineColor = Color3.fromRGB(255, 255, 255);
				FlatIdent_61EE = 3;
			end
		end
	end
	if visualState.hitboxes then
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				local FlatIdent_206F8 = 0;
				local box;
				while true do
					if (FlatIdent_206F8 == 4) then
						box.Parent = part;
						table.insert(data.boxes, box);
						break;
					end
					if (FlatIdent_206F8 == 3) then
						box.AlwaysOnTop = true;
						box.ZIndex = 5;
						FlatIdent_206F8 = 4;
					end
					if (2 == FlatIdent_206F8) then
						box.Color3 = COLORS.accent;
						box.Transparency = 0.72;
						FlatIdent_206F8 = 3;
					end
					if (FlatIdent_206F8 == 1) then
						box.Adornee = part;
						box.Size = part.Size * 1.04;
						FlatIdent_206F8 = 2;
					end
					if (0 == FlatIdent_206F8) then
						box = Instance.new("BoxHandleAdornment");
						box.Name = "LocalHitboxDisplay";
						FlatIdent_206F8 = 1;
					end
				end
			end
		end
	end
	if visualState.names then
		local FlatIdent_6A091 = 0;
		local head;
		while true do
			if (FlatIdent_6A091 == 0) then
				head = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart");
				if head then
					local FlatIdent_882F4 = 0;
					local billboard;
					local nameTag;
					while true do
						if (FlatIdent_882F4 == 3) then
							nameTag.TextXAlignment = Enum.TextXAlignment.Center;
							data.billboard = billboard;
							break;
						end
						if (FlatIdent_882F4 == 2) then
							billboard.Parent = gui;
							nameTag = label(billboard, target.DisplayName, 12, Color3.new(1, 1, 1), Enum.Font.GothamSemibold);
							nameTag.Size = UDim2.fromScale(1, 1);
							FlatIdent_882F4 = 3;
						end
						if (FlatIdent_882F4 == 0) then
							billboard = Instance.new("BillboardGui");
							billboard.Name = "LocalPlayerName";
							billboard.Adornee = head;
							FlatIdent_882F4 = 1;
						end
						if (FlatIdent_882F4 == 1) then
							billboard.Size = UDim2.fromOffset(150, 24);
							billboard.StudsOffset = Vector3.new(0, 2.8, 0);
							billboard.AlwaysOnTop = true;
							FlatIdent_882F4 = 2;
						end
					end
				end
				break;
			end
		end
	end
end
local function refreshAllPlayers()
	for _, target in ipairs(Players:GetPlayers()) do
		refreshPlayerVisuals(target);
	end
end
local function setupPlayer(target)
	local FlatIdent_21449 = 0;
	while true do
		if (FlatIdent_21449 == 0) then
			if (target == player) then
				return;
			end
			target.CharacterAdded:Connect(function()
				task.wait(0.5);
				refreshPlayerVisuals(target);
			end);
			FlatIdent_21449 = 1;
		end
		if (FlatIdent_21449 == 1) then
			refreshPlayerVisuals(target);
			break;
		end
	end
end
for _, target in ipairs(Players:GetPlayers()) do
	setupPlayer(target);
end
Players.PlayerAdded:Connect(setupPlayer);
Players.PlayerRemoving:Connect(clearPlayerVisuals);
local fullbright = false;
local originalLighting;
local fullbrightConnections = {};
local applyingFullbright = false;
local fullbrightValues = {Brightness=1,ClockTime=12,FogEnd=786543,GlobalShadows=false,Ambient=Color3.fromRGB(178, 178, 178)};
local function applyFullbrightValues()
	local FlatIdent_4508F = 0;
	while true do
		if (FlatIdent_4508F == 1) then
			applyingFullbright = false;
			break;
		end
		if (FlatIdent_4508F == 0) then
			applyingFullbright = true;
			for property, value in pairs(fullbrightValues) do
				Lighting[property] = value;
			end
			FlatIdent_4508F = 1;
		end
	end
end
local function setFullbright(enabled)
	local FlatIdent_1013A = 0;
	while true do
		if (0 == FlatIdent_1013A) then
			enabled = enabled == true;
			if (fullbright == enabled) then
				return;
			end
			FlatIdent_1013A = 1;
		end
		if (FlatIdent_1013A == 1) then
			fullbright = enabled;
			if enabled then
				local FlatIdent_70B9A = 0;
				while true do
					if (FlatIdent_70B9A == 0) then
						originalLighting = {};
						for property in pairs(fullbrightValues) do
							local FlatIdent_81225 = 0;
							local propertyName;
							while true do
								if (FlatIdent_81225 == 1) then
									table.insert(fullbrightConnections, Lighting:GetPropertyChangedSignal(propertyName):Connect(function()
										if (fullbright and not applyingFullbright and (Lighting[propertyName] ~= fullbrightValues[propertyName])) then
											local FlatIdent_6679B = 0;
											while true do
												if (FlatIdent_6679B == 0) then
													originalLighting[propertyName] = Lighting[propertyName];
													applyFullbrightValues();
													break;
												end
											end
										end
									end));
									break;
								end
								if (FlatIdent_81225 == 0) then
									propertyName = property;
									originalLighting[propertyName] = Lighting[propertyName];
									FlatIdent_81225 = 1;
								end
							end
						end
						FlatIdent_70B9A = 1;
					end
					if (FlatIdent_70B9A == 1) then
						applyFullbrightValues();
						break;
					end
				end
			else
				local FlatIdent_63AE4 = 0;
				while true do
					if (1 == FlatIdent_63AE4) then
						if originalLighting then
							local FlatIdent_31ECC = 0;
							while true do
								if (FlatIdent_31ECC == 0) then
									applyingFullbright = true;
									for property, value in pairs(originalLighting) do
										Lighting[property] = value;
									end
									FlatIdent_31ECC = 1;
								end
								if (FlatIdent_31ECC == 1) then
									applyingFullbright = false;
									originalLighting = nil;
									break;
								end
							end
						end
						break;
					end
					if (FlatIdent_63AE4 == 0) then
						for _, connection in ipairs(fullbrightConnections) do
							connection:Disconnect();
						end
						table.clear(fullbrightConnections);
						FlatIdent_63AE4 = 1;
					end
				end
			end
			break;
		end
	end
end
local humanoid, root;
local walkSpeed = 16;
local speedGuard = false;
local nofallEnabled = false;
local nofallLastY;
local function bindCharacter(character)
	humanoid = character:WaitForChild("Humanoid");
	root = character:WaitForChild("HumanoidRootPart");
	nofallLastY = root.Position.Y;
	pcall(function()
		humanoid.PlatformStand = false;
	end);
	humanoid.WalkSpeed = walkSpeed;
	humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
		if (not speedGuard and humanoid and humanoid.Parent and (humanoid.WalkSpeed ~= walkSpeed)) then
			local FlatIdent_69C4C = 0;
			while true do
				if (FlatIdent_69C4C == 0) then
					speedGuard = true;
					humanoid.WalkSpeed = walkSpeed;
					FlatIdent_69C4C = 1;
				end
				if (1 == FlatIdent_69C4C) then
					speedGuard = false;
					break;
				end
			end
		end
	end);
end
local noclipEnabled = false;
local noclipPartSettings = setmetatable({}, {__mode="k"});
local noclipConnection;
local noclipAccumulator = 0;
local function processNoclipPart(part)
	local FlatIdent_8E5B4 = 0;
	local character;
	while true do
		if (FlatIdent_8E5B4 == 2) then
			part.CanCollide = false;
			break;
		end
		if (FlatIdent_8E5B4 == 1) then
			if (not character or not part:IsDescendantOf(character)) then
				return;
			end
			if (noclipPartSettings[part] == nil) then
				noclipPartSettings[part] = part.CanCollide;
			end
			FlatIdent_8E5B4 = 2;
		end
		if (FlatIdent_8E5B4 == 0) then
			if (not noclipEnabled or not part:IsA("BasePart")) then
				return;
			end
			character = player.Character;
			FlatIdent_8E5B4 = 1;
		end
	end
end
local function setNoclip(enabled)
	local FlatIdent_2593F = 0;
	while true do
		if (FlatIdent_2593F == 0) then
			noclipEnabled = enabled == true;
			if noclipConnection then
				local FlatIdent_651C5 = 0;
				while true do
					if (FlatIdent_651C5 == 0) then
						noclipConnection:Disconnect();
						noclipConnection = nil;
						break;
					end
				end
			end
			FlatIdent_2593F = 1;
		end
		if (FlatIdent_2593F == 1) then
			if noclipEnabled then
				local FlatIdent_3CDED = 0;
				local character;
				while true do
					if (0 == FlatIdent_3CDED) then
						character = player.Character;
						if character then
							for _, descendant in ipairs(character:GetDescendants()) do
								processNoclipPart(descendant);
							end
						end
						FlatIdent_3CDED = 1;
					end
					if (FlatIdent_3CDED == 1) then
						noclipConnection = RunService.Heartbeat:Connect(function(deltaTime)
							local FlatIdent_3B868 = 0;
							local currentCharacter;
							while true do
								if (FlatIdent_3B868 == 0) then
									noclipAccumulator += deltaTime
									if (noclipAccumulator < 0.1) then
										return;
									end
									FlatIdent_3B868 = 1;
								end
								if (1 == FlatIdent_3B868) then
									noclipAccumulator = 0;
									currentCharacter = player.Character;
									FlatIdent_3B868 = 2;
								end
								if (FlatIdent_3B868 == 2) then
									if currentCharacter then
										for _, descendant in ipairs(currentCharacter:GetDescendants()) do
											processNoclipPart(descendant);
										end
									end
									break;
								end
							end
						end);
						break;
					end
				end
			else
				local FlatIdent_F26C = 0;
				while true do
					if (FlatIdent_F26C == 0) then
						for part, originalCanCollide in pairs(noclipPartSettings) do
							if part.Parent then
								part.CanCollide = originalCanCollide;
							end
						end
						table.clear(noclipPartSettings);
						break;
					end
				end
			end
			break;
		end
	end
end
player.CharacterAdded:Connect(bindCharacter);
player.CharacterAdded:Connect(function(character)
	if noclipEnabled then
		task.defer(function()
			for _, descendant in ipairs(character:GetDescendants()) do
				processNoclipPart(descendant);
			end
		end);
	end
end);
if player.Character then
	task.spawn(bindCharacter, player.Character);
end
local infiniteJump = false;
UserInputService.JumpRequest:Connect(function()
	if (infiniteJump and humanoid and (humanoid.Health > 0)) then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
	end
end);
local nofallConnection;
local function setNofall(enabled)
	nofallEnabled = enabled == true;
	if nofallConnection then
		local FlatIdent_3ACCC = 0;
		while true do
			if (FlatIdent_3ACCC == 0) then
				nofallConnection:Disconnect();
				nofallConnection = nil;
				break;
			end
		end
	end
	if not nofallEnabled then
		local FlatIdent_77478 = 0;
		while true do
			if (FlatIdent_77478 == 0) then
				if (humanoid and humanoid.Parent) then
					local FlatIdent_7147 = 0;
					while true do
						if (FlatIdent_7147 == 0) then
							pcall(function()
								humanoid.PlatformStand = false;
							end);
							humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
							break;
						end
					end
				end
				return;
			end
		end
	end
	nofallLastY = (root and root.Parent and root.Position.Y) or nil;
	nofallConnection = RunService.Heartbeat:Connect(function()
		local FlatIdent_360E8 = 0;
		local currentY;
		local deltaY;
		while true do
			if (FlatIdent_360E8 == 0) then
				if (not nofallEnabled or not humanoid or not humanoid.Parent or not root or not root.Parent) then
					return;
				end
				currentY = root.Position.Y;
				FlatIdent_360E8 = 1;
			end
			if (FlatIdent_360E8 == 3) then
				if (humanoid.PlatformStand and (math.abs(deltaY) < 0.01)) then
					local FlatIdent_1D164 = 0;
					while true do
						if (0 == FlatIdent_1D164) then
							pcall(function()
								humanoid.PlatformStand = false;
							end);
							humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
							FlatIdent_1D164 = 1;
						end
						if (FlatIdent_1D164 == 1) then
							return;
						end
					end
				end
				if humanoid.PlatformStand then
					local FlatIdent_1E5DB = 0;
					local _;
					local yaw;
					local velocity;
					while true do
						if (FlatIdent_1E5DB == 0) then
							_, yaw = root.CFrame:ToOrientation();
							root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, yaw, 0);
							FlatIdent_1E5DB = 1;
						end
						if (FlatIdent_1E5DB == 1) then
							velocity = root.AssemblyLinearVelocity;
							root.AssemblyLinearVelocity = Vector3.new(0, velocity.Y, 0);
							break;
						end
					end
				end
				break;
			end
			if (FlatIdent_360E8 == 1) then
				if humanoid.SeatPart then
					local FlatIdent_1BA2F = 0;
					while true do
						if (FlatIdent_1BA2F == 0) then
							pcall(function()
								humanoid.PlatformStand = false;
							end);
							nofallLastY = currentY;
							FlatIdent_1BA2F = 1;
						end
						if (1 == FlatIdent_1BA2F) then
							return;
						end
					end
				end
				deltaY = (nofallLastY and (currentY - nofallLastY)) or 0;
				FlatIdent_360E8 = 2;
			end
			if (FlatIdent_360E8 == 2) then
				nofallLastY = currentY;
				if (deltaY < -1) then
					pcall(function()
						humanoid.PlatformStand = true;
					end);
				end
				FlatIdent_360E8 = 3;
			end
		end
	end);
end
local flyEnabled = false;
local flySpeed = 16;
RunService.RenderStepped:Connect(function()
	if (not flyEnabled or not root or not root.Parent or not humanoid) then
		return;
	end
	local camera = workspace.CurrentCamera;
	if not camera then
		return;
	end
	local direction = Vector3.zero;
	local forward = Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z);
	local right = Vector3.new(camera.CFrame.RightVector.X, 0, camera.CFrame.RightVector.Z);
	if (forward.Magnitude > 0) then
		forward = forward.Unit;
	end
	if (right.Magnitude > 0) then
		right = right.Unit;
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then
		direction += forward
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then
		direction -= forward
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then
		direction += right
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then
		direction -= right
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
		direction += Vector3.yAxis
	end
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		direction -= Vector3.yAxis
	end
	humanoid:ChangeState(Enum.HumanoidStateType.Physics);
	root.AssemblyLinearVelocity = ((direction.Magnitude > 0) and (direction.Unit * math.clamp(flySpeed, 1, 40))) or Vector3.zero;
end);
local fovEnabled = false;
local fovSize = 90;
local fovRing = Instance.new("Frame");
fovRing.Name = "FOVIndicator";
fovRing.AnchorPoint = Vector2.new(0.5, 0.5);
fovRing.Position = UDim2.fromScale(0.5, 0.5);
fovRing.Size = UDim2.fromOffset(fovSize, fovSize);
fovRing.BackgroundTransparency = 1;
fovRing.Visible = false;
fovRing.Parent = gui;
corner(fovRing, 100);
local fovStroke = Instance.new("UIStroke");
fovStroke.Color = Color3.new(1, 1, 1);
fovStroke.Thickness = 1;
fovStroke.Parent = fovRing;
local hitboxExpanderEnabled = false;
local hitboxExpanderScale = 2;
local hitboxExpanderData = setmetatable({}, {__mode="k"});
local hitboxExpanderConnections = {};
local function restoreHitboxExpanderForCharacter(character)
	local FlatIdent_622B0 = 0;
	local data;
	while true do
		if (FlatIdent_622B0 == 0) then
			data = hitboxExpanderData[character];
			if not data then
				return;
			end
			FlatIdent_622B0 = 1;
		end
		if (FlatIdent_622B0 == 1) then
			for part, originalSize in pairs(data) do
				if part.Parent then
					part.Size = originalSize;
				end
			end
			hitboxExpanderData[character] = nil;
			break;
		end
	end
end
local function applyHitboxExpanderToCharacter(character)
	local FlatIdent_98327 = 0;
	local data;
	while true do
		if (FlatIdent_98327 == 0) then
			if (not hitboxExpanderEnabled or not character) then
				return;
			end
			data = hitboxExpanderData[character];
			FlatIdent_98327 = 1;
		end
		if (FlatIdent_98327 == 1) then
			if not data then
				local FlatIdent_35AC5 = 0;
				while true do
					if (FlatIdent_35AC5 == 0) then
						data = {};
						hitboxExpanderData[character] = data;
						break;
					end
				end
			end
			for _, part in ipairs(character:GetDescendants()) do
				if part:IsA("BasePart") then
					if (data[part] == nil) then
						data[part] = part.Size;
					end
					local original = data[part];
					part.Size = Vector3.new(original.X * hitboxExpanderScale, original.Y * hitboxExpanderScale, original.Z * hitboxExpanderScale);
				end
			end
			break;
		end
	end
end
local function watchCharacterForHitboxExpander(character)
	local FlatIdent_506A5 = 0;
	local conn;
	while true do
		if (FlatIdent_506A5 == 0) then
			if (not hitboxExpanderEnabled or not character) then
				return;
			end
			applyHitboxExpanderToCharacter(character);
			FlatIdent_506A5 = 1;
		end
		if (FlatIdent_506A5 == 1) then
			conn = character.DescendantAdded:Connect(function(descendant)
				if (hitboxExpanderEnabled and descendant:IsA("BasePart")) then
					task.defer(function()
						if descendant.Parent then
							applyHitboxExpanderToCharacter(character);
						end
					end);
				end
			end);
			table.insert(hitboxExpanderConnections, conn);
			break;
		end
	end
end
local function setHitboxExpander(enabled)
	local FlatIdent_1454F = 0;
	while true do
		if (FlatIdent_1454F == 0) then
			hitboxExpanderEnabled = enabled == true;
			if hitboxExpanderEnabled then
				local FlatIdent_8E29D = 0;
				while true do
					if (1 == FlatIdent_8E29D) then
						for _, target in ipairs(Players:GetPlayers()) do
							if (target ~= player) then
								if target.Character then
									watchCharacterForHitboxExpander(target.Character);
								end
								table.insert(hitboxExpanderConnections, target.CharacterAdded:Connect(function(char)
									task.wait(0.3);
									if hitboxExpanderEnabled then
										watchCharacterForHitboxExpander(char);
									end
								end));
							end
						end
						break;
					end
					if (FlatIdent_8E29D == 0) then
						for _, c in ipairs(hitboxExpanderConnections) do
							c:Disconnect();
						end
						table.clear(hitboxExpanderConnections);
						FlatIdent_8E29D = 1;
					end
				end
			else
				local FlatIdent_11AA1 = 0;
				while true do
					if (1 == FlatIdent_11AA1) then
						for character in pairs(hitboxExpanderData) do
							restoreHitboxExpanderForCharacter(character);
						end
						break;
					end
					if (FlatIdent_11AA1 == 0) then
						for _, c in ipairs(hitboxExpanderConnections) do
							c:Disconnect();
						end
						table.clear(hitboxExpanderConnections);
						FlatIdent_11AA1 = 1;
					end
				end
			end
			break;
		end
	end
end
local function setHitboxExpanderScale(scale)
	local FlatIdent_3501F = 0;
	while true do
		if (0 == FlatIdent_3501F) then
			hitboxExpanderScale = math.clamp(scale, 1, 5);
			if hitboxExpanderEnabled then
				for character in pairs(hitboxExpanderData) do
					local FlatIdent_15F29 = 0;
					local data;
					while true do
						if (FlatIdent_15F29 == 0) then
							data = hitboxExpanderData[character];
							if data then
								for part, originalSize in pairs(data) do
									if part.Parent then
										part.Size = Vector3.new(originalSize.X * hitboxExpanderScale, originalSize.Y * hitboxExpanderScale, originalSize.Z * hitboxExpanderScale);
									end
								end
							end
							break;
						end
					end
				end
			end
			break;
		end
	end
end
local function getNearestTargetInFov()
	local camera = workspace.CurrentCamera;
	if not camera then
		return nil;
	end
	local screenCenter = camera.ViewportSize * 0.5;
	local radius = fovSize * 0.5;
	local bestTarget, bestPart, bestDistance = nil, nil, math.huge;
	for _, target in ipairs(Players:GetPlayers()) do
		if ((target ~= player) and target.Character) then
			local targetHumanoid = target.Character:FindFirstChildOfClass("Humanoid");
			if (targetHumanoid and (targetHumanoid.Health > 0)) then
				local part = target.Character:FindFirstChild("Head") or target.Character:FindFirstChild("HumanoidRootPart");
				if part then
					local FlatIdent_2C980 = 0;
					local screenPos;
					local onScreen;
					while true do
						if (FlatIdent_2C980 == 0) then
							screenPos, onScreen = camera:WorldToViewportPoint(part.Position);
							if onScreen then
								local FlatIdent_58E6A = 0;
								local offset;
								local dist;
								while true do
									if (FlatIdent_58E6A == 1) then
										if ((dist <= radius) and (dist < bestDistance)) then
											local FlatIdent_84ED3 = 0;
											while true do
												if (0 == FlatIdent_84ED3) then
													bestDistance = dist;
													bestTarget = target;
													FlatIdent_84ED3 = 1;
												end
												if (FlatIdent_84ED3 == 1) then
													bestPart = part;
													break;
												end
											end
										end
										break;
									end
									if (FlatIdent_58E6A == 0) then
										offset = Vector2.new(screenPos.X, screenPos.Y) - screenCenter;
										dist = offset.Magnitude;
										FlatIdent_58E6A = 1;
									end
								end
							end
							break;
						end
					end
				end
			end
		end
	end
	return bestTarget, bestPart;
end
local targetDisplayEnabled = false;
local targetDisplayBillboard;
local targetDisplayHighlight;
local targetDisplayLabel;
local targetDisplayTarget;
local function clearTargetDisplay()
	local FlatIdent_7C57C = 0;
	while true do
		if (FlatIdent_7C57C == 1) then
			targetDisplayLabel = nil;
			targetDisplayTarget = nil;
			break;
		end
		if (FlatIdent_7C57C == 0) then
			if targetDisplayBillboard then
				local FlatIdent_74B46 = 0;
				while true do
					if (FlatIdent_74B46 == 0) then
						targetDisplayBillboard:Destroy();
						targetDisplayBillboard = nil;
						break;
					end
				end
			end
			if targetDisplayHighlight then
				local FlatIdent_30B1F = 0;
				while true do
					if (FlatIdent_30B1F == 0) then
						targetDisplayHighlight:Destroy();
						targetDisplayHighlight = nil;
						break;
					end
				end
			end
			FlatIdent_7C57C = 1;
		end
	end
end
local function setTargetDisplay(enabled)
	local FlatIdent_8CB90 = 0;
	while true do
		if (FlatIdent_8CB90 == 0) then
			targetDisplayEnabled = enabled == true;
			if not targetDisplayEnabled then
				clearTargetDisplay();
			end
			break;
		end
	end
end
local function updateTargetDisplay(target, part)
	local FlatIdent_4058F = 0;
	local billboard;
	local frame;
	local fc;
	local txt;
	local hl;
	while true do
		if (FlatIdent_4058F == 4) then
			txt.TextColor3 = Color3.fromRGB(255, 120, 120);
			txt.TextScaled = true;
			txt.Font = Enum.Font.GothamBold;
			txt.Text = "TARGET: " .. target.DisplayName;
			txt.Parent = frame;
			targetDisplayLabel = txt;
			FlatIdent_4058F = 5;
		end
		if (0 == FlatIdent_4058F) then
			if not targetDisplayEnabled then
				return;
			end
			if (not target or not part or not part.Parent) then
				local FlatIdent_12E4E = 0;
				while true do
					if (0 == FlatIdent_12E4E) then
						clearTargetDisplay();
						return;
					end
				end
			end
			if ((targetDisplayTarget == target) and targetDisplayBillboard and targetDisplayBillboard.Parent) then
				local FlatIdent_89126 = 0;
				while true do
					if (FlatIdent_89126 == 1) then
						return;
					end
					if (FlatIdent_89126 == 0) then
						if (targetDisplayBillboard.Adornee ~= part) then
							targetDisplayBillboard.Adornee = part;
						end
						if (targetDisplayHighlight and (targetDisplayHighlight.Adornee ~= target.Character)) then
							targetDisplayHighlight.Adornee = target.Character;
						end
						FlatIdent_89126 = 1;
					end
				end
			end
			clearTargetDisplay();
			targetDisplayTarget = target;
			billboard = Instance.new("BillboardGui");
			FlatIdent_4058F = 1;
		end
		if (FlatIdent_4058F == 2) then
			targetDisplayBillboard = billboard;
			frame = Instance.new("Frame");
			frame.Size = UDim2.fromScale(1, 1);
			frame.BackgroundColor3 = Color3.fromRGB(24, 30, 38);
			frame.BackgroundTransparency = 0.15;
			frame.Parent = billboard;
			FlatIdent_4058F = 3;
		end
		if (FlatIdent_4058F == 5) then
			hl = Instance.new("Highlight");
			hl.Name = "LocalTargetHighlight";
			hl.Adornee = target.Character;
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
			hl.FillColor = Color3.fromRGB(255, 80, 80);
			hl.OutlineColor = Color3.fromRGB(255, 255, 255);
			FlatIdent_4058F = 6;
		end
		if (FlatIdent_4058F == 3) then
			fc = Instance.new("UICorner");
			fc.CornerRadius = UDim.new(0, 7);
			fc.Parent = frame;
			txt = Instance.new("TextLabel");
			txt.Size = UDim2.fromScale(1, 1);
			txt.BackgroundTransparency = 1;
			FlatIdent_4058F = 4;
		end
		if (FlatIdent_4058F == 1) then
			billboard.Name = "LocalTargetBillboard";
			billboard.Adornee = part;
			billboard.Size = UDim2.fromOffset(200, 40);
			billboard.StudsOffset = Vector3.new(0, 3.2, 0);
			billboard.AlwaysOnTop = true;
			billboard.Parent = gui;
			FlatIdent_4058F = 2;
		end
		if (6 == FlatIdent_4058F) then
			hl.FillTransparency = 0.55;
			hl.OutlineTransparency = 0;
			hl.Parent = workspace;
			targetDisplayHighlight = hl;
			break;
		end
	end
end
local aimFovEnabled = false;
local aimFovConnection;
local aimFovSmoothing = 0;
local function setAimFov(enabled)
	local FlatIdent_2C453 = 0;
	while true do
		if (FlatIdent_2C453 == 1) then
			if aimFovEnabled then
				aimFovConnection = RunService.RenderStepped:Connect(function()
					if not aimFovEnabled then
						return;
					end
					local camera = workspace.CurrentCamera;
					if (not camera or not root or not root.Parent) then
						return;
					end
					local target, targetPart = getNearestTargetInFov();
					updateTargetDisplay(target, targetPart);
					if (target and targetPart) then
						local FlatIdent_8325F = 0;
						local currentCF;
						local desiredCF;
						while true do
							if (FlatIdent_8325F == 1) then
								if (aimFovSmoothing <= 0) then
									camera.CFrame = desiredCF;
								else
									local FlatIdent_6F3E4 = 0;
									local alpha;
									while true do
										if (FlatIdent_6F3E4 == 0) then
											alpha = 1 - (aimFovSmoothing * 0.95);
											camera.CFrame = currentCF:Lerp(desiredCF, alpha);
											break;
										end
									end
								end
								break;
							end
							if (FlatIdent_8325F == 0) then
								currentCF = camera.CFrame;
								desiredCF = CFrame.lookAt(currentCF.Position, targetPart.Position);
								FlatIdent_8325F = 1;
							end
						end
					end
				end);
			else
				clearTargetDisplay();
			end
			break;
		end
		if (FlatIdent_2C453 == 0) then
			aimFovEnabled = enabled == true;
			if aimFovConnection then
				local FlatIdent_92569 = 0;
				while true do
					if (FlatIdent_92569 == 0) then
						aimFovConnection:Disconnect();
						aimFovConnection = nil;
						break;
					end
				end
			end
			FlatIdent_2C453 = 1;
		end
	end
end
local function setAimFovSmoothing(value)
	aimFovSmoothing = math.clamp(value, 0, 1);
end
local spinAuraEnabled = false;
local spinAuraHeight = 6;
local spinAuraRadius = 8;
local spinAuraSpeed = 16;
local spinAuraSegments = {};
local spinAuraAngle = 0;
local spinAuraLastAttack = 0;
local spinAuraRadiusVisible = true;
local spinAuraOrbitTarget;
local spinAuraHumanoid;
local spinAuraOriginalAutoRotate;
local SPIN_AURA_LIFT_SPEED = 16;
local function clearSpinAuraRing()
	local FlatIdent_95405 = 0;
	while true do
		if (FlatIdent_95405 == 0) then
			for _, segment in ipairs(spinAuraSegments) do
				segment:Destroy();
			end
			table.clear(spinAuraSegments);
			break;
		end
	end
end
local function createSpinAuraRing()
	local FlatIdent_8BF78 = 0;
	while true do
		if (0 == FlatIdent_8BF78) then
			clearSpinAuraRing();
			for index = 1, 32 do
				local FlatIdent_1E844 = 0;
				local segment;
				while true do
					if (FlatIdent_1E844 == 3) then
						segment.Parent = workspace;
						spinAuraSegments[index] = segment;
						break;
					end
					if (FlatIdent_1E844 == 0) then
						segment = Instance.new("Part");
						segment.Name = "SpinAuraRadiusIndicator";
						segment.Anchored = true;
						FlatIdent_1E844 = 1;
					end
					if (FlatIdent_1E844 == 2) then
						segment.Material = Enum.Material.Neon;
						segment.Color = Color3.new(1, 1, 1);
						segment.Size = Vector3.new(0.07, 0.07, 0.8);
						FlatIdent_1E844 = 3;
					end
					if (FlatIdent_1E844 == 1) then
						segment.CanCollide = false;
						segment.CanTouch = false;
						segment.CanQuery = false;
						FlatIdent_1E844 = 2;
					end
				end
			end
			break;
		end
	end
end
local function clearSpinAuraMotion()
	if (spinAuraHumanoid and spinAuraHumanoid.Parent and (spinAuraOriginalAutoRotate ~= nil)) then
		spinAuraHumanoid.AutoRotate = spinAuraOriginalAutoRotate;
	end
	spinAuraHumanoid = nil;
	spinAuraOriginalAutoRotate = nil;
end
local function setSpinAuraRadiusVisible(enabled)
	local FlatIdent_80652 = 0;
	while true do
		if (FlatIdent_80652 == 0) then
			spinAuraRadiusVisible = enabled == true;
			if (spinAuraEnabled and spinAuraRadiusVisible) then
				createSpinAuraRing();
			else
				clearSpinAuraRing();
			end
			break;
		end
	end
end
local function setSpinAura(enabled)
	local FlatIdent_2A1A = 0;
	while true do
		if (0 == FlatIdent_2A1A) then
			spinAuraEnabled = enabled == true;
			if spinAuraEnabled then
				local FlatIdent_62CB4 = 0;
				while true do
					if (FlatIdent_62CB4 == 0) then
						spinAuraLastAttack = 0;
						spinAuraOrbitTarget = nil;
						FlatIdent_62CB4 = 1;
					end
					if (1 == FlatIdent_62CB4) then
						if spinAuraRadiusVisible then
							createSpinAuraRing();
						end
						break;
					end
				end
			else
				local FlatIdent_4E1DE = 0;
				while true do
					if (0 == FlatIdent_4E1DE) then
						clearSpinAuraMotion();
						spinAuraOrbitTarget = nil;
						FlatIdent_4E1DE = 1;
					end
					if (FlatIdent_4E1DE == 1) then
						clearSpinAuraRing();
						if (humanoid and humanoid.Parent) then
							pcall(function()
								humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
							end);
						end
						break;
					end
				end
			end
			break;
		end
	end
end
RunService.Heartbeat:Connect(function(deltaTime)
	if not spinAuraEnabled then
		return;
	end
	local targetRoot;
	local nearestDistance = math.huge;
	if (root and root.Parent) then
		for _, target in ipairs(Players:GetPlayers()) do
			if ((target ~= player) and target.Character) then
				local FlatIdent_33F65 = 0;
				local targetHumanoid;
				local targetPart;
				while true do
					if (FlatIdent_33F65 == 0) then
						targetHumanoid = target.Character:FindFirstChildOfClass("Humanoid");
						targetPart = target.Character:FindFirstChild("HumanoidRootPart");
						FlatIdent_33F65 = 1;
					end
					if (FlatIdent_33F65 == 1) then
						if (targetHumanoid and (targetHumanoid.Health > 0) and targetPart) then
							local FlatIdent_69486 = 0;
							local distance;
							while true do
								if (FlatIdent_69486 == 0) then
									distance = (targetPart.Position - root.Position).Magnitude;
									if ((distance <= 60) and (distance < nearestDistance)) then
										nearestDistance = distance;
										targetRoot = targetPart;
									end
									break;
								end
							end
						end
						break;
					end
				end
			end
		end
	end
	if (root and root.Parent and humanoid and humanoid.Parent and targetRoot) then
		local FlatIdent_185A5 = 0;
		local desiredY;
		local yDelta;
		local yStep;
		local nextY;
		local nextPosition;
		local now;
		while true do
			if (FlatIdent_185A5 == 2) then
				spinAuraAngle = (spinAuraAngle + ((spinAuraSpeed / spinAuraRadius) * deltaTime)) % (2 * math.pi);
				nextPosition = Vector3.new(targetRoot.Position.X + (math.cos(spinAuraAngle) * spinAuraRadius), nextY, targetRoot.Position.Z + (math.sin(spinAuraAngle) * spinAuraRadius));
				root.CFrame = CFrame.lookAt(nextPosition, targetRoot.Position);
				root.AssemblyLinearVelocity = Vector3.zero;
				FlatIdent_185A5 = 3;
			end
			if (FlatIdent_185A5 == 3) then
				now = os.clock();
				if ((now - spinAuraLastAttack) >= 0.45) then
					local FlatIdent_2F3FA = 0;
					local character;
					local tool;
					while true do
						if (FlatIdent_2F3FA == 0) then
							character = player.Character;
							tool = character and character:FindFirstChildOfClass("Tool");
							FlatIdent_2F3FA = 1;
						end
						if (1 == FlatIdent_2F3FA) then
							if tool then
								spinAuraLastAttack = now;
								pcall(function()
									tool:Activate();
								end);
							end
							break;
						end
					end
				end
				break;
			end
			if (FlatIdent_185A5 == 0) then
				if (spinAuraHumanoid ~= humanoid) then
					local FlatIdent_904EC = 0;
					while true do
						if (FlatIdent_904EC == 1) then
							spinAuraOriginalAutoRotate = humanoid.AutoRotate;
							break;
						end
						if (0 == FlatIdent_904EC) then
							clearSpinAuraMotion();
							spinAuraHumanoid = humanoid;
							FlatIdent_904EC = 1;
						end
					end
				end
				humanoid.AutoRotate = false;
				if (humanoid:GetState() ~= Enum.HumanoidStateType.Physics) then
					humanoid:ChangeState(Enum.HumanoidStateType.Physics);
				end
				if (spinAuraOrbitTarget ~= targetRoot) then
					local FlatIdent_6D8EC = 0;
					local relative;
					while true do
						if (FlatIdent_6D8EC == 1) then
							if (Vector3.new(relative.X, 0, relative.Z).Magnitude > 0.01) then
								spinAuraAngle = math.atan2(relative.Z, relative.X);
							end
							break;
						end
						if (FlatIdent_6D8EC == 0) then
							spinAuraOrbitTarget = targetRoot;
							relative = root.Position - targetRoot.Position;
							FlatIdent_6D8EC = 1;
						end
					end
				end
				FlatIdent_185A5 = 1;
			end
			if (FlatIdent_185A5 == 1) then
				desiredY = targetRoot.Position.Y + spinAuraHeight;
				yDelta = desiredY - root.Position.Y;
				yStep = math.clamp(yDelta, -SPIN_AURA_LIFT_SPEED * deltaTime, SPIN_AURA_LIFT_SPEED * deltaTime);
				nextY = root.Position.Y + yStep;
				FlatIdent_185A5 = 2;
			end
		end
	else
		local FlatIdent_25747 = 0;
		while true do
			if (FlatIdent_25747 == 0) then
				clearSpinAuraMotion();
				spinAuraOrbitTarget = nil;
				break;
			end
		end
	end
	if (#spinAuraSegments > 0) then
		for index, segment in ipairs(spinAuraSegments) do
			local FlatIdent_90271 = 0;
			while true do
				if (FlatIdent_90271 == 0) then
					segment.Transparency = (targetRoot and 0) or 1;
					if targetRoot then
						local FlatIdent_1C534 = 0;
						local angle;
						local ringCenter;
						local position;
						while true do
							if (FlatIdent_1C534 == 2) then
								segment.CFrame = CFrame.lookAt(position, ringCenter) * CFrame.Angles(0, math.pi / 2, 0);
								break;
							end
							if (FlatIdent_1C534 == 1) then
								position = ringCenter + Vector3.new(math.cos(angle) * spinAuraRadius, 0, math.sin(angle) * spinAuraRadius);
								segment.Size = Vector3.new(0.07, 0.07, spinAuraRadius * ((2 * math.pi) / #spinAuraSegments) * 1.15);
								FlatIdent_1C534 = 2;
							end
							if (FlatIdent_1C534 == 0) then
								angle = (index - 1) * ((2 * math.pi) / #spinAuraSegments);
								ringCenter = targetRoot.Position + Vector3.new(0, spinAuraHeight, 0);
								FlatIdent_1C534 = 1;
							end
						end
					end
					break;
				end
			end
		end
	end
end);
local binds = {["combat.spinAura"]=nil,["combat.aimFov"]=nil};
local bindListeners = {["combat.spinAura"]=false,["combat.aimFov"]=false};
local bindBindLabels = {};
local bindApplyFns = {["combat.spinAura"]=function()
	apply("combat.spinAura", not spinAuraEnabled);
end,["combat.aimFov"]=function()
	apply("combat.aimFov", not aimFovEnabled);
end};
local function getBind(action)
	return binds[action];
end
local function formatKeyName(keyCode)
	local FlatIdent_14A6D = 0;
	local name;
	while true do
		if (4 == FlatIdent_14A6D) then
			name = name:gsub("RightAlt", "RAlt");
			return name;
		end
		if (FlatIdent_14A6D == 3) then
			name = name:gsub("RightControl", "RCtrl");
			name = name:gsub("LeftAlt", "Alt");
			FlatIdent_14A6D = 4;
		end
		if (FlatIdent_14A6D == 0) then
			name = keyCode.Name;
			name = name:gsub("KeyCode%.", "");
			FlatIdent_14A6D = 1;
		end
		if (FlatIdent_14A6D == 2) then
			name = name:gsub("RightShift", "RShift");
			name = name:gsub("LeftControl", "Ctrl");
			FlatIdent_14A6D = 3;
		end
		if (FlatIdent_14A6D == 1) then
			name = name:gsub("MouseButton", "MB");
			name = name:gsub("LeftShift", "Shift");
			FlatIdent_14A6D = 2;
		end
	end
end
local function formatMouseName(userInputType)
	local FlatIdent_6BDA4 = 0;
	while true do
		if (FlatIdent_6BDA4 == 2) then
			return userInputType.Name;
		end
		if (FlatIdent_6BDA4 == 1) then
			if (userInputType == Enum.UserInputType.MouseButton3) then
				return "MB3";
			end
			if (userInputType == Enum.UserInputType.MouseButton4) then
				return "MB4";
			end
			FlatIdent_6BDA4 = 2;
		end
		if (FlatIdent_6BDA4 == 0) then
			if (userInputType == Enum.UserInputType.MouseButton1) then
				return "MB1";
			end
			if (userInputType == Enum.UserInputType.MouseButton2) then
				return "MB2";
			end
			FlatIdent_6BDA4 = 1;
		end
	end
end
local function setBindLabelText(action)
	for _, entry in ipairs(bindBindLabels) do
		if ((entry.action == action) and entry.label and entry.label.Parent) then
			if bindListeners[action] then
				entry.label.Text = T("bindListening");
			else
				local bind = binds[action];
				entry.label.Text = (bind and bind.display) or T("bindNone");
			end
		end
	end
end
local function startListening(action)
	local FlatIdent_2DACE = 0;
	while true do
		if (FlatIdent_2DACE == 0) then
			for a in pairs(bindListeners) do
				bindListeners[a] = false;
			end
			bindListeners[action] = true;
			FlatIdent_2DACE = 1;
		end
		if (FlatIdent_2DACE == 1) then
			setBindLabelText(action);
			break;
		end
	end
end
local function clearBind(action)
	local FlatIdent_401F9 = 0;
	while true do
		if (FlatIdent_401F9 == 0) then
			binds[action] = nil;
			bindListeners[action] = false;
			FlatIdent_401F9 = 1;
		end
		if (FlatIdent_401F9 == 1) then
			setBindLabelText(action);
			break;
		end
	end
end
local function clearAllBinds()
	local FlatIdent_2EB74 = 0;
	while true do
		if (FlatIdent_2EB74 == 0) then
			for a in pairs(binds) do
				local FlatIdent_53895 = 0;
				while true do
					if (FlatIdent_53895 == 0) then
						binds[a] = nil;
						bindListeners[a] = false;
						break;
					end
				end
			end
			for a in pairs(bindApplyFns) do
				setBindLabelText(a);
			end
			break;
		end
	end
end
local function isForbiddenMouse(inputType)
	return (inputType == Enum.UserInputType.MouseButton1) or (inputType == Enum.UserInputType.MouseButton2);
end
local function handleBindInput(inputType, keyCode)
	local FlatIdent_7695C = 0;
	local listeningAction;
	while true do
		if (FlatIdent_7695C == 2) then
			return false;
		end
		if (FlatIdent_7695C == 0) then
			listeningAction = nil;
			for a, v in pairs(bindListeners) do
				if v then
					listeningAction = a;
					break;
				end
			end
			FlatIdent_7695C = 1;
		end
		if (FlatIdent_7695C == 1) then
			if not listeningAction then
				return false;
			end
			if ((inputType == Enum.UserInputType.Keyboard) and keyCode) then
				if (keyCode == Enum.KeyCode.Delete) then
					local FlatIdent_624DF = 0;
					while true do
						if (FlatIdent_624DF == 0) then
							clearBind(listeningAction);
							return true;
						end
					end
				end
				binds[listeningAction] = {type="key",code=keyCode,display=formatKeyName(keyCode)};
				bindListeners[listeningAction] = false;
				setBindLabelText(listeningAction);
				return true;
			elseif ((inputType == Enum.UserInputType.MouseButton1) or (inputType == Enum.UserInputType.MouseButton2) or (inputType == Enum.UserInputType.MouseButton3) or (inputType == Enum.UserInputType.MouseButton4)) then
				local FlatIdent_15E91 = 0;
				while true do
					if (1 == FlatIdent_15E91) then
						bindListeners[listeningAction] = false;
						setBindLabelText(listeningAction);
						FlatIdent_15E91 = 2;
					end
					if (FlatIdent_15E91 == 0) then
						if isForbiddenMouse(inputType) then
							local FlatIdent_9128B = 0;
							while true do
								if (FlatIdent_9128B == 1) then
									return true;
								end
								if (FlatIdent_9128B == 0) then
									bindListeners[listeningAction] = false;
									setBindLabelText(listeningAction);
									FlatIdent_9128B = 1;
								end
							end
						end
						binds[listeningAction] = {type="mouse",code=inputType,display=formatMouseName(inputType)};
						FlatIdent_15E91 = 1;
					end
					if (FlatIdent_15E91 == 2) then
						return true;
					end
				end
			end
			FlatIdent_7695C = 2;
		end
	end
end
local function fireBindFor(inputType, keyCode)
	local FlatIdent_1FAE6 = 0;
	while true do
		if (FlatIdent_1FAE6 == 0) then
			for action, bind in pairs(binds) do
				if bind then
					if ((bind.type == "key") and (inputType == Enum.UserInputType.Keyboard) and (keyCode == bind.code)) then
						local FlatIdent_23AC6 = 0;
						while true do
							if (FlatIdent_23AC6 == 0) then
								bindApplyFns[action]();
								return true;
							end
						end
					elseif ((bind.type == "mouse") and (inputType == bind.code)) then
						local FlatIdent_91EEA = 0;
						while true do
							if (FlatIdent_91EEA == 0) then
								bindApplyFns[action]();
								return true;
							end
						end
					end
				end
			end
			return false;
		end
	end
end
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	local FlatIdent_45AC8 = 0;
	local listening;
	while true do
		if (FlatIdent_45AC8 == 2) then
			if ((input.UserInputType == Enum.UserInputType.Keyboard) and (input.KeyCode == Enum.KeyCode.Delete)) then
				clearAllBinds();
				return;
			end
			if (input.UserInputType == Enum.UserInputType.Keyboard) then
				fireBindFor(Enum.UserInputType.Keyboard, input.KeyCode);
			elseif ((input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.MouseButton2) or (input.UserInputType == Enum.UserInputType.MouseButton3) or (input.UserInputType == Enum.UserInputType.MouseButton4)) then
				fireBindFor(input.UserInputType, nil);
			end
			break;
		end
		if (FlatIdent_45AC8 == 0) then
			if gameProcessed then
				return;
			end
			listening = false;
			FlatIdent_45AC8 = 1;
		end
		if (FlatIdent_45AC8 == 1) then
			for _, v in pairs(bindListeners) do
				if v then
					listening = true;
					break;
				end
			end
			if listening then
				local FlatIdent_9010 = 0;
				while true do
					if (FlatIdent_9010 == 0) then
						if (input.UserInputType == Enum.UserInputType.Keyboard) then
							handleBindInput(Enum.UserInputType.Keyboard, input.KeyCode);
						elseif ((input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.MouseButton2) or (input.UserInputType == Enum.UserInputType.MouseButton3) or (input.UserInputType == Enum.UserInputType.MouseButton4)) then
							handleBindInput(input.UserInputType, nil);
						end
						return;
					end
				end
			end
			FlatIdent_45AC8 = 2;
		end
	end
end);
local handlers = {};
local function apply(action, value)
	local handler = handlers[action];
	if handler then
		handler(value);
	end
end
local function addToggle(page, nameKey, descKey, action, default)
	local row = makeRow(page, nameKey, descKey);
	local button = Instance.new("TextButton");
	button.Size = UDim2.fromOffset(52, 26);
	button.Position = UDim2.new(1, -64, 0.5, -13);
	button.BackgroundColor3 = (default and COLORS.accent) or Color3.fromRGB(75, 77, 86);
	button.Text = (default and "ON") or "OFF";
	button.TextColor3 = (default and Color3.fromRGB(25, 28, 38)) or COLORS.text;
	button.TextSize = 11;
	button.Font = Enum.Font.GothamBold;
	button.Parent = row;
	corner(button, 7);
	local enabled = default == true;
	button.MouseButton1Click:Connect(function()
		enabled = not enabled;
		button.Text = (enabled and "ON") or "OFF";
		button.BackgroundColor3 = (enabled and COLORS.accent) or Color3.fromRGB(75, 77, 86);
		button.TextColor3 = (enabled and Color3.fromRGB(25, 28, 38)) or COLORS.text;
		apply(action, enabled);
	end);
	if default then
		apply(action, true);
	end
	return button;
end
local function addNumber(page, nameKey, descKey, action, minValue, maxValue, step, initial)
	local FlatIdent_5062 = 0;
	local row;
	local value;
	local track;
	local fill;
	local thumb;
	local valueLabel;
	local dragging;
	local commit;
	local updateFromX;
	local alpha;
	while true do
		if (FlatIdent_5062 == 8) then
			updateFromX = nil;
			function updateFromX(x)
				local FlatIdent_927F1 = 0;
				local alpha;
				while true do
					if (FlatIdent_927F1 == 1) then
						commit(minValue + (alpha * (maxValue - minValue)));
						break;
					end
					if (FlatIdent_927F1 == 0) then
						if (track.AbsoluteSize.X <= 0) then
							return;
						end
						alpha = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1);
						FlatIdent_927F1 = 1;
					end
				end
			end
			track.InputBegan:Connect(function(input)
				if ((input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.Touch)) then
					local FlatIdent_2F94A = 0;
					while true do
						if (FlatIdent_2F94A == 0) then
							dragging = true;
							updateFromX(input.Position.X);
							break;
						end
					end
				end
			end);
			UserInputService.InputChanged:Connect(function(input)
				if (dragging and ((input.UserInputType == Enum.UserInputType.MouseMovement) or (input.UserInputType == Enum.UserInputType.Touch))) then
					updateFromX(input.Position.X);
				end
			end);
			FlatIdent_5062 = 9;
		end
		if (2 == FlatIdent_5062) then
			track.AutoButtonColor = false;
			track.Parent = row;
			corner(track, 6);
			fill = Instance.new("Frame");
			FlatIdent_5062 = 3;
		end
		if (FlatIdent_5062 == 0) then
			row = makeRow(page, nameKey, descKey, 72);
			value = initial;
			track = Instance.new("TextButton");
			track.Name = "ValueSlider";
			FlatIdent_5062 = 1;
		end
		if (7 == FlatIdent_5062) then
			valueLabel.TextXAlignment = Enum.TextXAlignment.Right;
			dragging = false;
			commit = nil;
			function commit(nextValue)
				local FlatIdent_447EB = 0;
				local stepped;
				local alpha;
				while true do
					if (FlatIdent_447EB == 3) then
						apply(action, value);
						break;
					end
					if (FlatIdent_447EB == 1) then
						alpha = (value - minValue) / (maxValue - minValue);
						fill.Size = UDim2.new(alpha, 0, 1, 0);
						FlatIdent_447EB = 2;
					end
					if (FlatIdent_447EB == 0) then
						stepped = minValue + (math.floor(((nextValue - minValue) / step) + 0.5) * step);
						value = math.clamp(stepped, minValue, maxValue);
						FlatIdent_447EB = 1;
					end
					if (FlatIdent_447EB == 2) then
						thumb.Position = UDim2.new(alpha, 0, 0.5, 0);
						valueLabel.Text = string.format("%g", value);
						FlatIdent_447EB = 3;
					end
				end
			end
			FlatIdent_5062 = 8;
		end
		if (FlatIdent_5062 == 3) then
			fill.Name = "Fill";
			fill.Size = UDim2.new(0, 0, 1, 0);
			fill.BackgroundColor3 = COLORS.accent;
			fill.Parent = track;
			FlatIdent_5062 = 4;
		end
		if (FlatIdent_5062 == 9) then
			UserInputService.InputEnded:Connect(function(input)
				if ((input.UserInputType == Enum.UserInputType.MouseButton1) or (input.UserInputType == Enum.UserInputType.Touch)) then
					dragging = false;
				end
			end);
			apply(action, value);
			alpha = (value - minValue) / (maxValue - minValue);
			fill.Size = UDim2.new(alpha, 0, 1, 0);
			FlatIdent_5062 = 10;
		end
		if (10 == FlatIdent_5062) then
			thumb.Position = UDim2.new(alpha, 0, 0.5, 0);
			break;
		end
		if (4 == FlatIdent_5062) then
			corner(fill, 6);
			thumb = Instance.new("Frame");
			thumb.Name = "Thumb";
			thumb.AnchorPoint = Vector2.new(0.5, 0.5);
			FlatIdent_5062 = 5;
		end
		if (FlatIdent_5062 == 1) then
			track.Size = UDim2.new(1, -76, 0, 10);
			track.Position = UDim2.new(0, 12, 0, 54);
			track.BackgroundColor3 = Color3.fromRGB(35, 36, 43);
			track.Text = "";
			FlatIdent_5062 = 2;
		end
		if (6 == FlatIdent_5062) then
			corner(thumb, 100);
			valueLabel = label(row, tostring(value), 12, COLORS.text, Enum.Font.GothamSemibold);
			valueLabel.Position = UDim2.new(1, -56, 0, 46);
			valueLabel.Size = UDim2.fromOffset(44, 24);
			FlatIdent_5062 = 7;
		end
		if (FlatIdent_5062 == 5) then
			thumb.Size = UDim2.fromOffset(14, 14);
			thumb.Position = UDim2.new(0, 0, 0.5, 0);
			thumb.BackgroundColor3 = Color3.new(1, 1, 1);
			thumb.Parent = track;
			FlatIdent_5062 = 6;
		end
	end
end
local function addBindRow(page, titleKey, descKey, action)
	local row = makeRow(page, titleKey, descKey);
	local button = Instance.new("TextButton");
	button.Size = UDim2.fromOffset(120, 30);
	button.Position = UDim2.new(1, -132, 0.5, -15);
	button.BackgroundColor3 = Color3.fromRGB(35, 36, 43);
	button.Text = T("bindNone");
	button.TextColor3 = COLORS.text;
	button.TextSize = 12;
	button.Font = Enum.Font.GothamSemibold;
	button.Parent = row;
	corner(button, 7);
	table.insert(bindBindLabels, {label=button,action=action});
	button.MouseButton1Click:Connect(function()
		startListening(action);
	end);
	return button;
end
local function addExpandableSection(page, titleKey)
	local FlatIdent_771FD = 0;
	local section;
	local sectionLayout;
	local header;
	local headerPadding;
	local controls;
	local controlsLayout;
	while true do
		if (0 == FlatIdent_771FD) then
			section = Instance.new("Frame");
			section.Name = titleKey .. "Section";
			section.Size = UDim2.new(1, -4, 0, 0);
			section.AutomaticSize = Enum.AutomaticSize.Y;
			FlatIdent_771FD = 1;
		end
		if (FlatIdent_771FD == 8) then
			controls.Visible = false;
			controls.Parent = section;
			controlsLayout = Instance.new("UIListLayout");
			controlsLayout.Padding = UDim.new(0, 8);
			FlatIdent_771FD = 9;
		end
		if (FlatIdent_771FD == 1) then
			section.BackgroundTransparency = 1;
			section.Parent = page;
			sectionLayout = Instance.new("UIListLayout");
			sectionLayout.Padding = UDim.new(0, 8);
			FlatIdent_771FD = 2;
		end
		if (FlatIdent_771FD == 4) then
			header.TextColor3 = COLORS.text;
			header.TextSize = 14;
			header.Font = Enum.Font.GothamSemibold;
			header.TextXAlignment = Enum.TextXAlignment.Left;
			FlatIdent_771FD = 5;
		end
		if (3 == FlatIdent_771FD) then
			header.LayoutOrder = 1;
			header.Size = UDim2.new(1, -4, 0, 44);
			header.BackgroundColor3 = COLORS.row;
			header.Text = T(titleKey) .. "   ▸";
			FlatIdent_771FD = 4;
		end
		if (6 == FlatIdent_771FD) then
			headerPadding.PaddingLeft = UDim.new(0, 12);
			headerPadding.Parent = header;
			controls = Instance.new("Frame");
			controls.Name = "ExpandedControls";
			FlatIdent_771FD = 7;
		end
		if (2 == FlatIdent_771FD) then
			sectionLayout.SortOrder = Enum.SortOrder.LayoutOrder;
			sectionLayout.Parent = section;
			header = Instance.new("TextButton");
			header.Name = "ExpandButton";
			FlatIdent_771FD = 3;
		end
		if (7 == FlatIdent_771FD) then
			controls.LayoutOrder = 2;
			controls.Size = UDim2.new(1, -4, 0, 0);
			controls.AutomaticSize = Enum.AutomaticSize.Y;
			controls.BackgroundTransparency = 1;
			FlatIdent_771FD = 8;
		end
		if (FlatIdent_771FD == 5) then
			header.Parent = section;
			corner(header, 8);
			registerText(header, titleKey);
			headerPadding = Instance.new("UIPadding");
			FlatIdent_771FD = 6;
		end
		if (9 == FlatIdent_771FD) then
			controlsLayout.SortOrder = Enum.SortOrder.LayoutOrder;
			controlsLayout.Parent = controls;
			header.MouseButton1Click:Connect(function()
				local FlatIdent_4A2C5 = 0;
				while true do
					if (FlatIdent_4A2C5 == 0) then
						controls.Visible = not controls.Visible;
						header.Text = T(titleKey) .. ((controls.Visible and "   ▾") or "   ▸");
						break;
					end
				end
			end);
			return controls;
		end
	end
end
local oreEspEnabled = false;
local oreEspObjects = {};
local oreNames = {["adamantite ore"]=true,bluesteel=true,["coal ore"]=true,["copper ore"]=true,["coral ore"]=true,["gold vein"]=true,["iron ore"]=true,["obsidian ore"]=true,["sulfur vent"]=true,["vicanite ore"]=true,stone=true};
local oreStyles = {["adamantite ore"]={fill=Color3.fromRGB(67, 190, 255),outline=Color3.fromRGB(210, 245, 255),text=Color3.fromRGB(125, 220, 255)},bluesteel={fill=Color3.fromRGB(55, 105, 235),outline=Color3.fromRGB(185, 210, 255),text=Color3.fromRGB(135, 175, 255)},["coal ore"]={fill=Color3.fromRGB(18, 20, 24),outline=Color3.fromRGB(220, 225, 232),text=Color3.fromRGB(238, 240, 244),fillTransparency=0.3},["copper ore"]={fill=Color3.fromRGB(190, 101, 55),outline=Color3.fromRGB(255, 205, 160),text=Color3.fromRGB(230, 155, 100)},["coral ore"]={fill=Color3.fromRGB(245, 105, 130),outline=Color3.fromRGB(255, 210, 215),text=Color3.fromRGB(255, 145, 165)},["gold vein"]={fill=Color3.fromRGB(245, 190, 35),outline=Color3.fromRGB(255, 235, 150),text=Color3.fromRGB(255, 215, 75)},["iron ore"]={fill=Color3.fromRGB(225, 230, 238),outline=Color3.fromRGB(255, 255, 255),text=Color3.fromRGB(245, 247, 250)},["obsidian ore"]={fill=Color3.fromRGB(91, 55, 145),outline=Color3.fromRGB(205, 175, 255),text=Color3.fromRGB(175, 135, 235)},["sulfur vent"]={fill=Color3.fromRGB(215, 205, 42),outline=Color3.fromRGB(255, 245, 150),text=Color3.fromRGB(245, 230, 65)},["vicanite ore"]={fill=Color3.fromRGB(139, 89, 230),outline=Color3.fromRGB(220, 195, 255),text=Color3.fromRGB(185, 145, 255)},stone={fill=Color3.fromRGB(125, 130, 140),outline=Color3.fromRGB(220, 225, 232),text=Color3.fromRGB(185, 190, 200)}};
local function findWorldResources()
	local FlatIdent_60AAB = 0;
	while true do
		if (FlatIdent_60AAB == 0) then
			for _, child in ipairs(workspace:GetChildren()) do
				if (string.lower(child.Name) == "worldresources") then
					return child;
				end
			end
			return nil;
		end
	end
end
local noBouldersEnabled = false;
local boulderPartSettings = setmetatable({}, {__mode="k"});
local noBouldersConnection;
local boulderRescanAccumulator = 0;
local BOULDER_RESCAN_INTERVAL = 0.25;
local function disableBoulderPart(part)
	local FlatIdent_64F8C = 0;
	while true do
		if (0 == FlatIdent_64F8C) then
			if not boulderPartSettings[part] then
				local FlatIdent_1F538 = 0;
				local settings;
				local enforcedValues;
				while true do
					if (FlatIdent_1F538 == 0) then
						settings = {LocalTransparencyModifier=part.LocalTransparencyModifier,CanCollide=part.CanCollide,CanTouch=part.CanTouch,CanQuery=part.CanQuery,connections={}};
						boulderPartSettings[part] = settings;
						FlatIdent_1F538 = 1;
					end
					if (FlatIdent_1F538 == 1) then
						enforcedValues = {LocalTransparencyModifier=1,CanCollide=false,CanTouch=false,CanQuery=false};
						for property in pairs(enforcedValues) do
							local FlatIdent_56394 = 0;
							local propertyName;
							while true do
								if (FlatIdent_56394 == 0) then
									propertyName = property;
									table.insert(settings.connections, part:GetPropertyChangedSignal(propertyName):Connect(function()
										if (noBouldersEnabled and part.Parent and (part[propertyName] ~= enforcedValues[propertyName])) then
											part[propertyName] = enforcedValues[propertyName];
										end
									end));
									break;
								end
							end
						end
						break;
					end
				end
			end
			part.LocalTransparencyModifier = 1;
			FlatIdent_64F8C = 1;
		end
		if (FlatIdent_64F8C == 1) then
			part.CanCollide = false;
			part.CanTouch = false;
			FlatIdent_64F8C = 2;
		end
		if (FlatIdent_64F8C == 2) then
			part.CanQuery = false;
			break;
		end
	end
end
local function processBoulderInstance(instance)
	local FlatIdent_2BF13 = 0;
	local rootFolder;
	local boulderRoot;
	local ancestor;
	while true do
		if (0 == FlatIdent_2BF13) then
			if not noBouldersEnabled then
				return;
			end
			rootFolder = findWorldResources();
			FlatIdent_2BF13 = 1;
		end
		if (FlatIdent_2BF13 == 2) then
			ancestor = instance;
			while ancestor and (ancestor ~= rootFolder) do
				if (string.lower(ancestor.Name) == "boulder") then
					boulderRoot = ancestor;
					break;
				end
				ancestor = ancestor.Parent;
			end
			FlatIdent_2BF13 = 3;
		end
		if (3 == FlatIdent_2BF13) then
			if not boulderRoot then
				return;
			end
			if instance:IsA("BasePart") then
				disableBoulderPart(instance);
			end
			FlatIdent_2BF13 = 4;
		end
		if (FlatIdent_2BF13 == 4) then
			if boulderRoot:IsA("BasePart") then
				disableBoulderPart(boulderRoot);
			end
			for _, descendant in ipairs(boulderRoot:GetDescendants()) do
				if descendant:IsA("BasePart") then
					disableBoulderPart(descendant);
				end
			end
			break;
		end
		if (FlatIdent_2BF13 == 1) then
			if (not rootFolder or not ((instance == rootFolder) or instance:IsDescendantOf(rootFolder))) then
				return;
			end
			boulderRoot = nil;
			FlatIdent_2BF13 = 2;
		end
	end
end
local function setNoBoulders(enabled)
	local FlatIdent_360C0 = 0;
	while true do
		if (FlatIdent_360C0 == 0) then
			noBouldersEnabled = enabled == true;
			if noBouldersEnabled then
				local FlatIdent_2394 = 0;
				local rootFolder;
				while true do
					if (FlatIdent_2394 == 0) then
						rootFolder = findWorldResources();
						if rootFolder then
							for _, descendant in ipairs(rootFolder:GetDescendants()) do
								if (string.lower(descendant.Name) == "boulder") then
									processBoulderInstance(descendant);
								end
							end
						end
						FlatIdent_2394 = 1;
					end
					if (FlatIdent_2394 == 1) then
						if not noBouldersConnection then
							noBouldersConnection = workspace.DescendantAdded:Connect(processBoulderInstance);
						end
						break;
					end
				end
			else
				local FlatIdent_7E46E = 0;
				while true do
					if (0 == FlatIdent_7E46E) then
						if noBouldersConnection then
							local FlatIdent_3E4CE = 0;
							while true do
								if (FlatIdent_3E4CE == 0) then
									noBouldersConnection:Disconnect();
									noBouldersConnection = nil;
									break;
								end
							end
						end
						for part, settings in pairs(boulderPartSettings) do
							for _, connection in ipairs(settings.connections) do
								connection:Disconnect();
							end
							if part.Parent then
								local FlatIdent_51060 = 0;
								while true do
									if (1 == FlatIdent_51060) then
										part.CanTouch = settings.CanTouch;
										part.CanQuery = settings.CanQuery;
										break;
									end
									if (FlatIdent_51060 == 0) then
										part.LocalTransparencyModifier = settings.LocalTransparencyModifier;
										part.CanCollide = settings.CanCollide;
										FlatIdent_51060 = 1;
									end
								end
							end
						end
						FlatIdent_7E46E = 1;
					end
					if (FlatIdent_7E46E == 1) then
						table.clear(boulderPartSettings);
						break;
					end
				end
			end
			break;
		end
	end
end
RunService.Heartbeat:Connect(function(deltaTime)
	local FlatIdent_23522 = 0;
	local rootFolder;
	while true do
		if (FlatIdent_23522 == 0) then
			if not noBouldersEnabled then
				return;
			end
			boulderRescanAccumulator += deltaTime
			FlatIdent_23522 = 1;
		end
		if (FlatIdent_23522 == 2) then
			rootFolder = findWorldResources();
			if rootFolder then
				for _, descendant in ipairs(rootFolder:GetDescendants()) do
					if (string.lower(descendant.Name) == "boulder") then
						processBoulderInstance(descendant);
					end
				end
			end
			break;
		end
		if (FlatIdent_23522 == 1) then
			if (boulderRescanAccumulator < BOULDER_RESCAN_INTERVAL) then
				return;
			end
			boulderRescanAccumulator = 0;
			FlatIdent_23522 = 2;
		end
	end
end);
local noAncientGateEnabled = false;
local ancientGatePartSettings = setmetatable({}, {__mode="k"});
local ancientGateConnection;
local ancientGateRescanAccumulator = 0;
local ANCIENT_GATE_RESCAN_INTERVAL = 0.25;
local function disableAncientGatePart(part)
	local FlatIdent_373F8 = 0;
	while true do
		if (FlatIdent_373F8 == 2) then
			part.CanQuery = false;
			break;
		end
		if (FlatIdent_373F8 == 0) then
			if not ancientGatePartSettings[part] then
				local settings = {LocalTransparencyModifier=part.LocalTransparencyModifier,CanCollide=part.CanCollide,CanTouch=part.CanTouch,CanQuery=part.CanQuery,connections={}};
				ancientGatePartSettings[part] = settings;
				local enforcedValues = {LocalTransparencyModifier=1,CanCollide=false,CanTouch=false,CanQuery=false};
				for property in pairs(enforcedValues) do
					local FlatIdent_384E6 = 0;
					local propertyName;
					while true do
						if (FlatIdent_384E6 == 0) then
							propertyName = property;
							table.insert(settings.connections, part:GetPropertyChangedSignal(propertyName):Connect(function()
								if (noAncientGateEnabled and part.Parent and (part[propertyName] ~= enforcedValues[propertyName])) then
									part[propertyName] = enforcedValues[propertyName];
								end
							end));
							break;
						end
					end
				end
			end
			part.LocalTransparencyModifier = 1;
			FlatIdent_373F8 = 1;
		end
		if (FlatIdent_373F8 == 1) then
			part.CanCollide = false;
			part.CanTouch = false;
			FlatIdent_373F8 = 2;
		end
	end
end
local function processAncientGateInstance(instance)
	local FlatIdent_32867 = 0;
	local rootFolder;
	local gateRoot;
	local ancestor;
	while true do
		if (FlatIdent_32867 == 2) then
			ancestor = instance;
			while ancestor and (ancestor ~= rootFolder) do
				if (string.lower(ancestor.Name) == "ancient gate") then
					gateRoot = ancestor;
					break;
				end
				ancestor = ancestor.Parent;
			end
			FlatIdent_32867 = 3;
		end
		if (FlatIdent_32867 == 1) then
			if (not rootFolder or not ((instance == rootFolder) or instance:IsDescendantOf(rootFolder))) then
				return;
			end
			gateRoot = nil;
			FlatIdent_32867 = 2;
		end
		if (3 == FlatIdent_32867) then
			if not gateRoot then
				return;
			end
			if instance:IsA("BasePart") then
				disableAncientGatePart(instance);
			end
			FlatIdent_32867 = 4;
		end
		if (FlatIdent_32867 == 4) then
			if gateRoot:IsA("BasePart") then
				disableAncientGatePart(gateRoot);
			end
			for _, descendant in ipairs(gateRoot:GetDescendants()) do
				if descendant:IsA("BasePart") then
					disableAncientGatePart(descendant);
				end
			end
			break;
		end
		if (FlatIdent_32867 == 0) then
			if not noAncientGateEnabled then
				return;
			end
			rootFolder = findWorldResources();
			FlatIdent_32867 = 1;
		end
	end
end
local function setNoAncientGate(enabled)
	local FlatIdent_2FA59 = 0;
	while true do
		if (0 == FlatIdent_2FA59) then
			noAncientGateEnabled = enabled == true;
			if noAncientGateEnabled then
				local FlatIdent_41C81 = 0;
				local rootFolder;
				while true do
					if (FlatIdent_41C81 == 1) then
						if not ancientGateConnection then
							ancientGateConnection = workspace.DescendantAdded:Connect(processAncientGateInstance);
						end
						break;
					end
					if (FlatIdent_41C81 == 0) then
						rootFolder = findWorldResources();
						if rootFolder then
							for _, descendant in ipairs(rootFolder:GetDescendants()) do
								if (string.lower(descendant.Name) == "ancient gate") then
									processAncientGateInstance(descendant);
								end
							end
						end
						FlatIdent_41C81 = 1;
					end
				end
			else
				local FlatIdent_1B30C = 0;
				while true do
					if (FlatIdent_1B30C == 1) then
						table.clear(ancientGatePartSettings);
						break;
					end
					if (FlatIdent_1B30C == 0) then
						if ancientGateConnection then
							local FlatIdent_79739 = 0;
							while true do
								if (FlatIdent_79739 == 0) then
									ancientGateConnection:Disconnect();
									ancientGateConnection = nil;
									break;
								end
							end
						end
						for part, settings in pairs(ancientGatePartSettings) do
							local FlatIdent_12479 = 0;
							while true do
								if (FlatIdent_12479 == 0) then
									for _, connection in ipairs(settings.connections) do
										connection:Disconnect();
									end
									if part.Parent then
										local FlatIdent_45054 = 0;
										while true do
											if (FlatIdent_45054 == 1) then
												part.CanTouch = settings.CanTouch;
												part.CanQuery = settings.CanQuery;
												break;
											end
											if (FlatIdent_45054 == 0) then
												part.LocalTransparencyModifier = settings.LocalTransparencyModifier;
												part.CanCollide = settings.CanCollide;
												FlatIdent_45054 = 1;
											end
										end
									end
									break;
								end
							end
						end
						FlatIdent_1B30C = 1;
					end
				end
			end
			break;
		end
	end
end
RunService.Heartbeat:Connect(function(deltaTime)
	if not noAncientGateEnabled then
		return;
	end
	ancientGateRescanAccumulator += deltaTime
	if (ancientGateRescanAccumulator < ANCIENT_GATE_RESCAN_INTERVAL) then
		return;
	end
	ancientGateRescanAccumulator = 0;
	local rootFolder = findWorldResources();
	if rootFolder then
		for _, descendant in ipairs(rootFolder:GetDescendants()) do
			if (string.lower(descendant.Name) == "ancient gate") then
				processAncientGateInstance(descendant);
			end
		end
	end
end);
local function removeOreEsp(object)
	local entry = oreEspObjects[object];
	if not entry then
		return;
	end
	if entry.highlight then
		entry.highlight:Destroy();
	end
	if entry.billboard then
		entry.billboard:Destroy();
	end
	oreEspObjects[object] = nil;
end
local function clearOreEsp()
	for object in pairs(oreEspObjects) do
		removeOreEsp(object);
	end
end
local function makeOreEsp(object)
	local FlatIdent_9874B = 0;
	local style;
	local adornee;
	local highlight;
	local billboard;
	local text;
	while true do
		if (FlatIdent_9874B == 1) then
			if object:IsA("BasePart") then
				adornee = object;
			else
				adornee = object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart", true);
			end
			if not adornee then
				return;
			end
			highlight = Instance.new("Highlight");
			FlatIdent_9874B = 2;
		end
		if (FlatIdent_9874B == 2) then
			highlight.Name = "LocalOreESPHighlight";
			highlight.Adornee = object;
			highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
			FlatIdent_9874B = 3;
		end
		if (5 == FlatIdent_9874B) then
			billboard.Name = "LocalOreESPLabel";
			billboard.Adornee = adornee;
			billboard.Size = UDim2.fromOffset(180, 28);
			FlatIdent_9874B = 6;
		end
		if (FlatIdent_9874B == 4) then
			highlight.OutlineTransparency = 0.05;
			highlight.Parent = gui;
			billboard = Instance.new("BillboardGui");
			FlatIdent_9874B = 5;
		end
		if (FlatIdent_9874B == 9) then
			oreEspObjects[object] = {highlight=highlight,billboard=billboard};
			break;
		end
		if (FlatIdent_9874B == 0) then
			if (oreEspObjects[object] or not (object:IsA("Model") or object:IsA("BasePart"))) then
				return;
			end
			style = oreStyles[string.lower(object.Name)] or oreStyles['stone'];
			adornee = nil;
			FlatIdent_9874B = 1;
		end
		if (7 == FlatIdent_9874B) then
			billboard.Parent = gui;
			text = label(billboard, object.Name, 12, style.text, Enum.Font.GothamBold);
			text.Size = UDim2.fromScale(1, 1);
			FlatIdent_9874B = 8;
		end
		if (FlatIdent_9874B == 3) then
			highlight.FillColor = style.fill;
			highlight.OutlineColor = style.outline;
			highlight.FillTransparency = style.fillTransparency or 0.58;
			FlatIdent_9874B = 4;
		end
		if (8 == FlatIdent_9874B) then
			text.TextXAlignment = Enum.TextXAlignment.Center;
			text.TextStrokeTransparency = 0.2;
			text.TextStrokeColor3 = Color3.fromRGB(20, 20, 24);
			FlatIdent_9874B = 9;
		end
		if (FlatIdent_9874B == 6) then
			billboard.StudsOffset = Vector3.new(0, 2.5, 0);
			billboard.AlwaysOnTop = true;
			billboard.MaxDistance = 1500;
			FlatIdent_9874B = 7;
		end
	end
end
local function scanOreEsp()
	local FlatIdent_179D7 = 0;
	local rootFolder;
	while true do
		if (FlatIdent_179D7 == 1) then
			if not rootFolder then
				return;
			end
			for _, object in ipairs(rootFolder:GetDescendants()) do
				if oreNames[string.lower(object.Name)] then
					makeOreEsp(object);
				end
			end
			FlatIdent_179D7 = 2;
		end
		if (2 == FlatIdent_179D7) then
			for object in pairs(oreEspObjects) do
				if not object:IsDescendantOf(rootFolder) then
					removeOreEsp(object);
				end
			end
			break;
		end
		if (FlatIdent_179D7 == 0) then
			if not oreEspEnabled then
				return;
			end
			rootFolder = findWorldResources();
			FlatIdent_179D7 = 1;
		end
	end
end
local oreScanAccumulator = 0;
RunService.Heartbeat:Connect(function(deltaTime)
	if not oreEspEnabled then
		return;
	end
	oreScanAccumulator += deltaTime
	if (oreScanAccumulator >= 1) then
		local FlatIdent_48BB9 = 0;
		while true do
			if (FlatIdent_48BB9 == 0) then
				oreScanAccumulator = 0;
				scanOreEsp();
				break;
			end
		end
	end
end);
local jesusEnabled = false;
local jesusPlatform;
local WATER_SURFACE_Y = 15;
local function setJesus(enabled)
	jesusEnabled = enabled;
	if not enabled then
		if jesusPlatform then
			jesusPlatform:Destroy();
			jesusPlatform = nil;
		end
	end
end
local waterScanAccumulator = 0;
RunService.Heartbeat:Connect(function(deltaTime)
	local FlatIdent_7FE02 = 0;
	while true do
		if (FlatIdent_7FE02 == 0) then
			if not jesusEnabled then
				return;
			end
			waterScanAccumulator += deltaTime
			FlatIdent_7FE02 = 1;
		end
		if (FlatIdent_7FE02 == 1) then
			if (waterScanAccumulator >= 0.1) then
				local FlatIdent_3B561 = 0;
				local character;
				local currentRoot;
				while true do
					if (FlatIdent_3B561 == 0) then
						waterScanAccumulator = 0;
						if not jesusPlatform then
							jesusPlatform = Instance.new("Part");
							jesusPlatform.Name = "LocalJesusPlatform";
							jesusPlatform.Anchored = true;
							jesusPlatform.Size = Vector3.new(8, 1, 8);
							jesusPlatform.Transparency = 1;
							jesusPlatform.CanCollide = true;
							jesusPlatform.CanTouch = false;
							jesusPlatform.CanQuery = false;
							jesusPlatform.Parent = workspace;
						end
						FlatIdent_3B561 = 1;
					end
					if (FlatIdent_3B561 == 1) then
						character = player.Character;
						currentRoot = character and character:FindFirstChild("HumanoidRootPart");
						FlatIdent_3B561 = 2;
					end
					if (FlatIdent_3B561 == 2) then
						if currentRoot then
							local FlatIdent_47BE5 = 0;
							while true do
								if (FlatIdent_47BE5 == 0) then
									jesusPlatform.Position = Vector3.new(currentRoot.Position.X, WATER_SURFACE_Y - 0.5, currentRoot.Position.Z);
									jesusPlatform.Parent = workspace;
									break;
								end
							end
						else
							jesusPlatform.Parent = nil;
						end
						break;
					end
				end
			end
			break;
		end
	end
end);
handlers["visual.wallhack"] = function(v)
	visualState.wallhack = v;
	refreshAllPlayers();
end;
handlers["visual.hitboxes"] = function(v)
	visualState.hitboxes = v;
	refreshAllPlayers();
end;
handlers["visual.chams"] = function(v)
	local FlatIdent_5550 = 0;
	while true do
		if (FlatIdent_5550 == 0) then
			visualState.chams = v;
			refreshAllPlayers();
			break;
		end
	end
end;
handlers["visual.outline"] = function(v)
	local FlatIdent_14BC6 = 0;
	while true do
		if (0 == FlatIdent_14BC6) then
			visualState.outline = v;
			refreshAllPlayers();
			break;
		end
	end
end;
handlers["visual.names"] = function(v)
	visualState.names = v;
	refreshAllPlayers();
end;
handlers["visual.fullbright"] = setFullbright;
handlers["misc.jesus"] = setJesus;
handlers["misc.nofall"] = setNofall;
handlers["misc.noBoulders"] = setNoBoulders;
handlers["misc.noAncientGate"] = setNoAncientGate;
handlers["visual.oreEsp"] = function(v)
	oreEspEnabled = v;
	if v then
		scanOreEsp();
	else
		clearOreEsp();
	end
end;
handlers["misc.walkSpeed"] = function(v)
	walkSpeed = math.clamp(v, 16, 40);
	if (humanoid and humanoid.Parent) then
		humanoid.WalkSpeed = walkSpeed;
	end
end;
handlers["misc.infiniteJump"] = function(v)
	infiniteJump = v;
end;
handlers["movement.fly"] = function(v)
	local FlatIdent_1DC1B = 0;
	while true do
		if (FlatIdent_1DC1B == 0) then
			flyEnabled = v;
			if (not v and humanoid and humanoid.Parent) then
				humanoid:ChangeState(Enum.HumanoidStateType.GettingUp);
			end
			break;
		end
	end
end;
handlers["movement.flySpeed"] = function(v)
	flySpeed = math.clamp(v, 1, 40);
end;
handlers["movement.noclip"] = setNoclip;
handlers["combat.showFov"] = function(v)
	local FlatIdent_7F2F1 = 0;
	while true do
		if (FlatIdent_7F2F1 == 0) then
			fovEnabled = v;
			fovRing.Visible = v;
			break;
		end
	end
end;
handlers["combat.fov"] = function(v)
	local FlatIdent_5A1A4 = 0;
	while true do
		if (FlatIdent_5A1A4 == 0) then
			fovSize = math.clamp(v, 20, 360);
			fovRing.Size = UDim2.fromOffset(fovSize, fovSize);
			break;
		end
	end
end;
handlers["combat.spinAura"] = setSpinAura;
handlers["combat.spinAura.radiusVisible"] = setSpinAuraRadiusVisible;
handlers["combat.spinAuraHeight"] = function(v)
	spinAuraHeight = math.clamp(v, 0, 30);
end;
handlers["combat.spinAuraRadius"] = function(v)
	spinAuraRadius = math.clamp(v, 2, 20);
end;
handlers["combat.spinAuraSpeed"] = function(v)
	spinAuraSpeed = math.clamp(v, 16, 40);
end;
handlers["combat.hitboxExpander"] = setHitboxExpander;
handlers["combat.hitboxScale"] = setHitboxExpanderScale;
handlers["combat.aimFov"] = setAimFov;
handlers["combat.aimFovSmoothing"] = setAimFovSmoothing;
handlers["combat.targetDisplay"] = setTargetDisplay;
local visuals = createPage("visuals", 1);
addToggle(visuals, "wallhack", "wallhackDesc", "visual.wallhack");
addToggle(visuals, "hitboxDisplay", "hitboxDisplayDesc", "visual.hitboxes");
addToggle(visuals, "chams", "chamsDesc", "visual.chams");
addToggle(visuals, "outline", "outlineDesc", "visual.outline");
addToggle(visuals, "fullbright", "fullbrightDesc", "visual.fullbright");
addToggle(visuals, "playerNames", "playerNamesDesc", "visual.names");
addToggle(visuals, "oreEsp", "oreEspDesc", "visual.oreEsp");
local combat = createPage("combat", 2);
local spinAuraControls = addExpandableSection(combat, "spinAura");
addToggle(spinAuraControls, "spinAura", "spinAuraDesc", "combat.spinAura");
addToggle(spinAuraControls, "showRadius", "showRadiusDesc", "combat.spinAura.radiusVisible", true);
addNumber(spinAuraControls, "liftHeight", "liftHeightDesc", "combat.spinAuraHeight", 0, 30, 1, 6);
addNumber(spinAuraControls, "orbitRadius", "orbitRadiusDesc", "combat.spinAuraRadius", 2, 20, 1, 8);
addNumber(spinAuraControls, "orbitSpeed", "orbitSpeedDesc", "combat.spinAuraSpeed", 16, 40, 1, 16);
addToggle(combat, "hitboxExpander", "hitboxExpanderDesc", "combat.hitboxExpander");
addNumber(combat, "hitboxScale", "hitboxScaleDesc", "combat.hitboxScale", 1, 5, 0.5, 2);
addToggle(combat, "aimFov", "aimFovDesc", "combat.aimFov");
addNumber(combat, "aimFovSmoothing", "aimFovSmoothingDesc", "combat.aimFovSmoothing", 0, 0.95, 0.05, 0);
addToggle(combat, "targetDisplay", "targetDisplayDesc", "combat.targetDisplay");
addToggle(combat, "showFov", "showFovDesc", "combat.showFov");
addNumber(combat, "fovSize", "fovSizeDesc", "combat.fov", 20, 360, 5, 90);
local bindsSection = addExpandableSection(combat, "binds");
addBindRow(bindsSection, "bindSpinAura", "bindSpinAuraDesc", "combat.spinAura");
addBindRow(bindsSection, "bindAimFov", "bindAimFovDesc", "combat.aimFov");
local hintLabel = label(bindsSection, T("bindsClearHint"), 11, COLORS.muted);
hintLabel.Size = UDim2.new(1, -4, 0, 20);
registerText(hintLabel, "bindsClearHint");
local misc = createPage("misc", 3);
addNumber(misc, "walkSpeed", "walkSpeedDesc", "misc.walkSpeed", 16, 40, 1, 16);
addToggle(misc, "infiniteJump", "infiniteJumpDesc", "misc.infiniteJump");
addToggle(misc, "noFallDamage", "noFallDamageDesc", "misc.nofall");
addToggle(misc, "jesus", "jesusDesc", "misc.jesus");
addToggle(misc, "noBoulders", "noBouldersDesc", "misc.noBoulders");
addToggle(misc, "noAncientGate", "noAncientGateDesc", "misc.noAncientGate");
addInfo(misc, "noJungleSpikes", "noJungleSpikesDesc");
local exploits = createPage("exploits", 4);
addToggle(exploits, "fly", "flyDesc", "movement.fly");
addNumber(exploits, "flySpeed", "flySpeedDesc", "movement.flySpeed", 1, 40, 1, 16);
addToggle(exploits, "noclip", "noclipDesc", "movement.noclip");
local MIN_ROUTE_Y = 15;
local MIN_ORE_Y = 20;
local ARRIVAL_DISTANCE = 3.5;
local MINE_RANGE = 9;
local APPROACH_RADII = {5,9,14,20};
local APPROACH_SAMPLES = 8;
local MAX_FAILED_ROUTE_ATTEMPTS = 6;
local ROUTE_RETRY_PAUSE = 0.35;
local MINE_SECONDS_PER_ORE = 5;
local ORE_IGNORE_SECONDS = 120;
local SPECIAL_ORE_RADIUS = 24;
local specialOreZones = {Vector3.new(1631, 69, 183),Vector3.new(1604, 70, 185),Vector3.new(1600, 72, 158)};
local specialCorridor = {Vector3.new(1507, 25, 103),Vector3.new(1519, 25, 124),Vector3.new(1524, 25, 137),Vector3.new(1536, 25, 142),Vector3.new(1548, 27, 143),Vector3.new(1558, 29, 149),Vector3.new(1569, 32, 151),Vector3.new(1583, 31, 156),Vector3.new(1595, 33, 155),Vector3.new(1611, 33, 143),Vector3.new(1612, 33, 128),Vector3.new(1605, 35, 117),Vector3.new(1613, 33, 124),Vector3.new(1607, 35, 113),Vector3.new(1602, 39, 103),Vector3.new(1601, 40, 91),Vector3.new(1615, 41, 83),Vector3.new(1638, 50, 113),Vector3.new(1640, 53, 132),Vector3.new(1635, 59, 146),Vector3.new(1623, 61, 155)};
local farmOreNames = {"Adamantite Ore","Bluesteel","Coal Ore","Copper Ore","Coral Ore","Gold Vein","Iron Ore","Obsidian Ore","Sulfur Vent","Vicanite Ore"};
local farmSelected = {};
for _, name in ipairs(farmOreNames) do
	farmSelected[name] = true;
end
local farmRunning = false;
local farmShowRoute = true;
local minedIgnoreUntil = {};
local depletedOres = setmetatable({}, {__mode="k"});
local farmStatusLabel;
local farmStatusTextKey = "statusStopped";
local farmStatusTextArgs = {};
local currentOre;
local specialCorridorProgress = 1;
local specialCorridorExitProgress = #specialCorridor;
local specialIronRunActive = false;
local function setFarmStatus(key, ...)
	farmStatusTextKey = key;
	farmStatusTextArgs = {...};
	if farmStatusLabel then
		farmStatusLabel.Text = T(key, ...);
	end
end
local farmVisuals = Instance.new("Folder");
farmVisuals.Name = "LocalOreFarmVisuals";
farmVisuals.Parent = workspace;
local targetHighlight;
local targetBillboard;
local function farmCharacterParts()
	local FlatIdent_75E0E = 0;
	local character;
	local root;
	local humanoid;
	while true do
		if (0 == FlatIdent_75E0E) then
			character = player.Character;
			if not character then
				return;
			end
			FlatIdent_75E0E = 1;
		end
		if (FlatIdent_75E0E == 2) then
			if (root and humanoid) then
				return character, root, humanoid;
			end
			break;
		end
		if (FlatIdent_75E0E == 1) then
			root = character:FindFirstChild("HumanoidRootPart");
			humanoid = character:FindFirstChildOfClass("Humanoid");
			FlatIdent_75E0E = 2;
		end
	end
end
local function characterRootClearance()
	local FlatIdent_1FD4 = 0;
	local _;
	local root;
	local humanoid;
	while true do
		if (FlatIdent_1FD4 == 1) then
			return 3;
		end
		if (FlatIdent_1FD4 == 0) then
			_, root, humanoid = farmCharacterParts();
			if (root and humanoid) then
				return humanoid.HipHeight + (root.Size.Y * 0.5);
			end
			FlatIdent_1FD4 = 1;
		end
	end
end
local function getMovePointAboveGround(point)
	local FlatIdent_3A1C6 = 0;
	local clearance;
	local params;
	local hit;
	while true do
		if (FlatIdent_3A1C6 == 3) then
			if (hit and (hit.Normal.Y >= 0.45) and (hit.Position.Y <= (point.Y + 1)) and (hit.Position.Y >= (point.Y - 9))) then
				local y = hit.Position.Y + clearance;
				if (hit.Position.Y < MIN_ROUTE_Y) then
					y = MIN_ROUTE_Y + clearance;
				end
				return Vector3.new(point.X, y, point.Z);
			end
			return point + Vector3.new(0, clearance, 0);
		end
		if (0 == FlatIdent_3A1C6) then
			clearance = characterRootClearance();
			params = RaycastParams.new();
			FlatIdent_3A1C6 = 1;
		end
		if (FlatIdent_3A1C6 == 2) then
			params.IgnoreWater = true;
			hit = workspace:Raycast(point + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), params);
			FlatIdent_3A1C6 = 3;
		end
		if (FlatIdent_3A1C6 == 1) then
			params.FilterType = Enum.RaycastFilterType.Exclude;
			params.FilterDescendantsInstances = {player.Character,farmVisuals};
			FlatIdent_3A1C6 = 2;
		end
	end
end
local function targetPart(object)
	local FlatIdent_3A6B4 = 0;
	while true do
		if (FlatIdent_3A6B4 == 0) then
			if object:IsA("BasePart") then
				return object;
			end
			if object:IsA("Model") then
				return object.PrimaryPart or object:FindFirstChildWhichIsA("BasePart", true);
			end
			break;
		end
	end
end
local function isBroken(ore)
	local FlatIdent_1D124 = 0;
	local stateFlags;
	local healthNames;
	local objectsToCheck;
	local part;
	while true do
		if (FlatIdent_1D124 == 2) then
			for _, descendant in ipairs(ore:GetDescendants()) do
				table.insert(objectsToCheck, descendant);
			end
			for _, object in ipairs(objectsToCheck) do
				local FlatIdent_8849F = 0;
				while true do
					if (FlatIdent_8849F == 0) then
						for _, flagName in ipairs(stateFlags) do
							if (object:GetAttribute(flagName) == true) then
								local FlatIdent_1ACBC = 0;
								while true do
									if (FlatIdent_1ACBC == 0) then
										depletedOres[ore] = true;
										return true;
									end
								end
							end
							local flag = object:FindFirstChild(flagName);
							if (flag and flag:IsA("BoolValue") and flag.Value) then
								local FlatIdent_2C552 = 0;
								while true do
									if (FlatIdent_2C552 == 0) then
										depletedOres[ore] = true;
										return true;
									end
								end
							end
						end
						for _, healthName in ipairs(healthNames) do
							local FlatIdent_45FBD = 0;
							local value;
							local healthObject;
							while true do
								if (FlatIdent_45FBD == 0) then
									value = object:GetAttribute(healthName);
									if ((typeof(value) == "number") and (value <= 0)) then
										local FlatIdent_339EC = 0;
										while true do
											if (FlatIdent_339EC == 0) then
												depletedOres[ore] = true;
												return true;
											end
										end
									end
									FlatIdent_45FBD = 1;
								end
								if (1 == FlatIdent_45FBD) then
									healthObject = object:FindFirstChild(healthName);
									if (healthObject and (healthObject:IsA("NumberValue") or healthObject:IsA("IntValue")) and (healthObject.Value <= 0)) then
										local FlatIdent_64812 = 0;
										while true do
											if (0 == FlatIdent_64812) then
												depletedOres[ore] = true;
												return true;
											end
										end
									end
									break;
								end
							end
						end
						break;
					end
				end
			end
			FlatIdent_1D124 = 3;
		end
		if (1 == FlatIdent_1D124) then
			healthNames = {"Health","HP","Durability","HitPoints","CurrentHealth"};
			objectsToCheck = {ore};
			FlatIdent_1D124 = 2;
		end
		if (FlatIdent_1D124 == 3) then
			part = targetPart(ore);
			if (not part or not part.Parent) then
				local FlatIdent_81E73 = 0;
				while true do
					if (FlatIdent_81E73 == 0) then
						depletedOres[ore] = true;
						return true;
					end
				end
			end
			FlatIdent_1D124 = 4;
		end
		if (FlatIdent_1D124 == 4) then
			return false;
		end
		if (FlatIdent_1D124 == 0) then
			if (not ore or not ore.Parent or depletedOres[ore]) then
				return true;
			end
			stateFlags = {"Broken","IsBroken","Destroyed","Mined","IsMined","Depleted","IsDepleted"};
			FlatIdent_1D124 = 1;
		end
	end
end
local function clearFarmVisuals()
	local FlatIdent_E2D0 = 0;
	while true do
		if (FlatIdent_E2D0 == 0) then
			farmVisuals:ClearAllChildren();
			if targetHighlight then
				local FlatIdent_77E28 = 0;
				while true do
					if (FlatIdent_77E28 == 0) then
						targetHighlight:Destroy();
						targetHighlight = nil;
						break;
					end
				end
			end
			FlatIdent_E2D0 = 1;
		end
		if (FlatIdent_E2D0 == 1) then
			if targetBillboard then
				local FlatIdent_6E2DE = 0;
				while true do
					if (FlatIdent_6E2DE == 0) then
						targetBillboard:Destroy();
						targetBillboard = nil;
						break;
					end
				end
			end
			break;
		end
	end
end
local function addFarmLine(a, b)
	local delta = b - a;
	if (delta.Magnitude < 0.1) then
		return;
	end
	local line = Instance.new("Part");
	line.Name = "RouteLine";
	line.Anchored = true;
	line.CanCollide = false;
	line.CanTouch = false;
	line.CanQuery = false;
	line.Material = Enum.Material.Neon;
	line.Color = Color3.fromRGB(40, 220, 255);
	line.Size = Vector3.new(0.25, 0.25, delta.Magnitude);
	line.CFrame = CFrame.lookAt((a + b) / 2, b);
	line.Parent = farmVisuals;
end
local function drawFarmRoute(waypoints, ore, part)
	clearFarmVisuals();
	if not farmShowRoute then
		return;
	end
	for i, waypoint in ipairs(waypoints) do
		local FlatIdent_2B679 = 0;
		local marker;
		while true do
			if (FlatIdent_2B679 == 0) then
				marker = Instance.new("Part");
				marker.Name = "RoutePoint";
				marker.Shape = Enum.PartType.Ball;
				marker.Anchored = true;
				FlatIdent_2B679 = 1;
			end
			if (2 == FlatIdent_2B679) then
				marker.Color = Color3.fromRGB(255, 190, 50);
				marker.Size = Vector3.new(0.55, 0.55, 0.55);
				marker.Position = waypoint.Position + Vector3.new(0, 0.35, 0);
				marker.Parent = farmVisuals;
				FlatIdent_2B679 = 3;
			end
			if (FlatIdent_2B679 == 1) then
				marker.CanCollide = false;
				marker.CanTouch = false;
				marker.CanQuery = false;
				marker.Material = Enum.Material.Neon;
				FlatIdent_2B679 = 2;
			end
			if (FlatIdent_2B679 == 3) then
				if (i > 1) then
					addFarmLine(waypoints[i - 1].Position, waypoint.Position);
				end
				break;
			end
		end
	end
	if (ore and part and part.Parent) then
		local FlatIdent_57C9C = 0;
		local billboardLabel;
		local billboardCorner;
		while true do
			if (FlatIdent_57C9C == 0) then
				targetHighlight = Instance.new("Highlight");
				targetHighlight.Adornee = ore;
				targetHighlight.FillColor = Color3.fromRGB(80, 255, 120);
				targetHighlight.OutlineColor = Color3.new(1, 1, 1);
				FlatIdent_57C9C = 1;
			end
			if (FlatIdent_57C9C == 3) then
				targetBillboard.Parent = gui;
				billboardLabel = Instance.new("TextLabel");
				billboardLabel.Size = UDim2.fromScale(1, 1);
				billboardLabel.BackgroundColor3 = Color3.fromRGB(24, 30, 38);
				FlatIdent_57C9C = 4;
			end
			if (2 == FlatIdent_57C9C) then
				targetBillboard.Adornee = part;
				targetBillboard.Size = UDim2.fromOffset(190, 34);
				targetBillboard.StudsOffset = Vector3.new(0, 3, 0);
				targetBillboard.AlwaysOnTop = true;
				FlatIdent_57C9C = 3;
			end
			if (FlatIdent_57C9C == 6) then
				billboardCorner.Parent = billboardLabel;
				break;
			end
			if (FlatIdent_57C9C == 1) then
				targetHighlight.FillTransparency = 0.55;
				targetHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
				targetHighlight.Parent = workspace;
				targetBillboard = Instance.new("BillboardGui");
				FlatIdent_57C9C = 2;
			end
			if (FlatIdent_57C9C == 4) then
				billboardLabel.BackgroundTransparency = 0.15;
				billboardLabel.TextColor3 = Color3.new(1, 1, 1);
				billboardLabel.TextScaled = true;
				billboardLabel.Font = Enum.Font.GothamBold;
				FlatIdent_57C9C = 5;
			end
			if (FlatIdent_57C9C == 5) then
				billboardLabel.Text = T("target", ore.Name);
				billboardLabel.Parent = targetBillboard;
				billboardCorner = Instance.new("UICorner");
				billboardCorner.CornerRadius = UDim.new(0, 7);
				FlatIdent_57C9C = 6;
			end
		end
	end
end
local function makePath(fromPosition, toPosition)
	local FlatIdent_59A4E = 0;
	local path;
	local ok;
	local _;
	local root;
	local humanoid;
	local rootClearance;
	local waypoints;
	local distance;
	while true do
		if (FlatIdent_59A4E == 0) then
			path = PathfindingService:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true,WaypointSpacing=4});
			ok = pcall(function()
				path:ComputeAsync(fromPosition, toPosition);
			end);
			if (not ok or (path.Status ~= Enum.PathStatus.Success)) then
				return;
			end
			FlatIdent_59A4E = 1;
		end
		if (3 == FlatIdent_59A4E) then
			for i = 2, #waypoints do
				distance += (waypoints[i].Position - waypoints[i - 1].Position).Magnitude
			end
			return path, waypoints, distance;
		end
		if (1 == FlatIdent_59A4E) then
			_, root, humanoid = farmCharacterParts();
			rootClearance = 3;
			if (root and humanoid) then
				rootClearance = humanoid.HipHeight + (root.Size.Y * 0.5);
			end
			FlatIdent_59A4E = 2;
		end
		if (FlatIdent_59A4E == 2) then
			waypoints = {};
			for _, waypoint in ipairs(path:GetWaypoints()) do
				local FlatIdent_6473 = 0;
				local p;
				local floorY;
				local routeY;
				while true do
					if (FlatIdent_6473 == 0) then
						p = waypoint.Position;
						floorY = math.max(p.Y, MIN_ROUTE_Y);
						FlatIdent_6473 = 1;
					end
					if (FlatIdent_6473 == 1) then
						routeY = floorY + rootClearance;
						table.insert(waypoints, {Position=Vector3.new(p.X, routeY, p.Z),Action=waypoint.Action});
						break;
					end
				end
			end
			distance = 0;
			FlatIdent_59A4E = 3;
		end
	end
end
local function makeApproachPath(rootPosition, ore, orePart, attemptNumber)
	local character = player.Character;
	local humanoid = character and character:FindFirstChildOfClass("Humanoid");
	local root = character and character:FindFirstChild("HumanoidRootPart");
	local clearance = 3;
	if (root and humanoid) then
		clearance = humanoid.HipHeight + (root.Size.Y * 0.5);
	end
	local rayParams = RaycastParams.new();
	rayParams.FilterType = Enum.RaycastFilterType.Exclude;
	rayParams.FilterDescendantsInstances = {character,ore,farmVisuals};
	rayParams.IgnoreWater = true;
	local towardPlayer = Vector3.new(rootPosition.X - orePart.Position.X, 0, rootPosition.Z - orePart.Position.Z);
	if (towardPlayer.Magnitude < 0.1) then
		towardPlayer = Vector3.new(1, 0, 0);
	end
	towardPlayer = towardPlayer.Unit;
	local side = ((attemptNumber == 1) and towardPlayer) or -towardPlayer;
	local perpendicular = Vector3.new(-side.Z, 0, side.X);
	local offsets = {(side * 7),((side * 11) + (perpendicular * 4)),((side * 11) - (perpendicular * 4))};
	local destinations = {};
	for _, offset in ipairs(offsets) do
		local sample = orePart.Position + offset;
		local floorHit = workspace:Raycast(sample + Vector3.new(0, 5, 0), Vector3.new(0, -28, 0), rayParams);
		if (floorHit and (floorHit.Normal.Y >= 0.45)) then
			table.insert(destinations, floorHit.Position + Vector3.new(0, clearance, 0));
		end
	end
	if (orePart:IsA("BasePart") and orePart.CanCollide) then
		table.insert(destinations, orePart.Position + Vector3.new(0, (orePart.Size.Y * 0.5) + clearance, 0));
	end
	if (#destinations == 0) then
		return nil;
	end
	local function gridAStar(goalPosition)
		local FlatIdent_71818 = 0;
		local cellSize;
		local bodySize;
		local directions;
		local key;
		local floorRoot;
		local edgeClear;
		local heuristic;
		local start;
		local open;
		local byKey;
		local closed;
		local best;
		while true do
			if (0 == FlatIdent_71818) then
				cellSize = 5;
				bodySize = Vector3.new(2.5, math.max(4, clearance * 1.7), 2.5);
				directions = {{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1}};
				key = nil;
				FlatIdent_71818 = 1;
			end
			if (1 == FlatIdent_71818) then
				function key(ix, iz)
					return tostring(ix) .. "," .. tostring(iz);
				end
				floorRoot = nil;
				function floorRoot(x, z, referenceRootY)
					local FlatIdent_2B812 = 0;
					local hit;
					local floorY;
					local y;
					while true do
						if (FlatIdent_2B812 == 3) then
							return Vector3.new(x, y, z);
						end
						if (FlatIdent_2B812 == 2) then
							y = hit.Position.Y + clearance;
							if (hit.Position.Y < MIN_ROUTE_Y) then
								y = MIN_ROUTE_Y + clearance;
							end
							FlatIdent_2B812 = 3;
						end
						if (FlatIdent_2B812 == 0) then
							hit = workspace:Raycast(Vector3.new(x, referenceRootY + 6, z), Vector3.new(0, -28, 0), rayParams);
							if (not hit or (hit.Normal.Y < 0.5)) then
								return nil;
							end
							FlatIdent_2B812 = 1;
						end
						if (FlatIdent_2B812 == 1) then
							floorY = referenceRootY - clearance;
							if (math.abs(hit.Position.Y - floorY) > 8) then
								return nil;
							end
							FlatIdent_2B812 = 2;
						end
					end
				end
				edgeClear = nil;
				FlatIdent_71818 = 2;
			end
			if (FlatIdent_71818 == 3) then
				open = {start};
				byKey = {[key(0, 0)]=start};
				closed = {};
				best = start;
				FlatIdent_71818 = 4;
			end
			if (FlatIdent_71818 == 2) then
				function edgeClear(a, b)
					local FlatIdent_782B8 = 0;
					local delta;
					while true do
						if (FlatIdent_782B8 == 0) then
							delta = b - a;
							return (delta.Magnitude < 0.1) or (workspace:Blockcast(CFrame.new(a), bodySize, delta, rayParams) == nil);
						end
					end
				end
				heuristic = nil;
				function heuristic(point)
					return (Vector3.new(point.X, 0, point.Z) - Vector3.new(goalPosition.X, 0, goalPosition.Z)).Magnitude;
				end
				start = {ix=0,iz=0,p=rootPosition,g=0,f=heuristic(rootPosition)};
				FlatIdent_71818 = 3;
			end
			if (FlatIdent_71818 == 4) then
				for expansion = 1, 650 do
					if (not farmRunning or isBroken(ore) or (#open == 0)) then
						break;
					end
					local bestIndex = 1;
					for i = 2, #open do
						if (open[i].f < open[bestIndex].f) then
							bestIndex = i;
						end
					end
					local current = table.remove(open, bestIndex);
					local currentKey = key(current.ix, current.iz);
					if not closed[currentKey] then
						closed[currentKey] = true;
						if (heuristic(current.p) < heuristic(best.p)) then
							best = current;
						end
						if (((current.p - goalPosition).Magnitude <= 7) and edgeClear(current.p, goalPosition)) then
							local FlatIdent_4C11 = 0;
							local chain;
							local item;
							local waypoints;
							local total;
							while true do
								if (FlatIdent_4C11 == 0) then
									chain = {};
									item = current;
									FlatIdent_4C11 = 1;
								end
								if (FlatIdent_4C11 == 2) then
									waypoints = {};
									total = 0;
									FlatIdent_4C11 = 3;
								end
								if (1 == FlatIdent_4C11) then
									while item do
										table.insert(chain, 1, item.p);
										item = item.parent;
									end
									table.insert(chain, goalPosition);
									FlatIdent_4C11 = 2;
								end
								if (FlatIdent_4C11 == 3) then
									for i, point in ipairs(chain) do
										local FlatIdent_81C0B = 0;
										while true do
											if (FlatIdent_81C0B == 0) then
												if (i > 1) then
													total += (point - chain[i - 1]).Magnitude
												end
												table.insert(waypoints, {Position=point,Action=Enum.PathWaypointAction.Walk});
												break;
											end
										end
									end
									return waypoints, total;
								end
							end
						end
						for _, dir in ipairs(directions) do
							local ix, iz = current.ix + dir[1], current.iz + dir[2];
							local k = key(ix, iz);
							if not closed[k] then
								local FlatIdent_3B79 = 0;
								local x;
								local z;
								local point;
								while true do
									if (FlatIdent_3B79 == 1) then
										point = floorRoot(x, z, current.p.Y);
										if (point and edgeClear(current.p, point)) then
											local FlatIdent_CE55 = 0;
											local g;
											local existing;
											while true do
												if (FlatIdent_CE55 == 1) then
													if (not existing or (g < existing.g)) then
														local FlatIdent_5E558 = 0;
														local neighbor;
														while true do
															if (0 == FlatIdent_5E558) then
																neighbor = {ix=ix,iz=iz,p=point,g=g,f=(g + heuristic(point)),parent=current};
																byKey[k] = neighbor;
																FlatIdent_5E558 = 1;
															end
															if (FlatIdent_5E558 == 1) then
																table.insert(open, neighbor);
																break;
															end
														end
													end
													break;
												end
												if (FlatIdent_CE55 == 0) then
													g = current.g + (point - current.p).Magnitude;
													existing = byKey[k];
													FlatIdent_CE55 = 1;
												end
											end
										end
										break;
									end
									if (FlatIdent_3B79 == 0) then
										x = rootPosition.X + (ix * cellSize);
										z = rootPosition.Z + (iz * cellSize);
										FlatIdent_3B79 = 1;
									end
								end
							end
						end
						if ((expansion % 30) == 0) then
							task.wait();
						end
					end
				end
				return nil;
			end
		end
	end
	local results = {};
	local pending = #destinations + 1;
	task.spawn(function()
		local ok, waypoints, distance = pcall(gridAStar, destinations[1]);
		if (ok and waypoints and (#waypoints > 0)) then
			table.insert(results, {path=nil,waypoints=waypoints,distance=distance});
		end
		pending -= 1
	end);
	for _, destination in ipairs(destinations) do
		task.spawn(function()
			local ok, path, waypoints, distance = pcall(makePath, rootPosition, destination);
			if (ok and path and waypoints and (#waypoints > 0)) then
				table.insert(results, {path=path,waypoints=waypoints,distance=distance});
			end
			pending -= 1
		end);
	end
	while pending > 0 do
		task.wait();
	end
	local best;
	for _, result in ipairs(results) do
		if (not best or (result.distance < best.distance)) then
			best = result;
		end
	end
	if best then
		return best.path, best.waypoints, best.distance;
	end
	return nil;
end
local function hasClearLineToOre(ore, part, root)
	if (not ore or not part or not root) then
		return false;
	end
	local origin = root.Position;
	local direction = part.Position - origin;
	local params = RaycastParams.new();
	params.FilterType = Enum.RaycastFilterType.Exclude;
	params.FilterDescendantsInstances = {player.Character,farmVisuals};
	params.IgnoreWater = true;
	local hit = workspace:Raycast(origin, direction, params);
	return (hit == nil) or (hit.Instance == part) or hit.Instance:IsDescendantOf(ore);
end
local function isInSpecialOreZone(position)
	local FlatIdent_288A9 = 0;
	while true do
		if (FlatIdent_288A9 == 0) then
			for _, zone in ipairs(specialOreZones) do
				if ((position - zone).Magnitude <= SPECIAL_ORE_RADIUS) then
					return true;
				end
			end
			return false;
		end
	end
end
local followFarmPath;
local function moveDirectToCorridorPoint(point, ore)
	local FlatIdent_2B80F = 0;
	local _;
	local root;
	local humanoid;
	local done;
	local lastPosition;
	local lastProgress;
	local lastCommand;
	while true do
		if (FlatIdent_2B80F == 3) then
			lastCommand = os.clock();
			humanoid:MoveTo(point);
			FlatIdent_2B80F = 4;
		end
		if (FlatIdent_2B80F == 0) then
			_, root, humanoid = farmCharacterParts();
			if (not root or not humanoid) then
				return false;
			end
			FlatIdent_2B80F = 1;
		end
		if (FlatIdent_2B80F == 2) then
			lastPosition = root.Position;
			lastProgress = os.clock();
			FlatIdent_2B80F = 3;
		end
		if (FlatIdent_2B80F == 4) then
			while farmRunning and not done() and (not ore or not isBroken(ore)) do
				local FlatIdent_EF32 = 0;
				while true do
					if (0 == FlatIdent_EF32) then
						if (ore and not farmSelected[ore.Name]) then
							return false;
						end
						if (not root.Parent or not humanoid.Parent) then
							return false;
						end
						FlatIdent_EF32 = 1;
					end
					if (FlatIdent_EF32 == 1) then
						if ((root.Position - lastPosition).Magnitude >= 0.35) then
							local FlatIdent_1E709 = 0;
							while true do
								if (FlatIdent_1E709 == 0) then
									lastPosition = root.Position;
									lastProgress = os.clock();
									break;
								end
							end
						elseif ((os.clock() - lastProgress) >= 1) then
							local FlatIdent_74C68 = 0;
							while true do
								if (FlatIdent_74C68 == 2) then
									lastCommand = os.clock();
									break;
								end
								if (1 == FlatIdent_74C68) then
									humanoid:MoveTo(point);
									lastProgress = os.clock();
									FlatIdent_74C68 = 2;
								end
								if (FlatIdent_74C68 == 0) then
									humanoid.Jump = true;
									humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
									FlatIdent_74C68 = 1;
								end
							end
						end
						if ((os.clock() - lastCommand) >= 3) then
							humanoid:MoveTo(point);
							lastCommand = os.clock();
						end
						FlatIdent_EF32 = 2;
					end
					if (FlatIdent_EF32 == 2) then
						task.wait(0.05);
						break;
					end
				end
			end
			return farmRunning and done() and (not ore or not isBroken(ore));
		end
		if (1 == FlatIdent_2B80F) then
			done = nil;
			function done()
				local delta = root.Position - point;
				return (Vector3.new(delta.X, 0, delta.Z).Magnitude <= 4.5) and (math.abs(delta.Y) <= 12);
			end
			FlatIdent_2B80F = 2;
		end
	end
end
local function walkSpecialCorridor(ore)
	local FlatIdent_21D3 = 0;
	while true do
		if (FlatIdent_21D3 == 0) then
			setFarmStatus("statusBuildingAnchor");
			clearFarmVisuals();
			FlatIdent_21D3 = 1;
		end
		if (FlatIdent_21D3 == 1) then
			if farmShowRoute then
				local displayPoints = {};
				for _, point in ipairs(specialCorridor) do
					table.insert(displayPoints, {Position=getMovePointAboveGround(point),Action=Enum.PathWaypointAction.Walk});
				end
				drawFarmRoute(displayPoints, ore, targetPart(ore));
			end
			if (specialCorridorProgress == 1) then
				local FlatIdent_7AC3E = 0;
				local entrance;
				while true do
					if (0 == FlatIdent_7AC3E) then
						entrance = getMovePointAboveGround(specialCorridor[1]);
						for attempt = 1, 2 do
							local _, root = farmCharacterParts();
							if not root then
								return false;
							end
							local delta = root.Position - entrance;
							if (Vector3.new(delta.X, 0, delta.Z).Magnitude <= 6) then
								break;
							end
							local path, waypoints = makePath(root.Position, entrance);
							if (path and waypoints and (#waypoints > 0)) then
								local FlatIdent_2FEBD = 0;
								while true do
									if (FlatIdent_2FEBD == 0) then
										drawFarmRoute(waypoints, ore, targetPart(ore));
										followFarmPath(path, waypoints, ore);
										break;
									end
								end
							end
							if (attempt == 2) then
								local _, afterRoot = farmCharacterParts();
								if (not afterRoot or ((Vector3.new(afterRoot.Position.X - entrance.X, 0, afterRoot.Position.Z - entrance.Z)).Magnitude > 8)) then
									return false;
								end
							end
						end
						break;
					end
				end
			end
			FlatIdent_21D3 = 2;
		end
		if (FlatIdent_21D3 == 2) then
			while specialCorridorProgress <= #specialCorridor do
				local FlatIdent_1F68E = 0;
				local point;
				while true do
					if (0 == FlatIdent_1F68E) then
						point = getMovePointAboveGround(specialCorridor[specialCorridorProgress]);
						if (not farmRunning or isBroken(ore) or not farmSelected[ore.Name]) then
							return false;
						end
						FlatIdent_1F68E = 1;
					end
					if (FlatIdent_1F68E == 2) then
						specialCorridorProgress += 1
						break;
					end
					if (1 == FlatIdent_1F68E) then
						setFarmStatus("statusWalkingPoints", specialCorridorProgress, #specialCorridor);
						if not moveDirectToCorridorPoint(point, ore) then
							return false;
						end
						FlatIdent_1F68E = 2;
					end
				end
			end
			return farmRunning and not isBroken(ore);
		end
	end
end
local function hasPendingSpecialIron()
	if not farmSelected["Iron Ore"] then
		return false;
	end
	for _, object in ipairs(workspace:GetDescendants()) do
		if ((object.Name == "Iron Ore") and (object:IsA("Model") or object:IsA("BasePart")) and not isBroken(object)) then
			local part = targetPart(object);
			if (part and (part.Position.Y >= MIN_ORE_Y) and isInSpecialOreZone(part.Position) and ((minedIgnoreUntil[object] or 0) <= os.clock())) then
				return true;
			end
		end
	end
	return false;
end
local function walkOutOfSpecialCave()
	setFarmStatus("statusExitBuilding");
	local _, root = farmCharacterParts();
	if not root then
		return false;
	end
	if (specialCorridorExitProgress == #specialCorridor) then
		local FlatIdent_6E54 = 0;
		local lastPoint;
		while true do
			if (0 == FlatIdent_6E54) then
				lastPoint = getMovePointAboveGround(specialCorridor[#specialCorridor]);
				if ((root.Position - lastPoint).Magnitude > 7) then
					local FlatIdent_2F54B = 0;
					local path;
					local waypoints;
					while true do
						if (FlatIdent_2F54B == 0) then
							path, waypoints = makePath(root.Position, lastPoint);
							if (not path or not waypoints or (#waypoints == 0)) then
								return false;
							end
							FlatIdent_2F54B = 1;
						end
						if (FlatIdent_2F54B == 1) then
							drawFarmRoute(waypoints, nil, nil);
							if not followFarmPath(path, waypoints, nil) then
								return false;
							end
							break;
						end
					end
				end
				break;
			end
		end
	end
	for index = specialCorridorExitProgress, 1, -1 do
		local FlatIdent_22B90 = 0;
		local point;
		while true do
			if (FlatIdent_22B90 == 0) then
				point = getMovePointAboveGround(specialCorridor[index]);
				setFarmStatus("statusExiting", (#specialCorridor - index) + 1, #specialCorridor);
				FlatIdent_22B90 = 1;
			end
			if (FlatIdent_22B90 == 1) then
				if not moveDirectToCorridorPoint(point, nil) then
					return false;
				end
				specialCorridorExitProgress = index - 1;
				break;
			end
		end
	end
	specialCorridorProgress = 1;
	specialCorridorExitProgress = #specialCorridor;
	return true;
end
local function findNearestFarmOre()
	local FlatIdent_78DE1 = 0;
	local _;
	local root;
	local bestOre;
	local bestPart;
	local bestDistance;
	local fallbackOre;
	local fallbackPart;
	local fallbackDistance;
	while true do
		if (FlatIdent_78DE1 == 1) then
			bestOre, bestPart, bestDistance = nil;
			fallbackOre, fallbackPart, fallbackDistance = nil;
			FlatIdent_78DE1 = 2;
		end
		if (FlatIdent_78DE1 == 2) then
			for _, object in ipairs(workspace:GetDescendants()) do
				if (farmSelected[object.Name] and (object:IsA("Model") or object:IsA("BasePart")) and not isBroken(object) and ((minedIgnoreUntil[object] or 0) <= os.clock())) then
					local FlatIdent_586FF = 0;
					local part;
					while true do
						if (FlatIdent_586FF == 0) then
							part = targetPart(object);
							if (part and part.Parent and not isBroken(object) and (part.Position.Y >= MIN_ORE_Y)) then
								local FlatIdent_8BBE3 = 0;
								local directDistance;
								while true do
									if (0 == FlatIdent_8BBE3) then
										directDistance = (root.Position - part.Position).Magnitude;
										if (not fallbackDistance or (directDistance < fallbackDistance)) then
											fallbackOre, fallbackPart, fallbackDistance = object, part, directDistance;
										end
										FlatIdent_8BBE3 = 1;
									end
									if (FlatIdent_8BBE3 == 1) then
										if (not bestDistance or (directDistance < bestDistance)) then
											bestOre, bestPart, bestDistance = object, part, directDistance;
										end
										break;
									end
								end
							end
							break;
						end
					end
				end
			end
			return bestOre or fallbackOre, bestPart or fallbackPart;
		end
		if (FlatIdent_78DE1 == 0) then
			_, root = farmCharacterParts();
			if not root then
				return;
			end
			FlatIdent_78DE1 = 1;
		end
	end
end
function followFarmPath(path, waypoints, ore)
	local _, root, humanoid = farmCharacterParts();
	if (not root or not humanoid or (#waypoints == 0)) then
		return false;
	end
	local blocked = false;
	local index = 1;
	local lastCommand = 0;
	local lastPosition = root.Position;
	local lastProgress = os.clock();
	local lastJump = 0;
	local recoveryAttempts = 0;
	local connection;
	if (path and path.Blocked) then
		connection = path.Blocked:Connect(function(blockedIndex)
			if (blockedIndex >= index) then
				blocked = true;
			end
		end);
	end
	local function cleanup(result)
		if connection then
			connection:Disconnect();
		end
		return result;
	end
	while farmRunning and (index <= #waypoints) do
		if (blocked or (ore and (isBroken(ore) or not farmSelected[ore.Name]))) then
			return cleanup(false);
		end
		local waypoint = waypoints[index];
		if ((root.Position - waypoint.Position).Magnitude <= ARRIVAL_DISTANCE) then
			local FlatIdent_4415B = 0;
			while true do
				if (FlatIdent_4415B == 0) then
					index += 1
					if (index <= #waypoints) then
						local FlatIdent_21608 = 0;
						local nextWaypoint;
						while true do
							if (FlatIdent_21608 == 0) then
								nextWaypoint = waypoints[index];
								if (nextWaypoint.Action == Enum.PathWaypointAction.Jump) then
									humanoid.Jump = true;
								end
								FlatIdent_21608 = 1;
							end
							if (FlatIdent_21608 == 1) then
								humanoid:MoveTo(nextWaypoint.Position);
								lastCommand = os.clock();
								break;
							end
						end
					end
					break;
				end
			end
		else
			local FlatIdent_2AA0C = 0;
			while true do
				if (FlatIdent_2AA0C == 0) then
					if (lastCommand == 0) then
						humanoid:MoveTo(waypoint.Position);
						lastCommand = os.clock();
					elseif ((os.clock() - lastCommand) >= 3) then
						local FlatIdent_1135 = 0;
						while true do
							if (FlatIdent_1135 == 0) then
								humanoid:MoveTo(waypoint.Position);
								lastCommand = os.clock();
								break;
							end
						end
					end
					if ((root.Position - lastPosition).Magnitude >= 0.5) then
						local FlatIdent_8F979 = 0;
						while true do
							if (FlatIdent_8F979 == 1) then
								recoveryAttempts = 0;
								break;
							end
							if (0 == FlatIdent_8F979) then
								lastPosition = root.Position;
								lastProgress = os.clock();
								FlatIdent_8F979 = 1;
							end
						end
					elseif ((os.clock() - lastProgress) > 1.1) then
						local FlatIdent_57C6F = 0;
						while true do
							if (FlatIdent_57C6F == 1) then
								if ((os.clock() - lastJump) >= 0.8) then
									local FlatIdent_27069 = 0;
									while true do
										if (FlatIdent_27069 == 1) then
											lastJump = os.clock();
											break;
										end
										if (FlatIdent_27069 == 0) then
											humanoid.Jump = true;
											humanoid:ChangeState(Enum.HumanoidStateType.Jumping);
											FlatIdent_27069 = 1;
										end
									end
								end
								lastProgress = os.clock();
								FlatIdent_57C6F = 2;
							end
							if (0 == FlatIdent_57C6F) then
								recoveryAttempts += 1
								humanoid:MoveTo(waypoint.Position);
								FlatIdent_57C6F = 1;
							end
							if (2 == FlatIdent_57C6F) then
								if (recoveryAttempts >= 4) then
									return cleanup(false);
								end
								break;
							end
						end
					end
					break;
				end
			end
		end
		task.wait(0.05);
	end
	return cleanup(farmRunning and not blocked and (index > #waypoints));
end
local function walkToOre(ore)
	local FlatIdent_F5A6 = 0;
	local part;
	local useAnchors;
	local directAttempts;
	while true do
		if (FlatIdent_F5A6 == 2) then
			directAttempts = 0;
			while farmRunning and farmSelected[ore.Name] and not isBroken(ore) do
				part = targetPart(ore);
				local _, root = farmCharacterParts();
				if (not part or not root) then
					return false;
				end
				local distanceToOre = (root.Position - part.Position).Magnitude;
				if ((distanceToOre <= MINE_RANGE) and hasClearLineToOre(ore, part, root)) then
					return true;
				end
				if (directAttempts < 2) then
					local FlatIdent_5881D = 0;
					local path;
					local waypoints;
					while true do
						if (FlatIdent_5881D == 1) then
							path, waypoints = makeApproachPath(root.Position, ore, part, directAttempts);
							if (waypoints and (#waypoints > 0)) then
								local FlatIdent_37CFB = 0;
								local moved;
								local _;
								local currentRoot;
								local currentPart;
								while true do
									if (FlatIdent_37CFB == 1) then
										_, currentRoot = farmCharacterParts();
										currentPart = targetPart(ore);
										FlatIdent_37CFB = 2;
									end
									if (2 == FlatIdent_37CFB) then
										if ((moved == false) and currentRoot and currentPart and ((currentRoot.Position - currentPart.Position).Magnitude <= MINE_RANGE) and hasClearLineToOre(ore, currentPart, currentRoot)) then
											return true;
										end
										break;
									end
									if (FlatIdent_37CFB == 0) then
										drawFarmRoute(waypoints, ore, part);
										moved = followFarmPath(path, waypoints, ore);
										FlatIdent_37CFB = 1;
									end
								end
							else
								setFarmStatus("statusNoDirectPath", ore.Name);
							end
							FlatIdent_5881D = 2;
						end
						if (FlatIdent_5881D == 2) then
							task.wait(ROUTE_RETRY_PAUSE);
							continue;
							break;
						end
						if (FlatIdent_5881D == 0) then
							directAttempts += 1
							setFarmStatus("statusBuildingDirect", ore.Name, directAttempts);
							FlatIdent_5881D = 1;
						end
					end
				end
				setFarmStatus("statusFailedPath", ore.Name);
				return false;
			end
			FlatIdent_F5A6 = 3;
		end
		if (FlatIdent_F5A6 == 3) then
			return false;
		end
		if (FlatIdent_F5A6 == 1) then
			if (useAnchors and (specialCorridorProgress <= #specialCorridor)) then
				if not walkSpecialCorridor(ore) then
					return false;
				end
			end
			if useAnchors then
				specialIronRunActive = true;
			end
			FlatIdent_F5A6 = 2;
		end
		if (FlatIdent_F5A6 == 0) then
			part = targetPart(ore);
			useAnchors = (ore.Name == "Iron Ore") and part and isInSpecialOreZone(part.Position);
			FlatIdent_F5A6 = 1;
		end
	end
end
local function getFirstSlotTool()
	local character = player.Character;
	local backpack = player:FindFirstChildOfClass("Backpack");
	if character then
		for _, item in ipairs(character:GetChildren()) do
			if (item:IsA("Tool") and (item:GetAttribute("HotbarSlot") == 1)) then
				return item;
			end
		end
	end
	if backpack then
		for _, item in ipairs(backpack:GetChildren()) do
			if (item:IsA("Tool") and (item:GetAttribute("HotbarSlot") == 1)) then
				return item;
			end
		end
	end
	return (character and character:FindFirstChildOfClass("Tool")) or (backpack and backpack:FindFirstChildOfClass("Tool"));
end
local function mineOre(ore)
	local FlatIdent_8EDE3 = 0;
	local character;
	local root;
	local humanoid;
	local tool;
	local equipStart;
	local startTime;
	while true do
		if (FlatIdent_8EDE3 == 0) then
			character, root, humanoid = farmCharacterParts();
			tool = getFirstSlotTool();
			if (not character or not root or not humanoid) then
				local FlatIdent_57334 = 0;
				while true do
					if (0 == FlatIdent_57334) then
						setFarmStatus("statusCharNotReady");
						return false;
					end
				end
			end
			if not tool then
				local FlatIdent_9715A = 0;
				while true do
					if (FlatIdent_9715A == 0) then
						setFarmStatus("statusNoTool");
						return false;
					end
				end
			end
			FlatIdent_8EDE3 = 1;
		end
		if (FlatIdent_8EDE3 == 3) then
			if (farmRunning and ((os.clock() - startTime) >= MINE_SECONDS_PER_ORE)) then
				return true;
			end
			return false;
		end
		if (FlatIdent_8EDE3 == 1) then
			humanoid:EquipTool(tool);
			equipStart = os.clock();
			while farmRunning and (tool.Parent ~= character) and ((os.clock() - equipStart) < 3) do
				task.wait(0.05);
			end
			if (tool.Parent ~= character) then
				local FlatIdent_84A3A = 0;
				while true do
					if (FlatIdent_84A3A == 0) then
						setFarmStatus("statusEquipFailed");
						return false;
					end
				end
			end
			FlatIdent_8EDE3 = 2;
		end
		if (FlatIdent_8EDE3 == 2) then
			startTime = os.clock();
			while farmRunning and not isBroken(ore) and ((os.clock() - startTime) < MINE_SECONDS_PER_ORE) do
				local part = targetPart(ore);
				if (not part or ((root.Position - part.Position).Magnitude > MINE_RANGE)) then
					return false;
				end
				if not tool.Enabled then
					task.wait(0.1);
				else
					local ok, err = pcall(function()
						tool:Activate();
					end);
					if not ok then
						local FlatIdent_52AD = 0;
						while true do
							if (FlatIdent_52AD == 0) then
								warn("Tool:Activate failed:", err);
								setFarmStatus("statusToolError");
								FlatIdent_52AD = 1;
							end
							if (FlatIdent_52AD == 1) then
								return false;
							end
						end
					end
					task.wait(0.2);
					pcall(function()
						tool:Deactivate();
					end);
					task.wait(0.1);
					if isBroken(ore) then
						depletedOres[ore] = true;
						break;
					end
				end
			end
			pcall(function()
				tool:Deactivate();
			end);
			if isBroken(ore) then
				return true;
			end
			FlatIdent_8EDE3 = 3;
		end
	end
end
local autoFarm = createPage("autoFarm", 5);
local statusRow = Instance.new("Frame");
statusRow.Size = UDim2.new(1, -4, 0, 48);
statusRow.BackgroundColor3 = COLORS.row;
statusRow.Parent = autoFarm;
corner(statusRow, 8);
farmStatusLabel = label(statusRow, T("statusStopped"), 13, COLORS.muted);
farmStatusLabel.Position = UDim2.fromOffset(12, 0);
farmStatusLabel.Size = UDim2.new(1, -24, 1, 0);
local startRow = makeRow(autoFarm, "autoFarmRow", "autoFarmRowDesc");
local startButton = Instance.new("TextButton");
startButton.Size = UDim2.fromOffset(90, 30);
startButton.Position = UDim2.new(1, -102, 0.5, -15);
startButton.BackgroundColor3 = Color3.fromRGB(45, 145, 90);
startButton.Text = T("start");
startButton.TextColor3 = Color3.new(1, 1, 1);
startButton.TextSize = 13;
startButton.Font = Enum.Font.GothamBold;
startButton.Parent = startRow;
corner(startButton, 7);
local routeRow = makeRow(autoFarm, "routeEsp", "routeEspDesc");
local routeButton = Instance.new("TextButton");
routeButton.Size = UDim2.fromOffset(90, 30);
routeButton.Position = UDim2.new(1, -102, 0.5, -15);
routeButton.BackgroundColor3 = COLORS.accent;
routeButton.Text = T("on");
routeButton.TextColor3 = Color3.fromRGB(25, 28, 38);
routeButton.TextSize = 13;
routeButton.Font = Enum.Font.GothamBold;
routeButton.Parent = routeRow;
corner(routeButton, 7);
local farmListHeader = label(autoFarm, T("oresToMine"), 13, COLORS.text, Enum.Font.GothamBold);
farmListHeader.Size = UDim2.new(1, -4, 0, 24);
farmListHeader.TextXAlignment = Enum.TextXAlignment.Left;
registerText(farmListHeader, "oresToMine");
local farmListFrame = Instance.new("Frame");
farmListFrame.Size = UDim2.new(1, -4, 0, #farmOreNames * 45);
farmListFrame.BackgroundColor3 = COLORS.row;
farmListFrame.Parent = autoFarm;
corner(farmListFrame, 8);
local farmListLayout = Instance.new("UIListLayout");
farmListLayout.Padding = UDim.new(0, 4);
farmListLayout.Parent = farmListFrame;
local farmListPadding = Instance.new("UIPadding");
farmListPadding.PaddingTop = UDim.new(0, 6);
farmListPadding.PaddingLeft = UDim.new(0, 6);
farmListPadding.PaddingRight = UDim.new(0, 6);
farmListPadding.PaddingBottom = UDim.new(0, 6);
farmListPadding.Parent = farmListFrame;
for _, oreName in ipairs(farmOreNames) do
	local FlatIdent_618E5 = 0;
	local row;
	local textLabel;
	local toggleBtn;
	local thumb;
	local isToggled;
	local updateToggleUI;
	while true do
		if (6 == FlatIdent_618E5) then
			function updateToggleUI()
				local FlatIdent_1D384 = 0;
				local goalPos;
				local goalColor;
				while true do
					if (FlatIdent_1D384 == 0) then
						goalPos = (isToggled and UDim2.new(1, -18, 0.5, -8)) or UDim2.new(0, 2, 0.5, -8);
						goalColor = (isToggled and Color3.fromRGB(45, 145, 90)) or Color3.fromRGB(100, 105, 115);
						FlatIdent_1D384 = 1;
					end
					if (FlatIdent_1D384 == 1) then
						TweenService:Create(toggleBtn, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {BackgroundColor3=goalColor}):Play();
						TweenService:Create(thumb, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {Position=goalPos}):Play();
						break;
					end
				end
			end
			updateToggleUI();
			toggleBtn.MouseButton1Click:Connect(function()
				local FlatIdent_1A2FD = 0;
				while true do
					if (FlatIdent_1A2FD == 1) then
						updateToggleUI();
						break;
					end
					if (FlatIdent_1A2FD == 0) then
						isToggled = not isToggled;
						farmSelected[oreName] = isToggled;
						FlatIdent_1A2FD = 1;
					end
				end
			end);
			break;
		end
		if (FlatIdent_618E5 == 2) then
			toggleBtn = Instance.new("TextButton");
			toggleBtn.Size = UDim2.fromOffset(40, 20);
			toggleBtn.Position = UDim2.new(1, -52, 0.5, -10);
			toggleBtn.BackgroundColor3 = Color3.fromRGB(45, 145, 90);
			FlatIdent_618E5 = 3;
		end
		if (FlatIdent_618E5 == 0) then
			row = Instance.new("Frame");
			row.Size = UDim2.new(1, 0, 0, 38);
			row.BackgroundColor3 = Color3.fromRGB(51, 60, 73);
			row.Parent = farmListFrame;
			FlatIdent_618E5 = 1;
		end
		if (3 == FlatIdent_618E5) then
			toggleBtn.Text = "";
			toggleBtn.AutoButtonColor = false;
			toggleBtn.Parent = row;
			corner(toggleBtn, 10);
			FlatIdent_618E5 = 4;
		end
		if (FlatIdent_618E5 == 5) then
			thumb.Parent = toggleBtn;
			corner(thumb, 10);
			isToggled = farmSelected[oreName] == true;
			updateToggleUI = nil;
			FlatIdent_618E5 = 6;
		end
		if (4 == FlatIdent_618E5) then
			thumb = Instance.new("Frame");
			thumb.Size = UDim2.fromOffset(16, 16);
			thumb.Position = UDim2.new(1, -18, 0.5, -8);
			thumb.BackgroundColor3 = Color3.new(1, 1, 1);
			FlatIdent_618E5 = 5;
		end
		if (FlatIdent_618E5 == 1) then
			corner(row, 6);
			textLabel = label(row, oreName, 13, Color3.new(1, 1, 1), Enum.Font.Gotham);
			textLabel.Position = UDim2.fromOffset(12, 0);
			textLabel.Size = UDim2.new(1, -60, 1, 0);
			FlatIdent_618E5 = 2;
		end
	end
end
routeButton.Activated:Connect(function()
	farmShowRoute = not farmShowRoute;
	routeButton.Text = (farmShowRoute and T("on")) or T("off");
	routeButton.BackgroundColor3 = (farmShowRoute and COLORS.accent) or Color3.fromRGB(75, 77, 86);
	routeButton.TextColor3 = (farmShowRoute and Color3.fromRGB(25, 28, 38)) or COLORS.text;
	if not farmShowRoute then
		clearFarmVisuals();
	end
end);
startButton.Activated:Connect(function()
	local FlatIdent_3E900 = 0;
	while true do
		if (FlatIdent_3E900 == 0) then
			farmRunning = not farmRunning;
			if not farmRunning then
				local FlatIdent_6DBD5 = 0;
				while true do
					if (FlatIdent_6DBD5 == 2) then
						startButton.BackgroundColor3 = Color3.fromRGB(45, 145, 90);
						return;
					end
					if (FlatIdent_6DBD5 == 0) then
						currentOre = nil;
						clearFarmVisuals();
						FlatIdent_6DBD5 = 1;
					end
					if (FlatIdent_6DBD5 == 1) then
						setFarmStatus("statusStopped");
						startButton.Text = T("start");
						FlatIdent_6DBD5 = 2;
					end
				end
			end
			FlatIdent_3E900 = 1;
		end
		if (FlatIdent_3E900 == 1) then
			startButton.Text = T("stop");
			startButton.BackgroundColor3 = Color3.fromRGB(170, 70, 70);
			FlatIdent_3E900 = 2;
		end
		if (FlatIdent_3E900 == 2) then
			task.spawn(function()
				while farmRunning do
					local FlatIdent_5ED70 = 0;
					local ore;
					local part;
					local reached;
					local _;
					local root;
					while true do
						if (FlatIdent_5ED70 == 0) then
							if (specialIronRunActive and not hasPendingSpecialIron()) then
								if not walkOutOfSpecialCave() then
									local FlatIdent_7C675 = 0;
									while true do
										if (FlatIdent_7C675 == 1) then
											continue;
											break;
										end
										if (FlatIdent_7C675 == 0) then
											setFarmStatus("statusExitNotCompleted");
											task.wait(0.5);
											FlatIdent_7C675 = 1;
										end
									end
								else
									specialIronRunActive = false;
								end
							end
							setFarmStatus("statusBuildingRoute");
							ore, part = findNearestFarmOre();
							FlatIdent_5ED70 = 1;
						end
						if (FlatIdent_5ED70 == 2) then
							clearFarmVisuals();
							reached = walkToOre(ore);
							_, root = farmCharacterParts();
							FlatIdent_5ED70 = 3;
						end
						if (FlatIdent_5ED70 == 1) then
							if not ore then
								local FlatIdent_3E230 = 0;
								while true do
									if (FlatIdent_3E230 == 2) then
										continue;
										break;
									end
									if (FlatIdent_3E230 == 0) then
										currentOre = nil;
										clearFarmVisuals();
										FlatIdent_3E230 = 1;
									end
									if (FlatIdent_3E230 == 1) then
										setFarmStatus("statusNoOre");
										task.wait(1);
										FlatIdent_3E230 = 2;
									end
								end
							end
							currentOre = ore;
							setFarmStatus("statusGoingTo", ore.Name);
							FlatIdent_5ED70 = 2;
						end
						if (FlatIdent_5ED70 == 3) then
							part = targetPart(ore);
							if (reached and not isBroken(ore) and root and part and ((root.Position - part.Position).Magnitude <= MINE_RANGE) and hasClearLineToOre(ore, part, root)) then
								setFarmStatus("statusMining", ore.Name);
								if mineOre(ore) then
									if isBroken(ore) then
										depletedOres[ore] = true;
										minedIgnoreUntil[ore] = math.huge;
									else
										minedIgnoreUntil[ore] = os.clock() + ORE_IGNORE_SECONDS;
									end
								elseif isBroken(ore) then
									local FlatIdent_26896 = 0;
									while true do
										if (FlatIdent_26896 == 0) then
											depletedOres[ore] = true;
											minedIgnoreUntil[ore] = math.huge;
											break;
										end
									end
								else
									minedIgnoreUntil[ore] = os.clock() + ORE_IGNORE_SECONDS;
								end
							elseif isBroken(ore) then
								depletedOres[ore] = true;
							else
								local FlatIdent_23D60 = 0;
								while true do
									if (0 == FlatIdent_23D60) then
										setFarmStatus("statusRouteNotCompleted");
										task.wait(0.5);
										break;
									end
								end
							end
							task.wait(0.1);
							break;
						end
					end
				end
			end);
			break;
		end
	end
end);
showPage("visuals");
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	local FlatIdent_7ED16 = 0;
	while true do
		if (FlatIdent_7ED16 == 0) then
			if gameProcessed then
				return;
			end
			if ((input.KeyCode == Enum.KeyCode.LeftAlt) and (UserInputService:GetFocusedTextBox() == nil)) then
				gui.Enabled = not gui.Enabled;
			end
			break;
		end
	end
end);
gui.Destroying:Connect(function()
	setFullbright(false);
	setJesus(false);
	setNoBoulders(false);
	setNoAncientGate(false);
	setNoclip(false);
	if spinAuraEnabled then
		setSpinAura(false);
	end
	if aimFovEnabled then
		setAimFov(false);
	end
	setHitboxExpander(false);
	setTargetDisplay(false);
	clearSpinAuraRing();
	clearOreEsp();
	farmRunning = false;
	clearFarmVisuals();
	if farmVisuals then
		farmVisuals:Destroy();
	end
end);