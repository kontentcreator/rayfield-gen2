--!nonstrict

-- Copyright (c) 2026 Corridon Capital
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

-- The sidebar layout's rail: a scrolling column of tab rows down the left, with the signed-in
-- player at its base. The rail owns its own width, so it also sizes what that width displaces -
-- the content card and the fade over it. Values ported from RF2-Sidebar.Window.Sidebar.

local utility = script.Parent.Parent.utility
local variables = require(utility.variables)
local image = require(utility.image)
local locale = require(utility.locale)
local constants = require(utility.constants)
local tabSelector = require(script.Parent.tabSelector)
local search = require(script.Parent.search)

local sidebar = {}

-- The profile line's resting brightness, matching the topbar's title over subtitle.
local nameTransparency = 0
local subtitleTransparency = 0.7
local avatarPlateTransparency = 0.95

-- Settling the profile in or out from the settings switch. Quint Out, like every other
-- settle in the window.
local settleInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local tabSearchHeight = 36
local tabSearchBottomGap = 8
local tabSearchTop = 78
local panelInset = 8
local panelRightInset = 25
local headerInset = 24

-- Apollo V2 downstream addition: keep a Tahoe-style search field above the connected
-- sidebar tabs. This filters navigation labels; Rayfield's title-bar search still searches
-- controls across pages.
function sidebar.filterTabs(window, query)
    query = string.lower(query or "")
    local matchCount = 0
    local matchingGroups = {}
    for _, tab in window.tabs do
        if tab.neglectSelector or not tab.topbarItem then
            continue
        end
        local name = string.lower(tostring(tab.name or ""))
        local parent = string.lower(tostring(tab._apolloSubTabParent or ""))
        local description = string.lower(tostring(tab._apolloDescription or ""))
        local parentMatches = parent ~= "" and string.find(parent, query, 1, true) ~= nil
        local matches = query == ""
            or parentMatches
            or string.find(name, query, 1, true) ~= nil
            or string.find(description, query, 1, true) ~= nil
        tab.topbarItem.Visible = matches and not window.hidden and not window.minimised
        if matches and parent ~= "" then
            matchingGroups[parent] = true
        end
        if matches then
            matchCount += 1
        end
    end

    for _, section in window.tabSections do
        if section.main then
            local groupName = string.lower(tostring(section._apolloParentTabName or section.name or ""))
            local groupMatches = query == "" or string.find(groupName, query, 1, true) ~= nil or matchingGroups[groupName]
            section.main.Visible = groupMatches and not window.hidden and not window.minimised
        end
    end

    if window.tabSearchEmpty then
        window.tabSearchEmpty.Visible = query ~= "" and matchCount == 0
    end
end

-- Whether this window has a profile block to show at all: sidebar layout, a real player, and
-- the user hasn't turned it off.
local function profileVisible(window)
    return window.layout.mode == "sidebar"
        and window.profile ~= nil
        and window.settings.showProfile
        and variables.localPlayer ~= nil
end

local function buildProfile(window, layout)
    local player = variables.localPlayer
    if not player then
        return -- no player to show (Studio server view, or a headless run)
    end

    window.profile = window:Create("Frame", {
        Name = "Profile",
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 1, -panelInset),
        Size = UDim2.new(1, 0, 0, layout.footerHeight),
        BackgroundTransparency = 1,

        Parent = window.sidebar,
    })

    window.profileContainer = window:Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, layout.rowInset, 0.5, 0),
        Size = UDim2.new(1, -layout.rowInset, 1, 0),
        BackgroundTransparency = 1,

        Parent = window.profile,
    })

    window.profileLayout = window:Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        SortOrder = Enum.SortOrder.LayoutOrder,

        Parent = window.profileContainer,
    })

    -- headshots resolve to a local getcustomasset file in secure mode, fetched async, so it can
    -- land after this builds - hence the onReady that fills it in once it's there
    window.profileAvatar = window:Create("ImageLabel", {
        Name = "Avatar",
        Image = image.avatar(player.UserId, function(uri)
            if window.profileAvatar and not window.unloaded then
                image.assign(window.profileAvatar, "Image", uri)
            end
        end),
        Size = UDim2.fromOffset(layout.avatarSize, layout.avatarSize),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,

        -- Animation
        BackgroundTransparency = 1, -- In = 0.95
        ImageTransparency = 1, -- In = 0

        Parent = window.profileContainer,
    })

    window:Create("UICorner", {
        CornerRadius = UDim.new(1, 0),

        Parent = window.profileAvatar,
    })

    window.profileLabels = window:Create("Frame", {
        Size = UDim2.fromOffset(50, layout.avatarSize),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        LayoutOrder = 1,

        Parent = window.profileContainer,
    })

    window:Create("UIListLayout", {
        Padding = UDim.new(0, 2),
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        SortOrder = Enum.SortOrder.LayoutOrder,

        Parent = window.profileLabels,
    })

    window.profileName = window:Create("TextLabel", {
        Text = player.DisplayName,
        Size = UDim2.fromOffset(50, 16),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        TextSize = 16,
        TextXAlignment = Enum.TextXAlignment.Left,

        -- Animation
        TextTransparency = 1, -- In = 0

        Parent = window.profileLabels,
    }, { TextColor3 = "TitlingColor", FontFace = "Font" })

    -- The dev's line under the name. Nothing set means the name stands on its own rather than
    -- inventing a second line to fill the space.
    window.profileSubtitle = window:Create("TextLabel", {
        Text = "",
        Size = UDim2.fromOffset(50, 14),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = 1,
        Visible = false,

        -- Animation
        TextTransparency = 1, -- In = 0.7

        Parent = window.profileLabels,
    }, { TextColor3 = "TitlingColor", FontFace = "Font" })
