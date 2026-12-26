-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.5ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local _ = require(AvatarWorkshop.Utils.ExperienceAvatarSettings.ExperienceAvatarSettingsTypes)
local Map = {
	[Enum.GameAvatarType.R6] = Enum.HumanoidRigType.R6,
	[Enum.GameAvatarType.R15] = Enum.HumanoidRigType.R15
}
local T = {}

for i, Value in AvatarAssetTypeMappingsModule.assetTypeToAccessoryType do
	T[Value] = i
end
local List = {
	Enum.AvatarAssetType.Hat, Enum.AvatarAssetType.HairAccessory,
	Enum.AvatarAssetType.FaceAccessory, Enum.AvatarAssetType.NeckAccessory,
	Enum.AvatarAssetType.ShoulderAccessory, Enum.AvatarAssetType.FrontAccessory,
	Enum.AvatarAssetType.BackAccessory, Enum.AvatarAssetType.WaistAccessory
}
local List1 = {
	Enum.AvatarAssetType.TShirtAccessory, Enum.AvatarAssetType.ShirtAccessory,
	Enum.AvatarAssetType.PantsAccessory, Enum.AvatarAssetType.DressSkirtAccessory,
	Enum.AvatarAssetType.JacketAccessory, Enum.AvatarAssetType.SweaterAccessory,
	Enum.AvatarAssetType.LeftShoeAccessory,
	Enum.AvatarAssetType.RightShoeAccessory, Enum.AvatarAssetType.ShortsAccessory
}
local Map1 = {
	[Enum.AvatarAssetType.TShirtAccessory] = "Tops",
	[Enum.AvatarAssetType.ShirtAccessory] = "Tops",
	[Enum.AvatarAssetType.PantsAccessory] = "Bottoms",
	[Enum.AvatarAssetType.ShortsAccessory] = "Bottoms",
	[Enum.AvatarAssetType.DressSkirtAccessory] = "Bottoms",
	[Enum.AvatarAssetType.JacketAccessory] = "Outerwear",
	[Enum.AvatarAssetType.SweaterAccessory] = "Outerwear",
	[Enum.AvatarAssetType.LeftShoeAccessory] = "LeftShoes",
	[Enum.AvatarAssetType.RightShoeAccessory] = "RightShoes"
}
local Config = {
	Tops = 7,
	Bottoms = 6,
	Outerwear = 8,
	LeftShoes = 5,
	RightShoes = 5
}
local Methods = {
	[Enum.AvatarAssetType.Head] = function(p1, Head)
		p1.Head = Head
	end,
	[Enum.AvatarAssetType.Torso] = function(p1, Torso)
		p1.Torso = Torso
	end,
	[Enum.AvatarAssetType.LeftArm] = function(p1, LeftArm)
		p1.LeftArm = LeftArm
	end,
	[Enum.AvatarAssetType.RightArm] = function(p1, RightArm)
		p1.RightArm = RightArm
	end,
	[Enum.AvatarAssetType.LeftLeg] = function(p1, LeftLeg)
		p1.LeftLeg = LeftLeg
	end,
	[Enum.AvatarAssetType.RightLeg] = function(p1, RightLeg)
		p1.RightLeg = RightLeg
	end,
	[Enum.AvatarAssetType.Shirt] = function(p1, Shirt)
		p1.Shirt = Shirt
	end,
	[Enum.AvatarAssetType.Pants] = function(p1, Pants)
		p1.Pants = Pants
	end,
	[Enum.AvatarAssetType.TShirt] = function(p1, GraphicTShirt)
		p1.GraphicTShirt = GraphicTShirt
	end
}

