-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(Parent.DataHydration.DeveloperProduct)
local DeveloperSubscriptionModule = require(Parent.DataHydration.DeveloperSubscription)
local GamePassConfigModule = require(Parent.DataHydration.GamePassConfig)
local FFlagBuildExperienceMonetizationKindRegionalPricingModule = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationKindRegionalPricing)
local _ = require(script.Parent.MonetizationPageView)
local MapDeveloperProductsToMonetizationProductsModule = require(script.Parent.mapDeveloperProductsToMonetizationProducts)
local CurrencyType = DeveloperSubscriptionModule.CurrencyType
local ProductStatusType = DeveloperSubscriptionModule.ProductStatusType

local function identity(p1, p2): string
	return `{p1}:{p2}`
end

local function robuxPrice(p1, p2)
	return if p1 == nil then p2 else tostring(p1), p1 ~= nil
end

local function mapGamePasses(GamePasses, p1, List)
	-- upvalues: FFlagBuildExperienceMonetizationKindRegionalPricingModule (copy), GamePassConfigModule (copy)
	if GamePasses == nil then return end
	for _, GamePass in GamePasses.gamePasses do
		local Text = tostring(GamePass.gamePassId)
		local DefaultPriceInRobux = if GamePass.priceInformation == nil then nil else GamePass.priceInformation.defaultPriceInRobux
		local PriceUnavailable = p1.priceUnavailable
		table.insert(List, {
			productKind = "GamePass",
			canManage = false,
			id = Text,
			identity = `GamePass:{Text}`,
			name = GamePass.name or p1.gamePassType,
			price = if DefaultPriceInRobux == nil then PriceUnavailable else tostring(DefaultPriceInRobux),
			priceInRobux = DefaultPriceInRobux,
			showRobuxIcon = DefaultPriceInRobux ~= nil,
			isForSale = GamePass.isForSale == true,
			isManagedPricingEnabled = if FFlagBuildExperienceMonetizationKindRegionalPricingModule then GamePassConfigModule.isManagedPricingEnabled(GamePass) == true else nil,
			isArchived = GamePass.isArchived,
			kind = p1.gamePassType,
			saleStatus = if GamePass.isForSale == true then p1.onSale else p1.offSale,
			image = if GamePass.iconAssetId == nil then nil else `rbxassetid://{GamePass.iconAssetId}`,
			description = GamePass.description or ""
		})
	end
end

local function mapSubscriptions(Subscriptions, p2, List)
	-- upvalues: CurrencyType (copy), ProductStatusType (copy)
	if Subscriptions == nil then return end
	for _, DeveloperSubscription in Subscriptions.developerSubscriptions do
		local PriceInRobux = if DeveloperSubscription.currencyType == CurrencyType.Robux then DeveloperSubscription.priceInRobux else nil
		local PriceUnavailable = p2.priceUnavailable
		local PriceUnavailable1 = if PriceInRobux == nil then PriceUnavailable else tostring(PriceInRobux)
		local IsProductStatusTypeMatch = if DeveloperSubscription.productStatusType == nil then nil else DeveloperSubscription.productStatusType == ProductStatusType.Active
		table.insert(List, {
			productKind = "Subscription",
			canManage = false,
			id = DeveloperSubscription.id,
			identity = `Subscription:{DeveloperSubscription.id}`,
			name = DeveloperSubscription.name or p2.subscriptionType,
			price = PriceUnavailable1,
			priceInRobux = PriceInRobux,
			showRobuxIcon = PriceInRobux ~= nil,
			isForSale = IsProductStatusTypeMatch,
			isImmutable = DeveloperSubscription.productStatusType == ProductStatusType.ToBeActivated or DeveloperSubscription.productStatusType == ProductStatusType.ToBeDeactivated,
			kind = p2.subscriptionType,
			saleStatus = if IsProductStatusTypeMatch == nil then nil elseif IsProductStatusTypeMatch then p2.onSale else p2.offSale,
			image = if DeveloperSubscription.imageAssetId == nil then nil else `rbxassetid://{DeveloperSubscription.imageAssetId}`,
			description = DeveloperSubscription.description or ""
		})
	end
end

return function(p3, p4)
	-- upvalues: MapDeveloperProductsToMonetizationProductsModule (copy), mapGamePasses (copy), mapSubscriptions (copy)
	local MapDeveloperProductsToMonetizationProductsModuleResult = MapDeveloperProductsToMonetizationProductsModule(p3.developerProducts, {
		formatDefaultProductName = p4.formatDefaultProductName,
		priceUnavailable = p4.priceUnavailable,
		productType = p4.developerProductType,
		onSale = p4.onSale,
		offSale = p4.offSale
	})
	
	for _, Value in MapDeveloperProductsToMonetizationProductsModuleResult do
		Value.identity = `DeveloperProduct:{Value.id}`
		Value.productKind = "DeveloperProduct"
		Value.canManage = true
		Value.showRobuxIcon = Value.priceInRobux ~= nil
	end
	mapGamePasses(p3.gamePasses, p4, MapDeveloperProductsToMonetizationProductsModuleResult)
	mapSubscriptions(p3.subscriptions, p4, MapDeveloperProductsToMonetizationProductsModuleResult)
	
	return MapDeveloperProductsToMonetizationProductsModuleResult
end