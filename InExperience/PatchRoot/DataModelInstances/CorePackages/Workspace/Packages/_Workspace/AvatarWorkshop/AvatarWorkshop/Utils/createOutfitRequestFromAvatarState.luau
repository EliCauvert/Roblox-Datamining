-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.2ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)

local function toHex(HeadColor): string --[[ Line: 67 | Recovered 6 calls inlined by the compiler ]]
	return "#" .. string.upper(HeadColor:ToHex())
end

local function roundToEndpointIncrement(BodyTypeScale: number): number --[[ Line: 73 | Recovered 6 calls inlined by the compiler ]]
	return math.round(BodyTypeScale * 100) / 100
end

local function toVector(Position, Vector) --[[ Line: 77 | Recovered 3 calls inlined by the compiler ]]
	return if Position == nil or Position == Vector then nil else { X = Position.X, Y = Position.Y, Z = Position.Z }
end

local function addAsset(List, Id, Meta) --[[ Line: 84 | Recovered 2 calls inlined by the compiler ]]
	if Id ~= 0 then
		table.insert(List, { id = Id, meta = Meta })
	end
end

local function getDynamicHeadMeta(HumanoidDescription)
	local HeadShape = nil
	
	for _, BodyPartDescription in HumanoidDescription:GetChildren() do
		if BodyPartDescription:IsA("BodyPartDescription") and BodyPartDescription.BodyPart == Enum.BodyPart.Head and BodyPartDescription.HeadShape ~= "" and BodyPartDescription.HeadShape ~= "Default" then
			HeadShape = BodyPartDescription.HeadShape
		end
	end
	local Success, Result = pcall(function()
		-- upvalues: HumanoidDescription (copy)
		return HumanoidDescription.StaticFacialAnimation
	end)
	local IsResult = Success and Result == true or nil
	
	return if HeadShape == nil and IsResult == nil then nil else {
		version = 1,
		headShape = HeadShape,
		staticFacialAnimation = IsResult
	}
end

local function getAccessoryMeta(p1)
	-- upvalues: toVector (copy)
	local Position = p1.Position
	local Vector = toVector(Position, Vector3.new(0, 0, 0))
	local Rotation = p1.Rotation
	local Vector1 = toVector(Rotation, Vector3.new(0, 0, 0))
	local Scale = p1.Scale
	local Data = {
		version = 1,
		order = if p1.IsLayered then p1.Order else nil,
		puffiness = if p1.IsLayered then p1.Puffiness else nil,
		position = Vector,
		rotation = Vector1,
		scale = toVector(Scale, Vector3.new(1, 1, 1))
	}
	
	return if Data.order == nil and Data.puffiness == nil and Data.position == nil and Data.rotation == nil and Data.scale == nil then nil else Data
end

local function getAssets(p1)
	-- upvalues: getDynamicHeadMeta (copy), getAccessoryMeta (copy), addAsset (copy)
	local HumanoidDescription = p1.humanoidDescription
	local List = {}
	local Head = HumanoidDescription.Head
	local DynamicHeadMeta = getDynamicHeadMeta(HumanoidDescription)
	addAsset(List, Head, DynamicHeadMeta)
	for _, Id in {
		HumanoidDescription.Torso, HumanoidDescription.LeftArm,
		HumanoidDescription.RightArm, HumanoidDescription.LeftLeg,
		HumanoidDescription.RightLeg, HumanoidDescription.Face,
		HumanoidDescription.Shirt, HumanoidDescription.Pants,
		HumanoidDescription.GraphicTShirt, HumanoidDescription.IdleAnimation,
		HumanoidDescription.WalkAnimation, HumanoidDescription.RunAnimation,
		HumanoidDescription.JumpAnimation, HumanoidDescription.FallAnimation,
		HumanoidDescription.ClimbAnimation, HumanoidDescription.SwimAnimation,
		HumanoidDescription.MoodAnimation
	} do
		if Id ~= 0 then
			table.insert(List, { meta = nil, id = Id })
		end
	end
	for _, Accessory in HumanoidDescription:GetAccessories(true) do
		local AssetId = Accessory.AssetId
		local AccessoryMeta = getAccessoryMeta(Accessory)
		
		if AssetId ~= 0 then
			table.insert(List, { id = AssetId, meta = AccessoryMeta })
		end
	end
	for _, Child in HumanoidDescription:GetChildren() do
		if Child:IsA("MakeupDescription") then
			local AssetId = Child.AssetId
			local Data = { version = 1, order = Child.Order }
			addAsset(List, AssetId, Data)
		elseif Child:IsA("AvatarEffectDescription") then
			local AssetId = Child.AssetId
			
			if AssetId ~= 0 then
				table.insert(List, { meta = nil, id = AssetId })
			end
		end
	end
	local GearId = p1.gearId or 0
	
	if GearId ~= 0 then
		table.insert(List, { meta = nil, id = GearId })
	end
	return List
end

return function(p2, Name)
	-- upvalues: getAssets (copy), toHex (copy), roundToEndpointIncrement (copy)
	local HumanoidDescription = p2.humanoidDescription
	
	return {
		outfitDefinition = {
			updateOutfitModel = {
				name = Name,
				bodyColors = {
					headColor = toHex(HumanoidDescription.HeadColor),
					torsoColor = toHex(HumanoidDescription.TorsoColor),
					rightArmColor = toHex(HumanoidDescription.RightArmColor),
					leftArmColor = toHex(HumanoidDescription.LeftArmColor),
					rightLegColor = toHex(HumanoidDescription.RightLegColor),
					leftLegColor = toHex(HumanoidDescription.LeftLegColor)
				},
				assets = getAssets(p2),
				scale = {
					height = roundToEndpointIncrement(HumanoidDescription.HeightScale),
					width = roundToEndpointIncrement(HumanoidDescription.WidthScale),
					head = roundToEndpointIncrement(HumanoidDescription.HeadScale),
					depth = roundToEndpointIncrement(HumanoidDescription.DepthScale),
					proportion = roundToEndpointIncrement(HumanoidDescription.ProportionScale),
					bodyType = roundToEndpointIncrement(HumanoidDescription.BodyTypeScale)
				},
				playerAvatarType = if p2.rigType == Enum.HumanoidRigType.R6 then 1 else 3
			}
		}
	}
end