end

-- Build the rail and hand back the scrolling frame the tab rows live in. The window keeps it
-- as `tabList`, the same name the top strip uses, so everything downstream is layout-blind.
function sidebar.build(window, layout)
    window.sidebar = window:Create("Frame", {
        Name = "Sidebar",
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.new(0, layout.railWidth, 1, 0),
        BackgroundTransparency = 1,

        Visible = false, -- In = true

        Parent = window.main,
    })

    window.sidebarPanel = window:Create("Frame", {
        Name = "SidebarPanel",
        Position = UDim2.fromOffset(panelInset, panelInset),
        Size = UDim2.new(1, -(panelInset + panelRightInset), 1, -panelInset * 2),
        BackgroundColor3 = Color3.fromRGB(14, 16, 19),
        BackgroundTransparency = 1, -- shown with the rest of the window surfaces
        BorderSizePixel = 0,
        ZIndex = 1,
        Parent = window.sidebar,
    })
    window:Create("UICorner", {
        CornerRadius = UDim.new(0, 13),
        Parent = window.sidebarPanel,
    })
    window.sidebarPanelStroke = window:Create("UIStroke", {
        Color = Color3.fromRGB(77, 81, 89),
        Thickness = 1,
        Transparency = 1,
        Parent = window.sidebarPanel,
    })
    window:Create("UIGradient", {
        Rotation = 270,
        Color = ColorSequence.new(Color3.fromRGB(19, 21, 25), Color3.fromRGB(10, 11, 14)),
        Parent = window.sidebarPanel,
    })

    -- In sidebar mode the brand belongs in the rail. Keep the topbar as a clean drag strip
    -- with its actions on the right, matching the reference's rail header and lone close button.
    if window.topContainer then
        window.topContainer.Parent = window.sidebar
        window.topContainer.AnchorPoint = Vector2.zero
        window.topContainer.Position = UDim2.new(0, headerInset, 0, 19)
        window.topContainer.Size = UDim2.new(1, -(headerInset + panelRightInset + 15), 0, 42)
        window.topContainer.ZIndex = 3
    end
    for _, instance in {window.topbarIcon, window.titleContainer, window.title, window.subtitle, window.tagContainer} do
        if instance then instance.ZIndex = 3 end
    end
    if window.topbarIcon then window.topbarIcon.Size = UDim2.fromOffset(27, 27) end

    window.hideHint = window:Create("Frame", {
        Name = "HideHint",
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, layout.rowInset, 1, -panelInset),
        Size = UDim2.new(1, -layout.rowInset * 2, 0, 27),
        BackgroundTransparency = 1,
        Parent = window.sidebar,
    })
    window.hideHintKey = window:Create("TextLabel", {
        Name = "ToggleKey",
        Text = window.settings.toggleKeybind.Name,
        TextSize = 13,
        BackgroundColor3 = Color3.fromRGB(17, 19, 22),
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(27, 27),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 3,
        Parent = window.hideHint,
    }, {TextColor3 = "ContentColor", FontFace = "Font"})
    window:Create("UICorner", {CornerRadius = UDim.new(0, 7), Parent = window.hideHintKey})
    window:Create("UIStroke", {
        Color = Color3.fromRGB(70, 74, 82),
        Thickness = 1,
        Transparency = 0.45,
        Parent = window.hideHintKey,
    })
    window.hideHintText = window:Create("TextLabel", {
        Name = "HintText",
        Text = "to hide",
        TextSize = 12,
        Position = UDim2.fromOffset(37, 0),
        Size = UDim2.new(1, -37, 1, 0),
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = window.hideHint,
    }, {TextColor3 = "PlaceholderColor", FontFace = "Font"})

    window.tabSearch = window:Create("Frame", {
        Name = "TabSearch",
        Position = UDim2.new(0, layout.rowInset, 0, tabSearchTop),
        Size = UDim2.new(1, -(layout.rowInset * 2 + panelRightInset), 0, tabSearchHeight),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.94,
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = window.sidebar,
    })

    window:Create("UICorner", {
        CornerRadius = UDim.new(0, 11),
        Parent = window.tabSearch,
    })
    window:Create("UIStroke", {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.9,
        Thickness = 1,
        Parent = window.tabSearch,
    })

    window.tabSearchIcon = window:Create("ImageLabel", {
        Name = "SearchIcon",
        Image = "rbxassetid://" .. tostring(constants.icons.search),
        Position = UDim2.fromOffset(11, 10),
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ZIndex = 3,
        Parent = window.tabSearch,
    }, { ImageColor3 = "ContentColor" })

    window.tabSearchInput = window:Create("TextBox", {
        Name = "SearchInput",
        Text = "",
        PlaceholderText = locale.t("Search"),
        Position = UDim2.fromOffset(34, 0),
        Size = UDim2.new(1, -66, 1, 0),
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = window.tabSearch,
    }, { TextColor3 = "ContentColor", FontFace = "Font", PlaceholderColor3 = "PlaceholderColor" })

    window.tabSearchClear = window:Create("TextButton", {
        Name = "ClearSearch",
        Text = "×",
        TextSize = 18,
        TextTransparency = 0.2,
        Position = UDim2.new(1, -30, 0, 0),
        Size = UDim2.fromOffset(28, tabSearchHeight),
        BackgroundTransparency = 1,
        Visible = false,
        ZIndex = 4,
        Parent = window.tabSearch,
    }, { TextColor3 = "ContentColor", FontFace = "Font" })

    window.tabSearchEmpty = window:Create("TextLabel", {
        Name = "NoMatchingTabs",
        Text = locale.t("No matching tabs"),
        Position = UDim2.new(0, layout.rowInset, 0, tabSearchTop + tabSearchHeight + 24),
        Size = UDim2.new(1, -(layout.rowInset * 2 + panelRightInset), 0, 22),
        BackgroundTransparency = 1,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Center,
        Visible = false,
        ZIndex = 2,
        Parent = window.sidebar,
    }, { TextColor3 = "ContentColor", FontFace = "Font" })

    window:Connect(window.tabSearchInput:GetPropertyChangedSignal("Text"), function()
        local query = window.tabSearchInput.Text
        window.tabSearchClear.Visible = query ~= ""
        sidebar.filterTabs(window, query)
    end)
    window:Connect(window.tabSearchClear.MouseButton1Click, function()
        window.tabSearchInput.Text = ""
        window.tabSearchInput:CaptureFocus()
    end)

    window._apolloFilterTabNames = function(query)
        sidebar.filterTabs(window, query)
    end

    window.tabList = window:Create("ScrollingFrame", {
        Name = "Tabs",
        Active = true,
        Position = UDim2.new(0, 0, 0, tabSearchTop + tabSearchHeight + tabSearchBottomGap),
        Size = UDim2.new(1, -panelRightInset, 1, -(tabSearchTop + tabSearchHeight + tabSearchBottomGap + layout.footerHeight)),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 0,
        ScrollBarImageTransparency = 1,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ClipsDescendants = true,

        Parent = window.sidebar,
    })

    -- the scroller clips, and the selected row's stroke and glow reach past its own box, so
    -- the column is inset the way a tab page insets its elements
    window:Create("UIPadding", {
        PaddingTop = UDim.new(0, 2),
        PaddingBottom = UDim.new(0, layout.railPadding),

        Parent = window.tabList,
    })

    window.tabListLayout = window:Create("UIListLayout", {
        Padding = UDim.new(0, layout.rowSpacing),
        FillDirection = Enum.FillDirection.Vertical,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,

        Parent = window.tabList,
    })

    window.tabOverflowDown = window:Create("TextButton", {
        Name = "MoreTabsDown",
        Text = "⌄",
        TextSize = 20,
        AutoButtonColor = true,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, (panelInset - panelRightInset) / 2, 1, -(layout.footerHeight + 7)),
        Size = UDim2.fromOffset(34, 23),
        BackgroundColor3 = Color3.fromRGB(20, 22, 25),
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 6,
        Parent = window.sidebar,
    }, {TextColor3 = "ContentColor", FontFace = "Font"})
    window:Create("UICorner", {CornerRadius = UDim.new(1, 0), Parent = window.tabOverflowDown})
    window:Create("UIStroke", {
        Transparency = 0.55,
        Thickness = 1,
        Parent = window.tabOverflowDown,
    }, {Color = "SurfaceStroke"})

    local function refreshOverflowHint()
        local canvasHeight = window.tabList.AbsoluteCanvasSize.Y
        local viewHeight = window.tabList.AbsoluteWindowSize.Y
        local remaining = canvasHeight - viewHeight - window.tabList.CanvasPosition.Y
        window.tabOverflowDown.Visible = remaining > 4 and not window.hidden and not window.minimised
    end
    window:Connect(window.tabList:GetPropertyChangedSignal("AbsoluteCanvasSize"), refreshOverflowHint)
    window:Connect(window.tabList:GetPropertyChangedSignal("AbsoluteWindowSize"), refreshOverflowHint)
    window:Connect(window.tabList:GetPropertyChangedSignal("CanvasPosition"), refreshOverflowHint)
    window:Connect(window.tabOverflowDown.Activated, function()
        local maxY = math.max(0, window.tabList.AbsoluteCanvasSize.Y - window.tabList.AbsoluteWindowSize.Y)
        window.tabList.CanvasPosition = Vector2.new(0, math.min(maxY, window.tabList.CanvasPosition.Y + math.max(80, window.tabList.AbsoluteWindowSize.Y * 0.6)))
    end)
    task.defer(refreshOverflowHint)

    buildProfile(window, layout)
    sidebar.reflowProfile(window)
