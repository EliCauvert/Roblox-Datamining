local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local FloatingWindowModule = require(Parent.FloatingWindow)
local ChatWindowLayoutModule = require(AppChat.Components.ChatConversationOverlay.ChatWindowLayout)
local BUBBLESIZE = ChatWindowLayoutModule.BUBBLE_SIZE
local BUBBLEGAP = ChatWindowLayoutModule.BUBBLE_GAP
local TILEWIDTH = ChatWindowLayoutModule.TILE_WIDTH
local TILEHEIGHT = ChatWindowLayoutModule.TILE_HEIGHT
local SIDEMARGIN = ChatWindowLayoutModule.SIDE_MARGIN

local function passInputThrough(p1)
	if p1 ~= nil then
		p1.Interactable = false
	end
end

return function(p1)
	-- upvalues: BUBBLESIZE (copy), BUBBLEGAP (copy), TILEHEIGHT (copy), SIDEMARGIN (copy), ReactModule (copy), FloatingWindowModule (copy), FoundationModule (copy), passInputThrough (copy), TILEWIDTH (copy)
	return ReactModule.createElement(FloatingWindowModule.Window, {
		behavior = FloatingWindowModule.Behaviors.CornerDock,
		boundsInsets = {
			bottom = 12,
			top = 64 + BUBBLESIZE + BUBBLEGAP + p1.stackIndex * (TILEHEIGHT + BUBBLEGAP),
			left = SIDEMARGIN,
			right = SIDEMARGIN
		},
		children = ReactModule.createElement(FoundationModule.View, {
			tag = "row align-y-center gap-small size-full padding-x-medium stroke-standard stroke-emphasis radius-circle bg-surface-300",
			testId = "pinned-chat-tile"
		}, {
			Icon = ReactModule.createElement(FoundationModule.Icon, {
				LayoutOrder = 1,
				name = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter,
				ref = passInputThrough,
				size = FoundationModule.Enums.IconSize.Medium
			}),
			Name = ReactModule.createElement(FoundationModule.Text, {
				tag = "grow auto-y text-body-medium text-truncate-end content-emphasis",
				testId = "pinned-chat-tile-name",
				LayoutOrder = 2,
				Text = p1.name,
				ref = passInputThrough
			})
		}),
		displayOrder = p1.displayOrder,
		initialCenter = UDim2.fromScale(1, 0),
		onActivated = p1.onActivated,
		screenInsets = Enum.ScreenInsets.DeviceSafeInsets,
		size = UDim2.fromOffset(TILEWIDTH, TILEHEIGHT),
		testId = `pinned-chat-window-{p1.userId}`
	})
end