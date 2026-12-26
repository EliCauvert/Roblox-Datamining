-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.4ms ]]

local PromiseModule = require(script:FindFirstAncestor("EditProfileBackground").Parent.Promise)
local Players = game:GetService("Players")
local _Color3 = Color3.fromRGB(163, 162, 165)
local v1 = nil

local function greyOut(HumanoidModelFromDescriptionAsync)
	-- upvalues: _Color3 (copy)
	for _, Descendant in HumanoidModelFromDescriptionAsync:GetDescendants() do
		if Descendant:IsA("Decal") or Descendant:IsA("SurfaceAppearance") then
			Descendant:Destroy()
		elseif Descendant:IsA("CharacterMesh") then
			Descendant.BaseTextureId = 0
			Descendant.OverlayTextureId = 0
		elseif Descendant:IsA("SpecialMesh") then
			Descendant.TextureId = ""
		elseif Descendant:IsA("BasePart") then
			Descendant.Material = Enum.Material.SmoothPlastic
			Descendant.Color = _Color3
			
			if Descendant:IsA("MeshPart") then
				pcall(function()
					-- upvalues: Descendant (copy)
					Descendant.TextureID = ""
				end)
			end
		end
	end
	HumanoidModelFromDescriptionAsync.Name = "StandIn"
end

