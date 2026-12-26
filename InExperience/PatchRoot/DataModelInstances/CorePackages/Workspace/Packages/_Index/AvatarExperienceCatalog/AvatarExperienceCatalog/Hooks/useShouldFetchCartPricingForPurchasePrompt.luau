-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommonModule = require(Parent.AvatarExperienceCommon)
local AvatarExperienceNavigationModule = require(Parent.AvatarExperienceNavigation)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local ItemRestrictions = AvatarExperienceCommonModule.Enums.ItemRestrictions
local AvatarScreen = AvatarExperienceNavigationModule.Enums.AvatarScreen
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local UseHasAtLeastOneCatalogOfferModule = require(script.Parent.useHasAtLeastOneCatalogOffer)

local function isFree(p1): boolean --[[ Line: 54 | Recovered 1 call inlined by the compiler ]]
	local PriceInRobux: number = p1.priceInRobux
	
	return PriceInRobux == nil or PriceInRobux <= 0
end

local function isLimitedCollectible(p1): boolean --[[ Line: 59 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ItemRestrictions (copy)
	local ItemRestrictions1 = p1.itemRestrictions
	
	return ItemRestrictions1 ~= nil and (ItemRestrictions1[ItemRestrictions.Limited] == true or (ItemRestrictions1[ItemRestrictions.LimitedUnique] == true or ItemRestrictions1[ItemRestrictions.Collectible] == true))
end

return function(p1)
	-- upvalues: UseHasAtLeastOneCatalogOfferModule (copy), UseNavigationFunction (copy), AvatarExperienceFlagsModule (copy), ItemRestrictions (copy), AvatarScreen (copy), isFree (copy), isLimitedCollectible (copy)
	local UseHasAtLeastOneCatalogOfferModuleResult = UseHasAtLeastOneCatalogOfferModule()
	local UseNavigationResult = UseNavigationFunction()
	
	if p1 == nil then
		return false
	end
	if AvatarExperienceFlagsModule.FFlagPurchasePromptCartPricingSkipFreeItems then
		if isFree(p1) then
			return false
		end
	end
	if AvatarExperienceFlagsModule.FFlagPurchasePromptCartPricingSkipLimitedCollectibles then
		if isLimitedCollectible(p1) then
			return false
		end
	end
	return if UseNavigationResult and UseNavigationResult.state and (UseNavigationResult.state.routeName == AvatarScreen.TryOnItem or UseNavigationResult.state.params and UseNavigationResult.state.params.fromProfile) then true else not AvatarExperienceFlagsModule.FFlagPurchasePromptCartPricingRequireOffer or UseHasAtLeastOneCatalogOfferModuleResult
end