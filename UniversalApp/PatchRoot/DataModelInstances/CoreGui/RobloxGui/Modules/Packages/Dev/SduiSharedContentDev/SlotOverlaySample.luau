local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent

local function _()
	return require(script.Parent.View.React.slotBadge)
end

local _ = function()
	-- upvalues: Parent (copy)
	return require(Parent.SduiSharedContent.Components.SlotOverlay.View.React.SlotOverlayView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local SlotBadgeModule = require(script.Parent.View.React.slotBadge)
	local _ = require(Parent.SduiSharedContent.Components.SlotOverlay.View.React.SlotOverlayView)
	
	return {
		padding = 8,
		layoutOrder = 1,
		zIndex = 1,
		size = UDim2.fromOffset(240, 240),
		topLeftSlot = SlotBadgeModule("TopLeft", Color3.fromRGB(0, 162, 255)),
		topRightSlot = SlotBadgeModule("TopRight", Color3.fromRGB(255, 170, 0)),
		centerMiddleSlot = SlotBadgeModule("CenterMiddle", Color3.fromRGB(0, 190, 120)),
		bottomLeftSlot = SlotBadgeModule("BottomLeft", Color3.fromRGB(220, 60, 90)),
		bottomRightSlot = SlotBadgeModule("BottomRight", Color3.fromRGB(140, 90, 220))
	}
end