-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local _ = require(AvatarWorkshop.Stores.AvatarStateTypes)
local _ = require(AvatarWorkshop.Stores.Creators.createExperienceAvatarSupportStore)
local HumanoidDescriptionAssetsModule = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local _ = require(AvatarWorkshop.PreBuildFilters.PreBuildFilterTypes)

local function supportsStaticFacialAnimation()
	return game:GetEngineFeature("EnableFacsDisableOverride2")
end

local Set = {
	[Enum.AccessoryType.TShirt] = true,
	[Enum.AccessoryType.Shirt] = true,
	[Enum.AccessoryType.Pants] = true,
	[Enum.AccessoryType.Shorts] = true,
	[Enum.AccessoryType.DressSkirt] = true,
	[Enum.AccessoryType.Jacket] = true,
	[Enum.AccessoryType.Sweater] = true,
	[Enum.AccessoryType.LeftShoe] = true,
	[Enum.AccessoryType.RightShoe] = true
}

local function withoutAmbiguousHeads(List)
	if table.find(List, Enum.AvatarAssetType.DynamicHead) ~= nil then
		return List
	end
	local AvatarAssetTypes = {}
	
	for _, Value in List do
		if Value ~= Enum.AvatarAssetType.Head then
			table.insert(AvatarAssetTypes, Value)
		end
	end
	return AvatarAssetTypes
end

local function removeUnobserved(HumanoidDescription, p1)
	-- upvalues: HumanoidDescriptionAssetsModule (copy), withoutAmbiguousHeads (copy), Set (copy)
	if p1.unobservedAssetTypes and #p1.unobservedAssetTypes > 0 then
		HumanoidDescriptionAssetsModule.clearAssetTypes(HumanoidDescription, (withoutAmbiguousHeads(p1.unobservedAssetTypes)))
	end
	if p1.isLayeredClothingObserved == false then
		local List = {}
		
		for _, Value in HumanoidDescriptionAssetsModule.getAccessories(HumanoidDescription) do
			if not Value.IsLayered or not Set[Value.AccessoryType] then
				table.insert(List, Value)
			end
		end
		HumanoidDescription:SetAccessories(List, true)
	end
	if p1.isFacialAnimationObserved == false and game:GetEngineFeature("EnableFacsDisableOverride2") then
		HumanoidDescription.StaticFacialAnimation = true
	end
end

return function(p2)
	-- upvalues: removeUnobserved (copy)
	return function(p3)
		-- upvalues: p2 (copy), removeUnobserved (upval)
		if p2 then
			removeUnobserved(p3.humanoidDescription, p2)
		end
		return {
			humanoidDescription = p3.humanoidDescription,
			rigType = if p2 and p2.forcedRigType then p2.forcedRigType else p3.rigType,
			gearId = p3.gearId
		}
	end
end