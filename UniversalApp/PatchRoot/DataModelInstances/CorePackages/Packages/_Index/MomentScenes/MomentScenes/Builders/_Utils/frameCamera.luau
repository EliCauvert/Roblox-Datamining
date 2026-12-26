-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local AvatarFloorPositionModule = require(script.Parent.avatarFloorPosition)
local MomentScenesFrameCameraPadding = require(script:FindFirstAncestor("MomentScenes").Parent.SafeFlags).createGetFString("MomentScenesFrameCameraPadding", "2")

local function cameraPadding(): number --[[ Line: 27 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: MomentScenesFrameCameraPadding (copy)
	local Number: number? = tonumber(MomentScenesFrameCameraPadding())
	
	return if Number == nil or Number <= 0 then 2 else Number
end

local function headTopAboveRoot(HumanoidRootPart, Head) --[[ Line: 71 | Recovered 2 calls inlined by the compiler ]]
	return Head.Position.Y - HumanoidRootPart.Position.Y + 0.5 * Head.Size.Y
end

local function emptyFit()
	return CFrame.lookAt(Vector3.new(0, 2.5, 8), Vector3.new(0, 2, 0)), Vector3.new(0, 2, 0), 8
end

local function distanceToFit(Vector, Degrees: number): number
	-- upvalues: MomentScenesFrameCameraPadding (copy), cameraPadding (copy)
	local RadiansDegreesRatio = math.rad(Degrees) / 2
	local AtanResult = math.atan(math.tan(RadiansDegreesRatio) * 0.5625)
	local Largest = math.max(if math.tan(RadiansDegreesRatio) > 0 then Vector.Y / 2 / math.tan(RadiansDegreesRatio) else 8, if math.tan(AtanResult) > 0 then Vector.X / 2 / math.tan(AtanResult) else 8, 1)
	
	return Largest * cameraPadding()
end

local function fitBox(Vector, Vector1, p1)
	-- upvalues: distanceToFit (copy)
	local Target = (Vector + Vector1) / 2
	local Z = distanceToFit(Vector1 - Vector, p1)
	
	return CFrame.lookAt(Target + Vector3.new(0, 0, Z), Target), Target, Z
end

return {
	fitStandingCharacters = function(List, p1)
		-- upvalues: AvatarFloorPositionModule (copy), emptyFit (copy), fitBox (copy), headTopAboveRoot (copy)
		local Vector = Vector3.new(1e999, 1e999, 1e999)
		local Vector1 = Vector3.new(-1e999, -1e999, -1e999)
		local Flag = false
		
		for _, Object in List do
			local HumanoidRootPart = Object:FindFirstChild("HumanoidRootPart")
			local Head = Object:FindFirstChild("Head")
			local HeightForCharacterResult = AvatarFloorPositionModule.heightForCharacter(Object)
			
			if HumanoidRootPart ~= nil and HumanoidRootPart:IsA("BasePart") and Head ~= nil and Head:IsA("BasePart") and HeightForCharacterResult ~= nil then
				Flag = true
				local NewHeightForCharacterResult = HeightForCharacterResult + headTopAboveRoot(HumanoidRootPart, Head)
				local ScaledNewHeightForCharacterResult = NewHeightForCharacterResult * 0.24
				local Position = HumanoidRootPart.Position
				Vector = Vector3.new(math.min(Vector.X, Position.X - ScaledNewHeightForCharacterResult), math.min(Vector.Y, 0), (math.min(Vector.Z, Position.Z - 0.75)))
				Vector1 = Vector3.new(math.max(Vector1.X, Position.X + ScaledNewHeightForCharacterResult), math.max(Vector1.Y, NewHeightForCharacterResult), (math.max(Vector1.Z, Position.Z + 0.75)))
			end
		end
		if Flag then
			return fitBox(Vector, Vector1, p1)
		else
			return emptyFit()
		end
	end,
	fitStandingFace = function(List, p2)
		-- upvalues: AvatarFloorPositionModule (copy), emptyFit (copy), fitBox (copy), headTopAboveRoot (copy)
		local Vector = Vector3.new(1e999, 1e999, 1e999)
		local Vector1 = Vector3.new(-1e999, -1e999, -1e999)
		local Flag = false
		
		for _, Object in List do
			local HumanoidRootPart = Object:FindFirstChild("HumanoidRootPart")
			local Head = Object:FindFirstChild("Head")
			local HeightForCharacterResult = AvatarFloorPositionModule.heightForCharacter(Object)
			
			if HumanoidRootPart ~= nil and HumanoidRootPart:IsA("BasePart") and Head ~= nil and Head:IsA("BasePart") and HeightForCharacterResult ~= nil then
				Flag = true
				local NewHeightForCharacterResult = HeightForCharacterResult + headTopAboveRoot(HumanoidRootPart, Head)
				local Position = HumanoidRootPart.Position
				Vector = Vector3.new(math.min(Vector.X, Position.X - 0.7), math.min(Vector.Y, NewHeightForCharacterResult - 2), (math.min(Vector.Z, Position.Z - 0.5)))
				Vector1 = Vector3.new(math.max(Vector1.X, Position.X + 0.7), math.max(Vector1.Y, NewHeightForCharacterResult), (math.max(Vector1.Z, Position.Z + 0.5)))
			end
		end
		if Flag then
			return fitBox(Vector, Vector1, p2)
		else
			return emptyFit()
		end
	end
}