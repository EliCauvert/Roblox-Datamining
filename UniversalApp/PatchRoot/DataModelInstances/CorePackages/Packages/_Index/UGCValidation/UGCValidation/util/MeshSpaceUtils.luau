-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Parent = script.Parent.Parent
local BoundsDataUtilsModule = require(Parent.util.BoundsDataUtils)
local GetAttachmentCFrameInPartSpaceModule = require(Parent.util.getAttachmentCFrameInPartSpace)

local function toWorldSpace(Max, BoundsDimensions: number) --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return Max * (BoundsDimensions / 2)
end

local function calculateLocalSpaceTransform(Cframe, NewRotation): CFrame --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	local ScaledInverted = Cframe.Rotation:Inverse() * NewRotation.Rotation
	
	return CFrame.new(Cframe.Rotation:Inverse() * (NewRotation.Position - Cframe.Position)) * ScaledInverted
end

return {
	clampAttachmentToBounds = function(p1, p2, p3, p4): CFrame
		-- upvalues: GetAttachmentCFrameInPartSpaceModule (copy), BoundsDataUtilsModule (copy), calculateLocalSpaceTransform (copy), toWorldSpace (copy)
		local p5 = p4 or 0.001
		local ScaledCframe = p2.cframe * GetAttachmentCFrameInPartSpaceModule(p1)
		local BoundsCenters = BoundsDataUtilsModule.calculateBoundsCenters(p2.boundsData)
		local BoundsDimensions: number = BoundsDataUtilsModule.calculateBoundsDimensions(p2.boundsData)
		assert(BoundsCenters, "meshCenterPos is nil")
		assert(BoundsDimensions, "meshDimensions is nil")
		local PositionDelta = ScaledCframe.Position - BoundsCenters
		local WorldSpace = toWorldSpace(p3.min, BoundsDimensions)
		local WorldSpace1 = toWorldSpace(p3.max, BoundsDimensions)
		local Vector = {}
		
		for _, Value in { "X", "Y", "Z" } do
			Vector[Value] = {}
			local VectorEntry = Vector[Value]
			local WorldSpaceEntryDelta = WorldSpace1[Value] - p5
			Vector[Value].min = WorldSpace[Value] + p5
			VectorEntry.max = WorldSpaceEntryDelta
			
			if Vector[Value].max < Vector[Value].min then
				local ScaledWorldSpaceEntry = (WorldSpace[Value] + WorldSpace1[Value]) * 0.5
				local VectorEntry1 = Vector[Value]
				Vector[Value].min = ScaledWorldSpaceEntry
				VectorEntry1.max = ScaledWorldSpaceEntry
			end
		end
		local NewRotation = ScaledCframe.Rotation + (BoundsCenters + Vector3.new(math.clamp(PositionDelta.X, Vector.X.min, Vector.X.max), math.clamp(PositionDelta.Y, Vector.Y.min, Vector.Y.max), (math.clamp(PositionDelta.Z, Vector.Z.min, Vector.Z.max))))
		local Cframe = p2.cframe
		
		return calculateLocalSpaceTransform(Cframe, NewRotation)
	end
}