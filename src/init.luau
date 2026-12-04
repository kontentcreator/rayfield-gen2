-- Apollo V2 adapter over the Rayfield Gen2 public API.
-- Rayfield Gen2 remains a separate dependency in ../rayfield-gen2-main/src.

local ApolloV2 = {}
ApolloV2.__index = ApolloV2

local function first(info, ...)
	if type(info) ~= "table" then return nil end
	for index = 1, select("#", ...) do
		local value = info[select(index, ...)]
		if value ~= nil then return value end
	end
	return nil
end

local function normalize(firstArg, secondArg)
	if type(firstArg) == "table" then
		return firstArg, first(firstArg, "Id", "Flag")
	end
	return secondArg or {}, first(firstArg and {Id = firstArg}, "Id")
end

local function controlProps(info, id)
	local props = {
		name = first(info, "name", "Name", "Text") or tostring(id or "Option"),
		description = first(info, "description", "Description", "Tooltip"),
		icon = first(info, "icon", "Icon"),
		forgetState = first(info, "forgetState", "ForgetState"),
	}
	local flag = first(info, "flag", "Flag", "Id") or id
	if flag ~= nil then props.flag = tostring(flag) end
	return props
end

local function decorateControl(control)
	if type(control) ~= "table" then return control end
	if type(control.Set) == "function" and type(control.SetValue) ~= "function" then
		function control:SetValue(value, skipCallback)
			return self:Set(value, skipCallback)
		end
	end
	if type(control.Lock) == "function" and type(control.SetDisabled) ~= "function" then
		function control:SetDisabled(disabled)
			if disabled then self:Lock("Disabled") else self:Unlock() end
			return self
		end
	end
	return control
end

local function addNative(host, kind, properties)
	local method = host["Create" .. kind]
	local result
	if type(method) == "function" then
		result = method(host, properties)
	elseif type(host._add) == "function" then
		result = host:_add(string.lower(kind), properties)
	else
		error("Rayfield Gen2 does not expose Create" .. kind .. " on this container", 2)
	end
	return decorateControl(result)
end

local function makeControl(host, kind, firstArg, secondArg, transform)
	local info, id = normalize(firstArg, secondArg)
	local properties = controlProps(info, id)
	for key, value in pairs(transform(info, id) or {}) do
		properties[key] = value
	end
	return addNative(host, kind, properties)
end