local function buildModel(HumanoidDescription, R) --[[ Line: 53 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Players (copy), greyOut (copy)
	local HumanoidModelFromDescriptionAsync = Players:CreateHumanoidModelFromDescriptionAsync(HumanoidDescription, R)
	HumanoidDescription:Destroy()
	greyOut(HumanoidModelFromDescriptionAsync)
	
	return HumanoidModelFromDescriptionAsync
end

local function buildStandIn()
	-- upvalues: Players (copy), greyOut (copy), buildModel (copy)
	local HumanoidDescription = Instance.new("HumanoidDescription")
	
	return buildModel(HumanoidDescription, Enum.HumanoidRigType.R15)
end

local function applyBodyPart(HumanoidDescription, Id, Head): boolean
	if Id == Enum.AvatarAssetType.Head.Value or Id == Enum.AvatarAssetType.DynamicHead.Value then
		HumanoidDescription.Head = Head
	elseif Id == Enum.AvatarAssetType.Torso.Value then
		HumanoidDescription.Torso = Head
	elseif Id == Enum.AvatarAssetType.LeftArm.Value then
		HumanoidDescription.LeftArm = Head
	elseif Id == Enum.AvatarAssetType.RightArm.Value then
		HumanoidDescription.RightArm = Head
	elseif Id == Enum.AvatarAssetType.LeftLeg.Value then
		HumanoidDescription.LeftLeg = Head
	else
		if Id ~= Enum.AvatarAssetType.RightLeg.Value then
			return false
		end
		HumanoidDescription.RightLeg = Head
	end
	return true
end

local function pickScale(p1, p2)
	if p2 == nil or math.abs(p1 - p2) < 0.001 then
		return p1, false
	else
		return p2, true
	end
end

local function describeBodyShape(p1)
	-- upvalues: applyBodyPart (copy)
	local R6 = if p1.playerAvatarType == "R6" then Enum.HumanoidRigType.R6 else Enum.HumanoidRigType.R15
	local HumanoidDescription = Instance.new("HumanoidDescription")
	local IsRMatch = R6 == Enum.HumanoidRigType.R6
	
	if p1.assets then
		for _, Asset in p1.assets do
			if applyBodyPart(HumanoidDescription, Asset.assetType.id, Asset.id) then
				IsRMatch = true
			end
		end
	end
	local Scales = p1.scales or {}
	local Buffer = table.create(6, false)
	local HeightScale = HumanoidDescription.HeightScale
	local Height = Scales.height
	local HeightScale1 = nil
	local Flag = nil
	
	if Height == nil or math.abs(HeightScale - Height) < 0.001 then
		HeightScale1 = HeightScale
		Flag = false
	else
		HeightScale1 = Height
		Flag = true
	end
	HumanoidDescription.HeightScale = HeightScale1
	Buffer[1] = Flag
	local WidthScale = HumanoidDescription.WidthScale
	local Width = Scales.width
	local WidthScale1 = nil
	local Flag1 = nil
	
	if Width == nil or math.abs(WidthScale - Width) < 0.001 then
		WidthScale1 = WidthScale
		Flag1 = false
	else
		WidthScale1 = Width
		Flag1 = true
	end
	HumanoidDescription.WidthScale = WidthScale1
	Buffer[2] = Flag1
	local HeadScale = HumanoidDescription.HeadScale
	local Head = Scales.head
	local HeadScale1 = nil
	local Flag2 = nil
	
	if Head == nil or math.abs(HeadScale - Head) < 0.001 then
		HeadScale1 = HeadScale
		Flag2 = false
	else
		HeadScale1 = Head
		Flag2 = true
	end
	HumanoidDescription.HeadScale = HeadScale1
	Buffer[3] = Flag2
	local DepthScale = HumanoidDescription.DepthScale
	local Depth = Scales.depth
	local Flag3 = nil
	local DepthScale1 = nil
	
	if Depth == nil or math.abs(DepthScale - Depth) < 0.001 then
		DepthScale1 = DepthScale
		Flag3 = false
	else
		DepthScale1 = Depth
		Flag3 = true
	end
	HumanoidDescription.DepthScale = DepthScale1
	Buffer[4] = Flag3
	local ProportionScale = HumanoidDescription.ProportionScale
	local Proportion = Scales.proportion
	local ProportionScale1 = nil
	local Flag4 = nil
	
	if Proportion == nil or math.abs(ProportionScale - Proportion) < 0.001 then
		ProportionScale1 = ProportionScale
		Flag4 = false
	else
		ProportionScale1 = Proportion
		Flag4 = true
	end
	HumanoidDescription.ProportionScale = ProportionScale1
	Buffer[5] = Flag4
	local BodyTypeScale = HumanoidDescription.BodyTypeScale
	local BodyType = Scales.bodyType
	local BodyTypeScale1 = nil
	local Flag5 = nil
	
	if BodyType == nil or math.abs(BodyTypeScale - BodyType) < 0.001 then
		BodyTypeScale1 = BodyTypeScale
		Flag5 = false
	else
		BodyTypeScale1 = BodyType
		Flag5 = true
	end
	HumanoidDescription.BodyTypeScale = BodyTypeScale1
	Buffer[6] = Flag5
	
	if table.find(Buffer, true) then
		IsRMatch = true
	end
	if IsRMatch then
		return HumanoidDescription, R6
	else
		HumanoidDescription:Destroy()
		
		return nil, R6
	end
end

local function getOrCreateTemplate()
	-- upvalues: v1 (ref), PromiseModule (copy), buildStandIn (copy)
	if v1 then
		return v1
	else
		local NewPromise = PromiseModule.new(function(Callback1: (any) -> (), Callback: (any) -> ())
			-- upvalues: buildStandIn (upval)
			local Success, Result = pcall(buildStandIn)
			
			if Success and Result then
				Callback1(Result)
			else
				Callback("StandInCreationFailed")
			end
		end)
		v1 = NewPromise
		NewPromise:catch(function()
			-- upvalues: v1 (upval), NewPromise (copy)
			if v1 == NewPromise then
				v1 = nil
			end
		end)
		
		return NewPromise
	end
end

return {
	prefetch = function()
		-- upvalues: getOrCreateTemplate (copy)
		getOrCreateTemplate()
	end,
	get = function()
		-- upvalues: getOrCreateTemplate (copy)
		return getOrCreateTemplate():andThen(function(Result)
			return Result:Clone()
		end)
	end,
	fromAppearance = function(p2)
		-- upvalues: PromiseModule (copy), describeBodyShape (copy), buildModel (copy)
		return PromiseModule.new(function(Callback: (any) -> (), Callback1: (any) -> ())
			-- upvalues: describeBodyShape (upval), p2 (copy), buildModel (upval)
			local DescribeBodyShapeResult, DescribeBodyShapeResult2 = describeBodyShape(p2)
			
			if DescribeBodyShapeResult == nil then
				Callback(nil)
				
				return
			end
			local Success, Result = pcall(buildModel, DescribeBodyShapeResult, DescribeBodyShapeResult2)
			
			if Success and Result then
				Callback(Result)
			else
				Callback1("BodyShapeCreationFailed")
			end
		end)
	end,
	_resetForTesting = function()
		-- upvalues: v1 (ref)
		v1 = nil
	end
}