-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.6ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappingsModule = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local GetEquippedAssetIdsOfTypesModule = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local List = {
	Enum.AvatarAssetType.Head, Enum.AvatarAssetType.Face,
	Enum.AvatarAssetType.Torso, Enum.AvatarAssetType.LeftArm,
	Enum.AvatarAssetType.RightArm, Enum.AvatarAssetType.LeftLeg,
	Enum.AvatarAssetType.RightLeg, Enum.AvatarAssetType.Shirt,
	Enum.AvatarAssetType.Pants, Enum.AvatarAssetType.TShirt
}

for i in AvatarAssetTypeMappingsModule.assetTypeToAccessoryType do
	table.insert(List, i)
end
for i1 in AvatarAssetTypeMappingsModule.assetTypeToMakeupType do
	table.insert(List, i1)
end
local function getSignature(p1, p2, RigType): string
	-- upvalues: GetEquippedAssetIdsOfTypesModule (copy), List (copy)
	local HumanoidDescription = p1.humanoidDescription
	local List1 = {}
	
	if p2 == "full" then
		table.insert(List1, (tostring(p1.rigType)))
	end
	if p2 ~= "inPlace" then
		local EquippedAssetIdsOfTypesModule = GetEquippedAssetIdsOfTypesModule(p1, List)
		table.sort(EquippedAssetIdsOfTypesModule)
		table.insert(List1, table.concat(EquippedAssetIdsOfTypesModule, ","))
		local List2 = {}
		
		for _, AvatarEffectDescription in HumanoidDescription:GetChildren() do
			if AvatarEffectDescription:IsA("AvatarEffectDescription") and AvatarEffectDescription.EffectType == Enum.AvatarEffectType.Spawn then
				table.insert(List2, (tostring(AvatarEffectDescription.AssetId)))
			end
		end
		table.sort(List2)
		table.insert(List1, table.concat(List2, ","))
	end
	local IsNotRigTypeMatch = RigType ~= Enum.HumanoidRigType.R6
	table.insert(List1, table.concat({
		if IsNotRigTypeMatch then HumanoidDescription.HeightScale else 0,
		if IsNotRigTypeMatch then HumanoidDescription.WidthScale else 0,
		if IsNotRigTypeMatch then HumanoidDescription.HeadScale else 0,
		if IsNotRigTypeMatch then HumanoidDescription.BodyTypeScale else 0,
		if IsNotRigTypeMatch then HumanoidDescription.ProportionScale else 0,
		HumanoidDescription.RunAnimation, HumanoidDescription.WalkAnimation,
		HumanoidDescription.FallAnimation, HumanoidDescription.JumpAnimation,
		HumanoidDescription.IdleAnimation, HumanoidDescription.SwimAnimation,
		HumanoidDescription.ClimbAnimation, HumanoidDescription.MoodAnimation
	}, ","))
	
	return table.concat(List1, "|")
end

return function(p3, List, p4): boolean
	-- upvalues: getSignature (copy)
	local Data = {
		humanoidDescription = p3.humanoidDescription:Clone(),
		rigType = p3.rigType,
		gearId = p3.gearId
	}
	
	for _, Value in List do
		Data = Value(Data)
	end
	local p5 = p4 or "full"
	
	return getSignature(Data, p5, Data.rigType) ~= getSignature(p3, p5, Data.rigType)
end