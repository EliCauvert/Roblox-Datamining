local Parent = script:FindFirstAncestor("AppChat").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FloatingWindowModule = require(Parent.FloatingWindow)
local ChatWindowLayoutModule = require(script.Parent.ChatWindowLayout)

local function passInputThrough(p1)
	if p1 ~= nil then
		p1.Interactable = false
	end
end

return function(p1)
	-- upvalues: ReactModule (copy), FloatingWindowModule (copy), ChatWindowLayoutModule (copy), FoundationModule (copy), passInputThrough (copy)
	return ReactModule.createElement(FloatingWindowModule.Window, {
		testId = "pinned-chats-hub-window",
		behavior = FloatingWindowModule.Behaviors.CornerDock,
		boundsInsets = {
			top = p1.topInset + ChatWindowLayoutModule.TOP_MARGIN,
			left = ChatWindowLayoutModule.SIDE_MARGIN,
			right = ChatWindowLayoutModule.SIDE_MARGIN,
			bottom = math.max(ChatWindowLayoutModule.BOTTOM_MARGIN, p1.keyboardInset)
		},
		children = ReactModule.createElement(FoundationModule.View, {
			tag = "align-x-center align-y-center size-full stroke-standard stroke-emphasis radius-circle bg-surface-300",
			ref = p1.onDragInputTarget,
			testId = if p1.isExpanded then "pinned-chats-hub-expanded" else "pinned-chats-hub"
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				name = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter,
				ref = passInputThrough,
				size = FoundationModule.Enums.IconSize.Large
			})
		}),
		displayOrder = p1.displayOrder,
		dragInputTarget = p1.dragInputTarget,
		initialCenter = UDim2.fromScale(1, 1),
		onActivated = p1.onToggle,
		screenInsets = Enum.ScreenInsets.None,
		size = UDim2.fromOffset(ChatWindowLayoutModule.BUBBLE_SIZE, ChatWindowLayoutModule.BUBBLE_SIZE)
	})
end