local function decorateHost(host)
	if host._apolloV2Decorated then return host end
	host._apolloV2Decorated = true

	function host:AddGroupbox(info)
		local name = type(info) == "table" and first(info, "name", "Name", "Text") or info
		self:CreateSection({name = tostring(name or "Options")})
		return self
	end
	local function addColumnGroupbox(host, info)
		local name = type(info) == "table" and first(info, "name", "Name", "Text") or info
		local row = host._apolloGroupboxRow
		if not row then
			row = host:CreateGroup({direction = "row"})
			host._apolloGroupboxRow = row
		end
		local column = decorateHost(row:CreateGroup({direction = "column"}))
		column:CreateSection({name = tostring(name or "Options")})
		return column
	end
	function host:AddLeftGroupbox(info) return addColumnGroupbox(self, info) end
	function host:AddRightGroupbox(info) return addColumnGroupbox(self, info) end

	function host:AddLabel(text, info)
		local props = type(text) == "table" and table.clone(text) or table.clone(info or {})
		if type(text) ~= "table" then props.text = tostring(text or "") end
		props.text = props.text or props.Text or ""
		props.name = props.name or props.Name
		return addNative(self, "Text", props)
	end
	host.AddText = host.AddLabel

	function host:AddDivider(info)
		if type(info) == "string" then info = {text = info} end
		info = info or {}
		return addNative(self, "Divider", {text = first(info, "text", "Text"), spacing = info.Spacing, line = info.Line})
	end

	function host:AddButton(firstArg, secondArg)
		return makeControl(self, "Button", firstArg, secondArg, function(info)
			return {callback = first(info, "callback", "Callback", "Func")}
		end)
	end

	function host:AddToggle(firstArg, secondArg)
		return makeControl(self, "Toggle", firstArg, secondArg, function(info)
			return {value = first(info, "value", "Value", "Default") == true, callback = first(info, "callback", "Callback", "Func")}
		end)
	end
	host.AddCheckbox = host.AddToggle

	function host:AddSlider(firstArg, secondArg)
		return makeControl(self, "Slider", firstArg, secondArg, function(info)
			return {
				range = {first(info, "Min", "min") or 0, first(info, "Max", "max") or 100},
				increment = first(info, "increment", "Increment", "Step") or 1,
				value = first(info, "value", "Value", "Default") or first(info, "Min", "min") or 0,
				suffix = first(info, "suffix", "Suffix"),
				callback = first(info, "callback", "Callback", "Func"),
			}
		end)
	end

	local function dropdown(host, kind, firstArg, secondArg, multi)
		local control = makeControl(host, kind, firstArg, secondArg, function(info)
			local value = first(info, "value", "Value", "Default")
			return {
				options = first(info, "options", "Options", "Values") or {},
				value = value,
				multiSelect = multi or first(info, "multiSelect", "MultiSelect", "Multi") == true,
				placeholder = first(info, "placeholder", "Placeholder", "Text"),
				callback = first(info, "callback", "Callback", "Func"),
			}
		end)
		return control
	end
	function host:AddDropdown(firstArg, secondArg) return dropdown(self, "Dropdown", firstArg, secondArg, false) end
	function host:AddSearchDropdown(firstArg, secondArg) return dropdown(self, "Dropdown", firstArg, secondArg, false) end
	function host:AddMultiDropdown(firstArg, secondArg) return dropdown(self, "Dropdown", firstArg, secondArg, true) end
	function host:AddDisabledDropdown(firstArg, secondArg)
		local control = dropdown(self, "Dropdown", firstArg, secondArg, false)
		if control and control.Lock then control:Lock("Disabled") end
		return control
	end

	function host:AddInput(firstArg, secondArg)
		return makeControl(self, "Input", firstArg, secondArg, function(info)
			return {
				value = tostring(first(info, "value", "Value", "Default") or ""),
				placeholder = first(info, "placeholder", "Placeholder"),
				numeric = first(info, "numeric", "Numeric"),
				clearOnFocus = first(info, "clearOnFocus", "ClearOnFocus"),
				callback = first(info, "callback", "Callback", "Func"),
			}
		end)
	end

	function host:AddKeyPicker(firstArg, secondArg)
		return makeControl(self, "Keybind", firstArg, secondArg, function(info)
			return {value = first(info, "value", "Value", "Default"), hold = first(info, "hold", "Hold"), callback = first(info, "callback", "Callback", "OnKey")}
		end)
	end

	function host:AddColorPicker(firstArg, secondArg)
		return makeControl(self, "ColorPicker", firstArg, secondArg, function(info)
			return {color = first(info, "color", "Color", "Default"), alpha = first(info, "alpha", "Alpha", "Transparency"), callback = first(info, "callback", "Callback", "Func")}
		end)
	end
	host.AddColorPickerAlpha = host.AddColorPicker

	function host:AddTabbox(info)
		local layout = type(info) == "table" and first(info, "Side", "side") or nil
		local row = self:CreateGroup({direction = "row"})
		local box = {Tabs = {}, Row = row, Side = layout}
		function box:AddTab(name)
			local column = decorateHost(self.Row:CreateGroup({direction = "column"}))
			column:CreateSection({name = tostring(name or "Options")})
			table.insert(self.Tabs, column)
			return column
		end
		return box
	end

	function host:AddSubTab(name, icon, description)
		local window = self._apolloWindow
		if not window then error("AddSubTab requires a tab created by an Apollo V2 window", 2) end
		if not self._apolloSubtabHeader then
			self._apolloSubtabSection = window:CreateSection({name = tostring(self.name or "Subtabs")})
			self._apolloSubtabSection._apolloParentTabName = self.name
			self._apolloSubtabHeader = true
		end
		local child = window:AddTab({name = tostring(name or "Subtab"), icon = icon})
		child._apolloSubTabParent = self.name
		child._apolloDescription = description
		if type(window._apolloFilterTabNames) == "function" and window.tabSearchInput.Text ~= "" then
			window._apolloFilterTabNames(window.tabSearchInput.Text)
		end
		return child
	end

	return host
