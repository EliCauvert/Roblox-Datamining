-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Edge = require(script:FindFirstAncestor("FriendsCalling").Parent.FloatingWindow).Edge
local Data = {
	minimumHiddenFraction = 0.25,
	visiblePixels = 28,
	edges = { Edge.Left, Edge.Right }
}
local Data1 = {
	minimumHiddenFraction = 0.25,
	visiblePixels = 28,
	edges = { Edge.Left }
}
local Data2 = {
	minimumHiddenFraction = 0.25,
	visiblePixels = 28,
	edges = { Edge.Right }
}

local function screenEdgeInsets(p1, p2: number)
	return {
		bottom = math.max(p1.bottom, p2),
		left = math.max(p1.left, p2),
		right = math.max(p1.right, p2),
		top = math.max(p1.top, p2)
	}
end

local function collapsedStashOptions(DeviceBounds, EdgeMargin) --[[ Line: 75 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Data (copy), Data2 (copy), Data1 (copy)
	local IsRightBelow: boolean = EdgeMargin < DeviceBounds.left and DeviceBounds.right < DeviceBounds.left
	local IsRightAbove: boolean = EdgeMargin < DeviceBounds.right and DeviceBounds.right > DeviceBounds.left
	
	return if IsRightBelow or IsRightAbove then if IsRightBelow then Data2 else Data1 else Data
end

local function resolveExpandedCard(p1)
	if p1.isPortrait then
		local Top = p1.deviceBounds.top
		local TopStaysOpen = p1.topStaysOpen
		
		return {
			boundsInsets = {
				bottom = 0,
				left = 0,
				right = 0,
				top = if TopStaysOpen then Top else 0
			},
			hasRoundedCorners = TopStaysOpen,
			size = UDim2.fromScale(1, 1),
			topPadding = if TopStaysOpen then 0 else Top
		}
	else
		local DeviceBounds = p1.deviceBounds
		local EdgeMargin: number = p1.edgeMargin
		
		return {
			hasRoundedCorners = true,
			topPadding = 0,
			boundsInsets = {
				bottom = math.max(DeviceBounds.bottom, EdgeMargin),
				left = math.max(DeviceBounds.left, EdgeMargin),
				right = math.max(DeviceBounds.right, EdgeMargin),
				top = math.max(DeviceBounds.top, EdgeMargin)
			},
			size = UDim2.new(0, 416, 1, 0)
		}
	end
end

return function(p1)
	-- upvalues: Data (copy), Data2 (copy), Data1 (copy), resolveExpandedCard (copy), collapsedStashOptions (copy)
	local DeviceBounds = p1.deviceBounds
	local EdgeMargin: number = p1.edgeMargin
	local DeviceBounds1 = p1.deviceBounds
	local EdgeMargin1 = p1.edgeMargin
	
	return {
		collapsed = {
			boundsInsets = {
				bottom = math.max(DeviceBounds.bottom, EdgeMargin),
				left = math.max(DeviceBounds.left, EdgeMargin),
				right = math.max(DeviceBounds.right, EdgeMargin),
				top = math.max(DeviceBounds.top, EdgeMargin)
			},
			stashOptions = collapsedStashOptions(DeviceBounds1, EdgeMargin1)
		},
		expanded = resolveExpandedCard(p1)
	}
end