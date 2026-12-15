local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local BuilderIconsModule = require(Parent.BuilderIcons)
local FloatingWindowModule = require(Parent.FloatingWindow)
local ChatConversationContainerModule = require(AppChat.Components.ChatConversation.ChatConversationContainer)
local ChatWindowLayoutModule = require(script.Parent.ChatWindowLayout)
local PANELMAXWIDTH = ChatWindowLayoutModule.PANEL_MAX_WIDTH
local PANELMAXHEIGHT = ChatWindowLayoutModule.PANEL_MAX_HEIGHT
local PANELMINHEIGHT = ChatWindowLayoutModule.PANEL_MIN_HEIGHT
local BUBBLESIZE = ChatWindowLayoutModule.BUBBLE_SIZE
local BUBBLEGAP = ChatWindowLayoutModule.BUBBLE_GAP
local TILEWIDTH = ChatWindowLayoutModule.TILE_WIDTH
local TILEHEIGHT = ChatWindowLayoutModule.TILE_HEIGHT
local SIDEMARGIN = ChatWindowLayoutModule.SIDE_MARGIN
local TOPMARGIN = ChatWindowLayoutModule.TOP_MARGIN
local BOTTOMMARGIN = ChatWindowLayoutModule.BOTTOM_MARGIN
local Navigation = {
	isFocused = function(): boolean
		return true
	end,
	addListener = function()
		return { remove = function() end }
	end,
	getParam = function(_, p1)
		return p1
	end,
	setParams = function() end
}