end

-- The local Rayfield source has this field natively. The fallback keeps the same sidebar
-- search when Apollo is paired with Rayfield's hosted Gen2 bundle, which does not include
-- downstream Apollo edits. It filters navigation labels and leaves Rayfield's control search
-- in the title bar untouched.
local function ensureSidebarTabSearch(window)
	if window.tabSearchInput or not window.sidebar or not window.tabList or type(window.Create) ~= "function" then
		return false
	end

	local layout = window.layout or {}
	local inset = layout.rowInset or 15
	local top = layout.railPadding or 12
	local barHeight = 36
	local listTop = top + barHeight + 8
	window.tabSearch = window:Create("Frame", {
		Name = "ApolloTabSearch",
		Position = UDim2.new(0, inset, 0, top),
		Size = UDim2.new(1, -inset * 2, 0, barHeight),
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = window.sidebar,
	})
	window:Create("UICorner", {CornerRadius = UDim.new(0, 11), Parent = window.tabSearch})
	window:Create("UIStroke", {
		Color = Color3.fromRGB(255, 255, 255), Transparency = 0.9, Thickness = 1,
		Parent = window.tabSearch,
	})
	window:Create("TextLabel", {
		Name = "SearchGlyph", Text = "⌕", TextSize = 20,
		Position = UDim2.fromOffset(8, 0), Size = UDim2.fromOffset(24, barHeight),
		BackgroundTransparency = 1, ZIndex = 3, Parent = window.tabSearch,
	}, {TextColor3 = "ContentColor", FontFace = "Font"})
	window.tabSearchInput = window:Create("TextBox", {
		Name = "SearchInput", Text = "", PlaceholderText = "Search",
		Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -66, 1, 0),
		BackgroundTransparency = 1, ClearTextOnFocus = false, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = window.tabSearch,
	}, {TextColor3 = "ContentColor", FontFace = "Font", PlaceholderColor3 = "PlaceholderColor"})
	window.tabSearchClear = window:Create("TextButton", {
		Name = "ClearSearch", Text = "×", TextSize = 18,
		Position = UDim2.new(1, -30, 0, 0), Size = UDim2.fromOffset(28, barHeight),
		BackgroundTransparency = 1, Visible = false, ZIndex = 4, Parent = window.tabSearch,
	}, {TextColor3 = "ContentColor", FontFace = "Font"})
	local searchGlyph = window.tabSearch:FindFirstChild("SearchGlyph")
	window.tabSearchEmpty = window:Create("TextLabel", {
		Name = "NoMatchingTabs", Text = "No matching tabs",
		Position = UDim2.new(0, inset, 0, listTop + 24),
		Size = UDim2.new(1, -inset * 2, 0, 22),
		BackgroundTransparency = 1, TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Center, Visible = false, ZIndex = 2,
		Parent = window.sidebar,
	}, {TextColor3 = "ContentColor", FontFace = "Font"})

	local tabPadding = window.tabList:FindFirstChildOfClass("UIPadding")
	local originalPaddingTop = tabPadding and tabPadding.PaddingTop.Offset or 0
	if tabPadding then tabPadding.PaddingTop = UDim.new(0, originalPaddingTop + listTop) end
	window._apolloReflowTabSearch = function(width)
		local railWidth = width or (window.size and window.size.X.Offset) or (layout.railWidth or 219)
		local collapsed = railWidth < (layout.railCollapseBelow or 589)
		if collapsed then
			window.tabSearch.Position = UDim2.new(0, math.max(0, (railWidth - 40) / 2), 0, top)
			window.tabSearch.Size = UDim2.fromOffset(40, barHeight)
			window.tabSearchInput.Visible = false
			window.tabSearchClear.Visible = false
			searchGlyph.Position = UDim2.new(0.5, -12, 0, 0)
		else
			window.tabSearch.Position = UDim2.new(0, inset, 0, top)
			window.tabSearch.Size = UDim2.new(1, -inset * 2, 0, barHeight)
			window.tabSearchInput.Visible = true
			window.tabSearchClear.Visible = window.tabSearchInput.Text ~= ""
			searchGlyph.Position = UDim2.fromOffset(8, 0)
		end
	end
	window._apolloReflowTabSearch()
	window._apolloFilterTabNames = function(query)
		query = string.lower(query or "")
		local matches = 0
		local matchingGroups = {}
		for _, tab in window.tabs do
			if tab.neglectSelector or not tab.topbarItem then continue end
			local name = string.lower(tostring(tab.name or ""))
			local parent = string.lower(tostring(tab._apolloSubTabParent or ""))
			local description = string.lower(tostring(tab._apolloDescription or ""))
			local visible = query == ""
				or (parent ~= "" and string.find(parent, query, 1, true) ~= nil)
				or string.find(name, query, 1, true) ~= nil
				or string.find(description, query, 1, true) ~= nil
			tab.topbarItem.Visible = visible and not window.hidden and not window.minimised
			if visible and parent ~= "" then matchingGroups[parent] = true end
			if visible then matches += 1 end
		end
		for _, section in window.tabSections do
			if section.main then
				local groupName = string.lower(tostring(section._apolloParentTabName or section.name or ""))
				local visible = query == "" or string.find(groupName, query, 1, true) ~= nil or matchingGroups[groupName]
				section.main.Visible = visible and not window.hidden and not window.minimised
			end
		end
		window.tabSearchEmpty.Visible = query ~= "" and matches == 0
	end
	window:Connect(window.tabSearchInput:GetPropertyChangedSignal("Text"), function()
		local query = window.tabSearchInput.Text
		window.tabSearchClear.Visible = query ~= ""
		window._apolloFilterTabNames(query)
	end)
	window:Connect(window.tabSearchClear.MouseButton1Click, function()
		window.tabSearchInput.Text = ""
		window.tabSearchInput:CaptureFocus()
	end)
	return true
