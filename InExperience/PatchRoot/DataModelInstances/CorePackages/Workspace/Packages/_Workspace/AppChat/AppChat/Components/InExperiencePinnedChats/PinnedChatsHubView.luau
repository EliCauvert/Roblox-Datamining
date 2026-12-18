local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FloatingWindowModule = require(Parent.FloatingWindow)
local ChatWindowLayoutModule = require(AppChat.Components.ChatConversationOverlay.ChatWindowLayout)

local function passInputThrough(p1)
	if p1 ~= nil then
		p1.Interactable = false
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), FloatingWindowModule (copy), ChatWindowLayoutModule (copy), FoundationModule (copy), passInputThrough (copy)
	return ReactModule.createElement(FloatingWindowModule.Window, {
		testId = "in-experience-pinned-chats-hub-window",
		behavior = FloatingWindowModule.Behaviors.CornerDock,
		boundsInsets = {
			top = 64,
			bottom = 12,
			left = ChatWindowLayoutModule.SIDE_MARGIN,
			right = ChatWindowLayoutModule.SIDE_MARGIN
		},
		children = ReactModule.createElement(FoundationModule.View, {
			tag = "align-x-center align-y-center size-full stroke-standard stroke-emphasis radius-circle bg-surface-300",
			testId = if p1.isExpanded then "in-experience-pinned-chats-hub-expanded" else "in-experience-pinned-chats-hub"
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				name = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter,
				ref = passInputThrough,
				size = FoundationModule.Enums.IconSize.Large
			})
		}),
		displayOrder = p1.displayOrder,
		initialCenter = UDim2.fromScale(1, 0),
		onActivated = p1.onToggle,
		screenInsets = Enum.ScreenInsets.DeviceSafeInsets,
		size = UDim2.fromOffset(ChatWindowLayoutModule.BUBBLE_SIZE, ChatWindowLayoutModule.BUBBLE_SIZE)
	})
end