local function passInputThrough(p1)
	if p1 ~= nil then
		p1.Interactable = false
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), ChatConversationContainerModule (copy), Navigation (copy), FoundationModule (copy), TOPMARGIN (copy), SIDEMARGIN (copy), BOTTOMMARGIN (copy), BUBBLESIZE (copy), BUBBLEGAP (copy), TILEHEIGHT (copy), PANELMAXWIDTH (copy), PANELMINHEIGHT (copy), PANELMAXHEIGHT (copy), BuilderIconsModule (copy), passInputThrough (copy), TILEWIDTH (copy), FloatingWindowModule (copy)
	local Element = if p1.conversationId then ReactModule.createElement(ChatConversationContainerModule, {
		shouldOffsetForKeyboard = false,
		conversationId = p1.conversationId,
		updateConversationTitle = p1.updateConversationTitle,
		openViewProfile = p1.openViewProfile,
		navigateBack = p1.onClose,
		navigation = Navigation
	}) else ReactModule.createElement(FoundationModule.Text, {
		tag = "size-full text-body-medium text-align-x-center text-align-y-center content-muted",
		Text = if p1.hasError then "!" else "..."
	})
	local BoundsInsets = {
		top = p1.topInset + TOPMARGIN,
		left = SIDEMARGIN,
		right = SIDEMARGIN,
		bottom = math.max(BOTTOMMARGIN, p1.keyboardInset)
	}
	local YDelta = p1.screenSize.Y - BoundsInsets.top - BoundsInsets.bottom
	local CollapsedPresentation = if p1.isCollapsed then p1.collapsedPresentation else nil
	
	if CollapsedPresentation == "tile" then
		BoundsInsets.bottom += BUBBLESIZE + BUBBLEGAP + p1.stackIndex * (TILEHEIGHT + BUBBLEGAP)
	elseif CollapsedPresentation == "bubble" then
		BoundsInsets.bottom += p1.stackIndex * (BUBBLESIZE + BUBBLEGAP)
	end
	local _UDim2 = UDim2.fromOffset(math.min(PANELMAXWIDTH, p1.screenSize.X - 2 * SIDEMARGIN), (math.clamp(YDelta, PANELMINHEIGHT, PANELMAXHEIGHT)))
	local Element1 = ReactModule.createElement(FoundationModule.View, {
		tag = "col stroke-standard stroke-emphasis radius-large clip bg-surface-300",
		testId = "chat-conversation-overlay",
		Size = _UDim2,
		Visible = not p1.isCollapsed
	}, {
		Header = ReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-medium",
			LayoutOrder = 1,
			ref = if p1.isCollapsed then nil else p1.onDragInputTarget
		}, {
			Title = ReactModule.createElement(FoundationModule.Text, {
				tag = "grow auto-y text-heading-small text-truncate-end content-emphasis",
				LayoutOrder = 1,
				Text = p1.title or ""
			}),
			OpenInChatTabButton = if p1.conversationId then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				testId = "chat-conversation-overlay-open-in-chat-tab",
				LayoutOrder = 2,
				icon = FoundationModule.Enums.IconName.ArrowUpRightFromSquare,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = p1.onOpenInChatTab
			}) else nil,
			CollapseButton = if p1.canCollapse then ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				testId = "chat-conversation-overlay-collapse",
				LayoutOrder = 3,
				icon = BuilderIconsModule.Icon.Pin,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = p1.onCollapse
			}) else nil,
			CloseButton = ReactModule.createElement(FoundationModule.IconButton, {
				isCircular = true,
				testId = "chat-conversation-overlay-close",
				LayoutOrder = 4,
				icon = BuilderIconsModule.Icon.X,
				variant = FoundationModule.Enums.ButtonVariant.Utility,
				size = FoundationModule.Enums.InputSize.Medium,
				onActivated = p1.onClose
			})
		}),
		Content = ReactModule.createElement(FoundationModule.View, { tag = "grow size-full-0 clip", LayoutOrder = 2 }, { Conversation = Element })
	})
	local Uppered = if p1.title == nil or p1.title == "" then nil else string.upper(utf8.char(utf8.codepoint(p1.title)))
	local _UDim2_1: UDim2 = if CollapsedPresentation == "tile" then UDim2.fromOffset(TILEWIDTH, TILEHEIGHT) elseif CollapsedPresentation == "hidden" then UDim2.fromOffset(0, 0) else UDim2.fromOffset(BUBBLESIZE, BUBBLESIZE)
	
	return ReactModule.createElement(ReactModule.Fragment, nil, {
		KeyboardDismiss = if p1.keyboardInset > 0 and not p1.isCollapsed then ReactModule.createElement("ScreenGui", {
			Name = "ChatKeyboardDismiss",
			ResetOnSpawn = false,
			DisplayOrder = p1.displayOrder - 1,
			ScreenInsets = Enum.ScreenInsets.None,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, {
			Area = ReactModule.createElement(FoundationModule.View, {
				tag = "size-full",
				testId = "chat-conversation-overlay-keyboard-dismiss",
				onActivated = p1.onDismissKeyboard
			})
		}) else nil,
		Window = ReactModule.createElement(FloatingWindowModule.Window, {
			testId = "chat-conversation-window",
			behavior = FloatingWindowModule.Behaviors.CornerDock,
			boundsInsets = BoundsInsets,
			children = ReactModule.createElement(FoundationModule.View, { tag = "size-full" }, {
				Panel = Element1,
				Bubble = if CollapsedPresentation == "bubble" then ReactModule.createElement(FoundationModule.View, {
					tag = "align-x-center align-y-center size-full stroke-standard stroke-emphasis radius-circle bg-surface-300",
					testId = "chat-conversation-overlay-bubble",
					ref = p1.onDragInputTarget
				}, {
					Initial = if Uppered then ReactModule.createElement(FoundationModule.Text, {
						tag = "auto-xy text-heading-medium content-emphasis",
						testId = "chat-conversation-overlay-bubble-initial",
						Text = Uppered,
						ref = passInputThrough
					}) else nil,
					Icon = if Uppered then nil else ReactModule.createElement(FoundationModule.Icon, {
						name = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter,
						ref = passInputThrough,
						size = FoundationModule.Enums.IconSize.Large
					})
				}) else nil,
				Tile = if CollapsedPresentation == "tile" then ReactModule.createElement(FoundationModule.View, {
					tag = "row align-y-center gap-small size-full padding-x-medium stroke-standard stroke-emphasis radius-circle bg-surface-300",
					testId = "chat-conversation-overlay-tile",
					ref = p1.onDragInputTarget
				}, {
					Icon = ReactModule.createElement(FoundationModule.Icon, {
						LayoutOrder = 1,
						name = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter,
						ref = passInputThrough,
						size = FoundationModule.Enums.IconSize.Medium
					}),
					Name = ReactModule.createElement(FoundationModule.Text, {
						tag = "grow auto-y text-body-medium text-truncate-end content-emphasis",
						testId = "chat-conversation-overlay-tile-name",
						LayoutOrder = 2,
						Text = if p1.title == nil or p1.title == "" then "..." else p1.title,
						ref = passInputThrough
					})
				}) else nil
			}),
			displayOrder = p1.displayOrder,
			dragInputTarget = p1.dragInputTarget,
			initialCenter = UDim2.fromScale(1, 1),
			onActivated = if CollapsedPresentation == "hidden" or not p1.isCollapsed then nil else p1.onExpand,
			screenInsets = Enum.ScreenInsets.None,
			size = if p1.isCollapsed then _UDim2_1 else _UDim2
		})
	})
end