end

-- Give the rows back the height the profile isn't using (and vice versa), so a hidden profile
-- leaves no dead strip at the base of the rail.
function sidebar.reflowProfile(window)
    local layout = window.layout
    local shown = profileVisible(window)

    if window.profile then
        window.profile.Visible = shown
    end
    if window.hideHint then
        window.hideHint.Visible = not shown
    end
    local listTop = tabSearchTop + tabSearchHeight + tabSearchBottomGap
    local footerOffset = layout.footerHeight
    local listRightInset = if window._sidebarCollapsed then 0 else panelRightInset
    window.tabList.Position = UDim2.new(0, 0, 0, listTop)
    window.tabList.Size = UDim2.new(1, -listRightInset, 1, -listTop - footerOffset)
end

-- Take the rail's width, and size what it displaces with it. The card and its fade start where
-- the rail ends, so all three move together or the seam shows.
function sidebar.applyWidth(window, width)
    local layout = window.layout

    window.sidebar.Size = UDim2.new(0, width, 1, 0)
    if window.sidebarPanel then
        window.sidebarPanel.Size = UDim2.new(1, -(panelInset + panelRightInset), 1, -panelInset * 2)
    end
    window.elements.Size = UDim2.new(1, -width, 1, -layout.chromeHeight)
    window.bottomFade.Size = UDim2.new(1, -width, layout.fadeSize.Y.Scale, layout.fadeSize.Y.Offset)
    search.railWidth(window, width)

    local collapsed = width < (layout.railWidth :: number)
    window._sidebarCollapsed = collapsed
    local listRightInset = if collapsed then 0 else panelRightInset
    if window.tabList then
        window.tabList.Size = UDim2.new(1, -listRightInset, 1, -tabSearchTop - tabSearchHeight - tabSearchBottomGap - layout.footerHeight)
    end
    if window.topContainer then
        if collapsed then
            window.topContainer.AnchorPoint = Vector2.new(0.5, 0)
            window.topContainer.Position = UDim2.new(0.5, 0, 0, 19)
            window.topContainer.Size = UDim2.fromOffset(30, 34)
            window.topContainerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
            if window.titleContainer then window.titleContainer.Visible = false end
            if window.tagContainer then window.tagContainer.Visible = false end
            if window.topbarIcon then window.topbarIcon.Size = UDim2.fromOffset(24, 24) end
        else
            window.topContainer.AnchorPoint = Vector2.zero
            window.topContainer.Position = UDim2.new(0, headerInset, 0, 19)
            window.topContainer.Size = UDim2.new(1, -(headerInset + panelRightInset + 15), 0, 42)
            window.topContainerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
            if window.titleContainer then window.titleContainer.Visible = true end
            if window.tagContainer then window.tagContainer.Visible = true end
            if window.topbarIcon then window.topbarIcon.Size = UDim2.fromOffset(27, 27) end
        end
    end
    if window.tabSearch then
        if collapsed then
            window.tabSearch.Position = UDim2.new(0, math.max(0, (width - 40) / 2), 0, tabSearchTop)
            window.tabSearch.Size = UDim2.fromOffset(40, tabSearchHeight)
            window.tabSearchInput.Visible = false
            window.tabSearchClear.Visible = false
            window.tabSearchIcon.Position = UDim2.new(0.5, -8, 0, 10)
        else
            window.tabSearch.Position = UDim2.new(0, layout.rowInset, 0, tabSearchTop)
            window.tabSearch.Size = UDim2.new(1, -(layout.rowInset * 2 + panelRightInset), 0, tabSearchHeight)
            window.tabSearchInput.Visible = true
            window.tabSearchClear.Visible = window.tabSearchInput.Text ~= ""
            window.tabSearchIcon.Position = UDim2.fromOffset(11, 10)
        end
    end

    if window.hideHint then
        if collapsed then
            window.hideHint.Position = UDim2.new(0, math.max(0, (width - 27) / 2), 1, -panelInset)
            window.hideHint.Size = UDim2.fromOffset(27, 27)
            window.hideHintText.Visible = false
        else
            window.hideHint.Position = UDim2.new(0, layout.rowInset, 1, -panelInset)
            window.hideHint.Size = UDim2.new(1, -layout.rowInset * 2, 0, 27)
            window.hideHintText.Visible = true
        end
    end

    for _, tab in window.tabs do
        if not tab.neglectSelector then
            tabSelector.setRowCollapsed(tab, collapsed, layout)
        end
    end

    if window.profileContainer then
        window.profileContainer.Position = UDim2.new(0, if collapsed then 0 else layout.rowInset, 0.5, 0)
        window.profileContainer.Size = UDim2.new(1, if collapsed then 0 else -layout.rowInset, 1, 0)
        window.profileLayout.HorizontalAlignment = if collapsed
            then Enum.HorizontalAlignment.Center
            else Enum.HorizontalAlignment.Left
        window.profileLabels.Visible = not collapsed
    end
