-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.9ms ]]

local _ = require(script.Parent.Corner)
local EdgeModule = require(script.Parent.Edge)
local GeometryModule = require(script.Parent.Geometry)
local _ = require(script.Parent.Types)

local function hiddenFractionPastEdge(Vector, p1, Vector1: number, Left) --[[ Line: 34 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EdgeModule (copy)
	local VectorRatio = Vector1 / 2
	
	return if Left == EdgeModule.Left then (VectorRatio.X - Vector.X) / Vector1.X else (Vector.X + VectorRatio.X - p1.X) / Vector1.X
end

local Module = {
	resolveEdge = function(Center, BoundsSize, WindowSize: number, p1)
		-- upvalues: EdgeModule (copy), hiddenFractionPastEdge (copy)
		local BestValue = nil
		local MinimumHiddenFraction = p1.minimumHiddenFraction
		
		for _, Edge in p1.edges do
			local HiddenFractionPastEdgeResult = hiddenFractionPastEdge(Center, BoundsSize, WindowSize, Edge)
			
			if MinimumHiddenFraction < HiddenFractionPastEdgeResult then
				BestValue = Edge
				MinimumHiddenFraction = HiddenFractionPastEdgeResult
			end
		end
		return BestValue
	end,
	target = function(Center, BoundsSize, WindowSize: number, p2, Edge, ScreenInsetResult): Vector2
		-- upvalues: GeometryModule (copy), EdgeModule (copy)
		local ClampCenterResult = GeometryModule.clampCenter(Center, BoundsSize, WindowSize)
		local WindowSizeRatio = WindowSize / 2
		
		if Edge == EdgeModule.Left then
			return Vector2.new(p2.visiblePixels - WindowSizeRatio.X - ScreenInsetResult, ClampCenterResult.Y)
		else
			return Vector2.new(BoundsSize.X + WindowSizeRatio.X - p2.visiblePixels + ScreenInsetResult, ClampCenterResult.Y)
		end
	end,
	clampCenter = function(Center, BoundsSize, WindowSize, p2)
		-- upvalues: GeometryModule (copy), EdgeModule (copy)
		local CenterLimitsResult = GeometryModule.centerLimits(BoundsSize, WindowSize)
		
		if table.find(p2.edges, EdgeModule.Left) ~= nil then
			CenterLimitsResult.left = -math.huge
		end
		if table.find(p2.edges, EdgeModule.Right) ~= nil then
			CenterLimitsResult.right = math.huge
		end
		return GeometryModule.clampToLimits(Center, CenterLimitsResult)
	end
}

local function stashedSpot(p2, p3, p4, Edge)
	-- upvalues: Module (copy), GeometryModule (copy), EdgeModule (copy)
	local TargetResult = Module.target(p3.center, p3.boundsSize, p3.windowSize, p4, Edge, p3.screenInset(Edge))
	local NormalizedCenterResult = GeometryModule.normalizedCenter(TargetResult, p3.boundsSize)
	
	return {
		center = TargetResult,
		corner = p2.corner,
		edge = Edge,
		normalizedPosition = Vector2.new(if Edge == EdgeModule.Left then 0 else 1, NormalizedCenterResult.Y)
	}
end

local function allowedEdge(Value, p2) --[[ Line: 96 | Recovered 2 calls inlined by the compiler ]]
	return if Value == nil or table.find(p2.edges, Value) == nil then nil else Value
end

function Module.follow(p2, p3)
	-- upvalues: Module (copy), allowedEdge (copy)
	local Edge = p2.dock.edge
	local AllowedEdgeResult = allowedEdge(Edge, p3)
	
	if AllowedEdgeResult == nil then
		return Module.clampCenter(p2.center, p2.boundsSize, p2.windowSize, p3)
	else
		return Module.target(p2.center, p2.boundsSize, p2.windowSize, p3, AllowedEdgeResult, p2.screenInset(AllowedEdgeResult))
	end
end

function Module.release(p2, p3, p4)
	-- upvalues: Module (copy), stashedSpot (copy)
	local ResolveEdgeResult = Module.resolveEdge(p3.center, p3.boundsSize, p3.windowSize, p4)
	
	return if ResolveEdgeResult == nil then p2 else stashedSpot(p2, p3, p4, ResolveEdgeResult)
end

function Module.rest(p2, p3, p4)
	-- upvalues: stashedSpot (copy), allowedEdge (copy)
	local Edge = p3.dock.edge
	local AllowedEdgeResult = allowedEdge(Edge, p4)
	
	return if AllowedEdgeResult == nil then p2 else stashedSpot(p2, p3, p4, AllowedEdgeResult)
end

return Module