end

local CRIMSON = {
	WindowColor = ColorSequence.new(Color3.fromRGB(10, 10, 12), Color3.fromRGB(35, 12, 16)),
	ElementGradient = ColorSequence.new(Color3.fromRGB(19, 20, 23), Color3.fromRGB(25, 26, 29)),
	ElementStroke = Color3.fromRGB(45, 45, 50),
	TabBackground = ColorSequence.new(Color3.fromRGB(42, 25, 28), Color3.fromRGB(25, 20, 22)),
	TabStroke = ColorSequence.new(Color3.fromRGB(95, 48, 54), Color3.fromRGB(52, 38, 41)),
	SliderProgress = ColorSequence.new(Color3.fromRGB(238, 62, 72), Color3.fromRGB(190, 42, 54)),
	AccentColor = Color3.fromRGB(235, 64, 72),
	AccentStroke = Color3.fromRGB(255, 106, 112),
	DropdownHighlight = Color3.fromRGB(235, 64, 72),
}

ApolloV2.Themes = {Crimson = CRIMSON}

function ApolloV2.new(rayfield)
	if rayfield == nil and typeof(script) == "Instance" then
		local ok, provider = pcall(function()
			local libraryFolder = script.Parent.Parent.Parent
			local rayfieldFolder = libraryFolder:FindFirstChild("rayfield-gen2-main")
			local sourceFolder = rayfieldFolder and rayfieldFolder:FindFirstChild("src")
			local entry = sourceFolder
			if sourceFolder and sourceFolder:IsA("Folder") then entry = sourceFolder:FindFirstChild("init") end
			return entry and require(entry) or nil
		end)
		if ok then rayfield = provider end
	end
	if type(rayfield) ~= "table" or type(rayfield.CreateWindow) ~= "function" then
		error("ApolloV2.new expects the Rayfield Gen2 library table", 2)
	end
	return setmetatable({Rayfield = rayfield, Windows = {}}, ApolloV2)
end