local function applyDescriptionPropertyOverrides(HumanoidDescription, AssetOverrides) --[[ Line: 109 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Methods (copy)
	for i, AssetOverride in AssetOverrides do
		local Method: (any, any) -> () = Methods[i]
		
		if Method then
			Method(HumanoidDescription, AssetOverride)
		end
	end
end

local function clearAnimationPacks(HumanoidDescription) --[[ Line: 121 | Recovered 1 call inlined by the compiler ]]
	HumanoidDescription.RunAnimation = 0
	HumanoidDescription.WalkAnimation = 0
	HumanoidDescription.FallAnimation = 0
	HumanoidDescription.JumpAnimation = 0
	HumanoidDescription.IdleAnimation = 0
	HumanoidDescription.SwimAnimation = 0
	HumanoidDescription.ClimbAnimation = 0
end

local function applyAccessoryOverrides(Humanoid: Humanoid, AssetOverrides, IsRMatch)
	-- upvalues: T (copy), Map1 (copy), List (copy), AvatarAssetTypeMappingsModule (copy), List1 (copy), Config (copy)
	local List2 = {}
	local Flag = false
	
	for _, Accessory in Humanoid:GetAccessories(true) do
		local Entry = T[Accessory.AccessoryType]
		local IsRMatch1 = Entry ~= nil and (AssetOverrides[Entry] ~= nil and (IsRMatch or Map1[Entry] == nil))
		
		if Accessory.AssetId == 0 or IsRMatch1 then
			Flag = true
		else
			table.insert(List2, Accessory)
		end
	end
	for _, Value in List do
		local AssetOverride: number = AssetOverrides[Value]
		
		if AssetOverride and AssetOverride > 0 then
			Flag = true
			table.insert(List2, {
				IsLayered = false,
				AssetId = AssetOverride,
				AccessoryType = AvatarAssetTypeMappingsModule.assetTypeToAccessoryType[Value]
			})
		end
	end
	local T1 = {}
	
	for _, Value in if IsRMatch then List1 else {} do
		local AssetOverride: number = AssetOverrides[Value]
		local Entry = Map1[Value]
		
		if AssetOverride and AssetOverride > 0 and not T1[Entry] then
			Flag = true
			T1[Entry] = true
			table.insert(List2, {
				IsLayered = true,
				Puffiness = 1,
				AssetId = AssetOverride,
				AccessoryType = AvatarAssetTypeMappingsModule.assetTypeToAccessoryType[Value],
				Order = Config[Entry]
			})
		end
	end
	if Flag then
		Humanoid:SetAccessories(List2, true)
	end
end

local function clampScales(HumanoidDescription, ScaleLimits)
	local function clamp(Value: number, BodyType): number --[[ Line: 192 | Recovered 5 calls inlined by the compiler ]]
		return (math.clamp(Value, BodyType.Min, BodyType.Max))
	end
	
	HumanoidDescription.HeightScale = clamp(HumanoidDescription.HeightScale, ScaleLimits.height)
	HumanoidDescription.WidthScale = clamp(HumanoidDescription.WidthScale, ScaleLimits.width)
	HumanoidDescription.HeadScale = clamp(HumanoidDescription.HeadScale, ScaleLimits.head)
	HumanoidDescription.BodyTypeScale = clamp(HumanoidDescription.BodyTypeScale, ScaleLimits.bodyType)
	HumanoidDescription.ProportionScale = clamp(HumanoidDescription.ProportionScale, ScaleLimits.proportion)
end

return function(p1)
	-- upvalues: Map (copy), Methods (copy), applyAccessoryOverrides (copy), clampScales (copy), applyDescriptionPropertyOverrides (copy), clearAnimationPacks (copy)
	local Entry = if p1.avatarType then Map[p1.avatarType] else nil
	local AnimationPacksMode = p1.animationPacksMode
	local IsAnimationPacksModeMatch: boolean = AnimationPacksMode ~= nil and (AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR15 or AnimationPacksMode == Enum.AvatarSettingsAnimationPacksMode.StandardR6)
	
	return function(p2)
		-- upvalues: Entry (copy), p1 (copy), Methods (upval), applyAccessoryOverrides (upval), clampScales (upval), IsAnimationPacksModeMatch (copy), applyDescriptionPropertyOverrides (upval), clearAnimationPacks (upval)
		local Entry1 = Entry or p2.rigType
		local HumanoidDescription = p2.humanoidDescription
		local IsEntryMatch = Entry1 == Enum.HumanoidRigType.R15
		applyDescriptionPropertyOverrides(HumanoidDescription, p1.assetOverrides)
		applyAccessoryOverrides(HumanoidDescription, p1.assetOverrides, IsEntryMatch)
		
		if p1.scaleLimits then
			clampScales(HumanoidDescription, p1.scaleLimits)
		end
		if IsEntryMatch and IsAnimationPacksModeMatch then
			clearAnimationPacks(HumanoidDescription)
		end
		return {
			humanoidDescription = HumanoidDescription,
			rigType = Entry1,
			gearId = p2.gearId
		}
	end
end