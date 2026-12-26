-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.8ms ]]

local EasingModule = require(script.Parent.Easing)
local _ = require(script.Parent.ItemAnchors)
local ViewportProjectionModule = require(script.Parent.ViewportProjection)
local Module = {
	anchorPosition = function(p1)
		return p1.part.CFrame:PointToWorldSpace(p1.offset)
	end,
	facingWeight = function(p1, CF, Position, AnchorPositionResult)
		-- upvalues: EasingModule (copy)
		local Normal = p1.normal
		
		if Normal then
			local DotProduct = CF:VectorToWorldSpace(Normal):Dot((Position - AnchorPositionResult).Unit)
			
			return EasingModule.smoothstep(math.cos((math.rad(p1.zeroDegrees))), math.cos((math.rad(p1.fullDegrees))), DotProduct) * p1.weight
		else
			return p1.weight
		end
	end
}

function Module.evaluate(List, p1, Callback)
	-- upvalues: Module (copy), ViewportProjectionModule (copy)
	local Position = p1.cameraCFrame.Position
	local List1 = {}
	
	for _, Value in List do
		local v1 = nil
		
		for _, Anchor in Value.anchors do
			local AnchorPositionResult = Module.anchorPosition(Anchor)
			local FacingWeightResult: number = Module.facingWeight(Anchor, p1.rootCFrame, Position, AnchorPositionResult)
			local WorldToViewportResult, WorldToViewportResult2 = ViewportProjectionModule.worldToViewport(p1.cameraCFrame, p1.fieldOfView, p1.viewportSize, AnchorPositionResult)
			local CallbackResult = FacingWeightResult > 0 and WorldToViewportResult2 > 0 and (ViewportProjectionModule.isInsideViewport(WorldToViewportResult, p1.viewportSize, -4) and Callback(Position, AnchorPositionResult, Anchor))
			local FacingWeightResult1: number = if CallbackResult then FacingWeightResult else 0
			
			if v1 == nil or v1.weight < FacingWeightResult1 then
				v1 = {
					itemId = Value.itemId,
					position = WorldToViewportResult,
					facing = FacingWeightResult,
					weight = FacingWeightResult1
				}
			end
		end
		if v1 then
			table.insert(List1, v1)
		end
	end
	return List1
end

function Module.visibleCharacterParams(World, Object)
	local FilterDescendantsInstances = {}
	
	for _, Child in World:GetChildren() do
		if Child ~= Object then
			table.insert(FilterDescendantsInstances, Child)
		end
	end
	for _, Part in Object:GetDescendants() do
		if Part:IsA("BasePart") and Part.Transparency >= 1 then
			table.insert(FilterDescendantsInstances, Part)
		end
	end
	local RaycastParams1 = RaycastParams.new()
	RaycastParams1.FilterType = Enum.RaycastFilterType.Exclude
	RaycastParams1.FilterDescendantsInstances = FilterDescendantsInstances
	
	return RaycastParams1
end

function Module.createRaycastCheck(World, p2)
	-- upvalues: Module (copy)
	local VisibleCharacterParamsResult = Module.visibleCharacterParams(World, p2)
	
	return function(Origin, p3, p4): boolean
		-- upvalues: World (copy), VisibleCharacterParamsResult (copy)
		local Offset = p3 - Origin
		local RaycastResult = World:Raycast(Origin, Offset * 1.02, VisibleCharacterParamsResult)
		
		return RaycastResult == nil or (if RaycastResult.Instance == p4.target or RaycastResult.Instance:IsDescendantOf(p4.target) then true else Offset.Magnitude - 0.08 <= RaycastResult.Distance)
	end
end

return Module