function ApolloV2:CreateWindow(properties)
	if type(properties) == "string" then properties = {Name = properties} end
	properties = properties or {}
	local theme = properties.theme or properties.Theme or "Crimson"
	if type(theme) == "string" then theme = ApolloV2.Themes[theme] or theme end
	local requestedSize = typeof(properties.Size) == "UDim2" and properties.Size or nil
	requestedSize = requestedSize or (typeof(properties.size) == "UDim2" and properties.size or nil)
	local requestedWidth = tonumber(properties.Width or properties.width) or (requestedSize and requestedSize.X.Offset) or 620
	local requestedHeight = tonumber(properties.Height or properties.height) or (requestedSize and requestedSize.Y.Offset) or 480
	local window = self.Rayfield:CreateWindow({
		name = properties.name or properties.Name or "Oblivion",
		subtitle = properties.subtitle or properties.Subtitle or "Apollo V2",
		theme = theme,
		icon = properties.icon or properties.Icon or "moon-star",
		showName = properties.showName or properties.ShowName or "Oblivion",
		showIcon = properties.showIcon or properties.ShowIcon or "moon-star",
		profile = properties.profile or properties.Profile or "Apollo V2",
		sidebarLayout = true,
		sidebarActions = properties.sidebarActions or properties.SidebarActions,
		size = UDim2.fromOffset(requestedWidth, requestedHeight),
		configuration = properties.configuration or properties.Configuration,
	})
	if type(window.SetSize) == "function" then
		window:SetSize(requestedWidth, requestedHeight)
	end
	local createTab = window.CreateTab
	function window:CreateTab(tabProperties, icon)
		if type(tabProperties) ~= "table" then tabProperties = {name = tostring(tabProperties), icon = icon} end
		local nativeTab = createTab(self, tabProperties)
		nativeTab._apolloWindow = self
		nativeTab._apolloDescription = first(tabProperties, "description", "Description")
		if type(self._apolloFilterTabNames) == "function" and self.tabSearchInput.Text ~= "" then
			self._apolloFilterTabNames(self.tabSearchInput.Text)
		end
		return decorateHost(nativeTab)
	end
	function window:AddTab(name, icon)
		if type(name) == "table" then return self:CreateTab(name) end
		return self:CreateTab({name = tostring(name or "Tab"), icon = icon})
	end
	function window:AddSection(name, icon)
		local info = type(name) == "table" and name or {name = tostring(name or "Section"), icon = icon}
		return self:CreateSection(info)
	end
	function window:Toggle(visible)
		if visible == nil then visible = self.hidden end
		if visible then self:Show() else self:Hide() end
		return visible
	end
	window._apolloDialogs = {}
	function window:AddDialog(id, info)
		if type(id) == "table" and info == nil then
			info = id
			id = first(info, "Id", "Name", "Title")
		end
		if type(info) ~= "table" then info = {Title = tostring(info or "Dialog")} end
		local dialogId = tostring(id or first(info, "Id", "Name", "Title") or "Dialog")
		local previous = self._apolloDialogs[dialogId]
		if previous then previous:Destroy() end

		local camera = workspace.CurrentCamera
		local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
		local width = math.min(420, math.max(280, viewport.X - 32))
		local accent = self.theme and self.theme.AccentColor or Color3.fromRGB(235, 64, 72)
		local ink = Color3.fromRGB(14, 15, 18)
		local surface = self:Create("Frame", {
			Name = "ApolloDialog_" .. dialogId,
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.42,
			Visible = false,
			ZIndex = 50,
			Parent = self.screenGui,
		})
		local outside = self:Create("TextButton", {
			Text = "", AutoButtonColor = false,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 50,
			Parent = surface,
		})
		local card = self:Create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(width, 196),
			BackgroundColor3 = ink,
			BorderSizePixel = 0,
			ZIndex = 51,
			Parent = surface,
		})
		self:Create("UICorner", {CornerRadius = UDim.new(0, 14), Parent = card})
		self:Create("UIStroke", {Color = Color3.fromRGB(55, 58, 64), Transparency = 0.3, Thickness = 1, Parent = card})
		local title = self:Create("TextLabel", {
			Text = tostring(first(info, "Title", "Name") or dialogId),
			TextSize = 17, Font = Enum.Font.BuilderSansBold,
			TextColor3 = Color3.fromRGB(241, 242, 245),
			Position = UDim2.fromOffset(18, 17),
			Size = UDim2.new(1, -36, 0, 25),
			BackgroundTransparency = 1,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 52,
			Parent = card,
		})
		local description = self:Create("TextLabel", {
			Text = tostring(first(info, "Content", "Description", "Message") or ""),
			TextSize = 13, Font = Enum.Font.BuilderSans,
			TextColor3 = Color3.fromRGB(158, 161, 168),
			Position = UDim2.fromOffset(18, 52),
			Size = UDim2.new(1, -36, 0, 72),
			BackgroundTransparency = 1,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 52,
			Parent = card,
		})
		local function makeButton(name, caption, x, fill)
			local button = self:Create("TextButton", {
				Name = name, Text = caption,
				TextSize = 12, Font = Enum.Font.BuilderSansBold,
				TextColor3 = Color3.fromRGB(245, 246, 248),
				Position = UDim2.new(x, 0, 1, -54),
				Size = UDim2.new(0.46, -6, 0, 38),
				BackgroundColor3 = fill,
				BorderSizePixel = 0,
				AutoButtonColor = true,
				ZIndex = 52,
				Parent = card,
			})
			self:Create("UICorner", {CornerRadius = UDim.new(0, 9), Parent = button})
			return button
		end
		local cancel = makeButton("Cancel", tostring(info.CancelText or "Close"), 0.04, Color3.fromRGB(31, 33, 37))
		local confirm = makeButton("Confirm", tostring(info.ConfirmText or "Okay"), 0.52, accent)
		local dialog = {Id = dialogId, Instance = surface, FooterButtons = {}, Connections = {}}
		local selfOwner = self
		local function connect(signal, callback)
			table.insert(dialog.Connections, self:Connect(signal, callback))
		end
		local function runCallback(callback, reason)
			if type(callback) ~= "function" then return end
			local ok, callbackError = pcall(callback, dialog, reason)
			if not ok then warn("Apollo V2 dialog callback failed: " .. tostring(callbackError)) end
		end
		local function reflowFooterButtons()
			local ordered = {}
			for footerId, buttonObject in pairs(dialog.FooterButtons) do
				table.insert(ordered, {Id = footerId, Button = buttonObject})
			end
			table.sort(ordered, function(left, right) return left.Button.LayoutOrder < right.Button.LayoutOrder end)
			local hasFooterButtons = #ordered > 0
			card.Size = UDim2.fromOffset(width, hasFooterButtons and 250 or 196)
			cancel.Position = UDim2.new(0.04, 0, 1, hasFooterButtons and -82 or -54)
			confirm.Position = UDim2.new(0.52, 0, 1, hasFooterButtons and -82 or -54)
			local offset = 18
			for _, item in ipairs(ordered) do
				local buttonObject = item.Button
				buttonObject.AnchorPoint = Vector2.new(1, 1)
				buttonObject.Position = UDim2.new(1, -offset, 1, -10)
				offset += buttonObject.Size.X.Offset + 8
			end
		end
		function dialog:Show()
			if surface.Parent then surface.Visible = true end
			return self
		end
		function dialog:Hide()
			surface.Visible = false
			return self
		end
		function dialog:Dismiss(reason)
			self:Hide()
			runCallback(info.OnDismiss, reason)
			return self
		end
		function dialog:SetTitle(value)
			title.Text = tostring(value or "")
			return self
		end
		function dialog:SetDescription(value)
			description.Text = tostring(value or "")
			return self
		end
		function dialog:SetButtonDisabled(which, disabled)
			local button = if which == "Cancel" then cancel elseif which == "Confirm" then confirm else self.FooterButtons[which]
			if button then
				button.Active = not disabled
				button.AutoButtonColor = not disabled
				button.TextTransparency = if disabled then 0.5 else 0
			end
			return self
		end
		function dialog:AddFooterButton(buttonId, buttonInfo)
			buttonInfo = buttonInfo or {}
			local footer = makeButton(tostring(buttonId), tostring(buttonInfo.Text or buttonId), 0.52, buttonInfo.Color or Color3.fromRGB(31, 33, 37))
			footer.Size = UDim2.fromOffset(buttonInfo.Width or 100, 34)
			local order = 0
			for _ in pairs(self.FooterButtons) do order += 1 end
			footer.LayoutOrder = buttonInfo.Order or (order + 1)
			self.FooterButtons[buttonId] = footer
			reflowFooterButtons()
			connect(footer.Activated, function()
				runCallback(buttonInfo.Func or buttonInfo.Callback, buttonId)
				if buttonInfo.Dismiss ~= false then self:Dismiss(buttonId) end
			end)
			return footer
		end
		function dialog:RemoveFooterButton(buttonId)
			local footer = self.FooterButtons[buttonId]
			if footer then
				self.FooterButtons[buttonId] = nil
				selfOwner:DestroySubtree(footer)
				reflowFooterButtons()
			end
			return self
		end
		function dialog:SetButtonOrder(buttonId, order)
			local footer = self.FooterButtons[buttonId]
			if footer then
				footer.LayoutOrder = order
				reflowFooterButtons()
			end
			return self
		end
		function dialog:Destroy()
			for _, connection in self.Connections do
				if connection.Connected then selfOwner:Disconnect(connection) end
			end
			table.clear(self.Connections)
			selfOwner:DestroySubtree(surface)
			if selfOwner._apolloDialogs[dialogId] == self then selfOwner._apolloDialogs[dialogId] = nil end
		end
		connect(outside.Activated, function()
			if info.OutsideClickDismiss ~= false then dialog:Dismiss("Outside") end
		end)
		connect(cancel.Activated, function()
			runCallback(info.OnCancel, "Cancel")
			if info.AutoDismiss ~= false then dialog:Dismiss("Cancel") end
		end)
		connect(confirm.Activated, function()
			runCallback(info.OnConfirm, "Confirm")
			if info.AutoDismiss ~= false then dialog:Dismiss("Confirm") end
		end)
		local inputService = game:GetService("UserInputService")
		connect(inputService.InputBegan, function(input, processed)
			if surface.Visible and not processed and input.KeyCode == Enum.KeyCode.Escape and info.EscapeDismiss ~= false then
				dialog:Dismiss("Escape")
			end
		end)
		for _, footerInfo in ipairs(info.FooterButtons or {}) do
			local footerId = footerInfo.Id or footerInfo.Name or footerInfo.Text or "Action"
			dialog:AddFooterButton(footerId, footerInfo)
		end
		self._apolloDialogs[dialogId] = dialog
		return dialog
	end
	window.CreateDialog = window.AddDialog
	window.AddDialogue = window.AddDialog
	function window:SetChatResponder(callback)
		assert(callback == nil or type(callback) == "function", "SetChatResponder expects a function")
		self._apolloChatResponder = callback
		return self
	end
	function window:SetChatConfigProvider(provider)
		assert(provider == nil or type(provider) == "table", "SetChatConfigProvider expects a provider table")
		self._apolloChatConfigProvider = provider
		return self
	end
	local chatResponder = properties.ChatResponder or properties.chatResponder
	if chatResponder ~= nil then window:SetChatResponder(chatResponder) end
	local chatConfigProvider = properties.ChatConfigProvider or properties.chatConfigProvider
	if chatConfigProvider ~= nil then window:SetChatConfigProvider(chatConfigProvider) end
	window.Destroy = window.Unload
	window.SetTheme = window.ChangeTheme
	window._apolloV2 = true
	local usingHostedSearchFallback = ensureSidebarTabSearch(window)
	if usingHostedSearchFallback then
		local applyRailWidth = window._applyRailWidth
		if type(applyRailWidth) == "function" then
			function window:_applyRailWidth(...)
				local result = applyRailWidth(self, ...)
				if self._apolloReflowTabSearch then self._apolloReflowTabSearch() end
				return result
			end
		end
	end
	local show = window.Show
	function window:Show(...)
		local result = show(self, ...)
		task.delay(0.25, function()
			if not self.unloaded and self._apolloFilterTabNames and self.tabSearchInput then
				self._apolloFilterTabNames(self.tabSearchInput.Text)
			end
		end)
		return result
	end

	function window:SetWidth(newWidth)
		newWidth = tonumber(newWidth)
		assert(newWidth, "SetWidth expects a number")
		local heightValue = self._preferredSize and self._preferredSize.Y or self.size.Y.Offset
		if type(self.SetSize) == "function" then
			self:SetSize(newWidth, heightValue)
		else
			self.size = UDim2.fromOffset(newWidth, heightValue)
			self.main.Size = self.size
			if type(self._applyRailWidth) == "function" then self:_applyRailWidth() end
		end
		return self
	end
	table.insert(self.Windows, window)
	return window
end

return ApolloV2
