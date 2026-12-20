local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local IsEngineFeatureEnabledFunction = require(Parent.EngineSignals.engineMembers).isEngineFeatureEnabled
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local GetSquadsFacadeModule = require(Parent.Squads.getSquadsFacade)
local GetPlayButtonStateModule = require(script.Parent.getPlayButtonState)
local list = { "maxPlayers", "rootPlaceId" }
local config = {
	contentMaturity = function(p1, p2)
		-- upvalues: Parent (copy)
		local GetResult = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get().get(p2)
		local DataResult = if GetResult.status(p1) == "Ready" then GetResult.data(p1) else nil
		
		return if DataResult then DataResult.contentMaturity else nil
	end
}

local function _(p1, p2): boolean
	-- upvalues: config (copy)
	return config.playabilityStatus(p1, p2) == "ContextualPlayabilityAgeRecommendationParentalControls" and config.contentMaturity(p1, p2) == nil
end

local function isAgeRecommendationDue(p1, p2): boolean
	-- upvalues: Parent (copy)
	local GetResult = require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get()
	local StatusResult = GetResult.get(p2).status(p1)
	
	return StatusResult == "NotReady" or StatusResult ~= "Failed" and not GetResult.isFetched(p2)
end

function config.mustBuy(p1, p2): boolean
	-- upvalues: config (copy)
	local PlayabilityStatusResult = config.playabilityStatus(p1, p2)
	
	return PlayabilityStatusResult == "PurchaseRequired" or PlayabilityStatusResult == "FiatPurchaseRequired"
end

function config.fetch(p1)
	-- upvalues: Parent (copy), list (copy), IsEngineFeatureEnabledFunction (copy), config (copy)
	require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().getAndFetchFields(p1, list)
	
	if IsEngineFeatureEnabledFunction("VoiceChatSupported") then
		require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().getAndFetch(p1)
	end
	require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().getAndFetch(p1, nil, nil, function()
		-- upvalues: config (upval), p1 (copy), Parent (upval)
		if config.mustBuy(false, p1) then
			require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().getAndFetch(p1)
		end
		if config.playabilityStatus(false, p1) == "ContextualPlayabilityAgeRecommendationParentalControls" and config.contentMaturity(false, p1) == nil then
			require(Parent.Games.Generated.DataStores.AgeRecommendationDataStore).get().getAndFetch(p1)
		end
	end)
end

function config.playabilityStatus(p1, p2)
	-- upvalues: Parent (copy)
	local DataResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(p2).data(p1)
	
	return if DataResult then DataResult.playabilityStatus else nil
end

function config.playability(p1, p2)
	-- upvalues: Parent (copy)
	return require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(p2).data(p1)
end

function config.plusRequired(p1, p2): boolean
	-- upvalues: config (copy)
	return config.playabilityStatus(p1, p2) == "PlusSubscriptionRequired"
end

function config.state(p1, p2, p3)
	-- upvalues: GetRuntimeHostFunction (copy), GetSquadsFacadeModule (copy), Parent (copy), config (copy), IsEngineFeatureEnabledFunction (copy), isAgeRecommendationDue (copy), GetPlayButtonStateModule (copy)
	local RuntimeHost = GetRuntimeHostFunction()
	local SquadsFacadeModule = GetSquadsFacadeModule()
	local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().get(p2)
	local GetResult1 = require(Parent.Games.Generated.DataStores.GameInfoDataStore).get().get(p2)
	local MustBuyResult = config.mustBuy(p1, p2)
	local ProductInfo = if MustBuyResult then p3.productInfo or require(Parent.Games.Generated.DataStores.ProductInfoDataStore).get().get(p2) else p3.productInfo
	local IsNotReady: boolean = GetResult.status(p1) == "NotReady" or (GetResult1.status(p1) == "NotReady" or MustBuyResult and (ProductInfo == nil or ProductInfo.status(p1) == "NotReady"))
	local DataResult = GetResult1.data(p1)
	local IsNotReady1: boolean = IsEngineFeatureEnabledFunction("VoiceChatSupported") and require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().get(p2).status(p1) == "NotReady"
	local IsAgeRecommendationDue = config.playabilityStatus(p1, p2) == "ContextualPlayabilityAgeRecommendationParentalControls" and (config.contentMaturity(p1, p2) == nil and isAgeRecommendationDue(p1, p2))
	
	return GetPlayButtonStateModule({
		isLoading = IsNotReady or (IsNotReady1 or IsAgeRecommendationDue),
		isPreparingPurchase = p3.isPreparingPurchase,
		playability = if GetResult.status(p1) == "Ready" then GetResult.data(p1) else nil,
		productInfo = if ProductInfo then ProductInfo.data(p1) else nil,
		isPlayableWhenLoading = p3.isPlayableWhenLoading,
		disablePlayableWhenLoading = RuntimeHost.experiments.policy("DisablePlayableWhenLoading", p1) == true,
		shouldShowVpcPlayButtonUpsells = RuntimeHost.experiments.policy("shouldShowVpcPlayButtonUpsells", p1) == true,
		partySize = SquadsFacadeModule.getPartySize(p1),
		isInvitePending = SquadsFacadeModule.getIsInvitePending(p1),
		maxPlayers = if DataResult then DataResult.maxPlayers else nil,
		enableEarlyAccessState = p3.enableEarlyAccessState
	})
end

return table.freeze(config)