end

-- Fade the profile with the rest of the window's chrome. Nil tweenInfo snaps.
function sidebar.setProfileShown(window, shown, tweenInfo)
    if not window.profile or not window.profile.Visible then
        return
    end

    local targets = {
        [window.profileAvatar] = {
            ImageTransparency = if shown then 0 else 1,
            BackgroundTransparency = if shown then avatarPlateTransparency else 1,
        },
        [window.profileName] = { TextTransparency = if shown then nameTransparency else 1 },
        [window.profileSubtitle] = { TextTransparency = if shown then subtitleTransparency else 1 },
    }

    for instance, properties in targets do
        if tweenInfo then
            variables.tweenService:Create(instance, tweenInfo, properties):Play()
        else
            for property, value in properties do
                instance[property] = value
            end
        end
    end
end

-- Flip the profile on or off from settings. It fades out before it goes, and the rows only take
-- its height once it's actually gone, so neither end of the switch snaps.
function sidebar.setProfileEnabled(window, enabled)
    if not window.profile then
        window.settings.showProfile = enabled
        return
    end

    if enabled then
        window.settings.showProfile = true
        sidebar.reflowProfile(window)
        sidebar.setProfileShown(window, true, settleInfo)
        return
    end

    -- still on for the length of the fade, so setProfileShown has something to animate
    sidebar.setProfileShown(window, false, settleInfo)
    task.delay(settleInfo.Time, function()
        if window.unloaded or window.settings.showProfile then
            return -- turned back on mid-fade
        end
        sidebar.reflowProfile(window)
    end)
    window.settings.showProfile = false
end

-- Set the line under the player's name. Empty (or nil) drops the line entirely.
function sidebar.setSubtitle(window, text)
    if not window.profileSubtitle then
        return
    end

    local resolved = if type(text) == "string" and text ~= "" then locale.resolve(text) else nil
    window.profileSubtitle.Text = resolved or ""
    window.profileSubtitle.Visible = resolved ~= nil
end

return sidebar
