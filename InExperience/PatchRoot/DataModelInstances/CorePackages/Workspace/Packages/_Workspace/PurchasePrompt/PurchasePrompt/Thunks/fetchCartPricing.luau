-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local HttpService = game:GetService("HttpService")
local PromiseModule = require(PurchasePrompt.Promise)
local NetworkModule = require(PurchasePrompt.Services.Network)
local ThunkModule = require(PurchasePrompt.Thunk)
local PostCartPricingModule = require(PurchasePrompt.Network.postCartPricing)
local GetCartPricingRequestedItemsForCartPricingModule = require(PurchasePrompt.Utils.getCartPricingRequestedItemsForCartPricing)
local GetProductTypeFromRequestTypeModule = require(PurchasePrompt.Utils.getProductTypeFromRequestType)
local LogUnifiedPurchaseTelemetryCounterModule = require(PurchasePrompt.Utils.logUnifiedPurchaseTelemetryCounter)
local UnifiedPurchaseTelemetryModule = require(PurchasePrompt.Events.UnifiedPurchaseTelemetry)
local FFlagEnableFetchCartPricingDuringInExperience = require(PurchasePrompt.Parent.SharedFlags).FFlagEnableFetchCartPricingDuringInExperience
local DisableInExpMarketplaceOffersTemp = game:DefineFastFlag("DisableInExpMarketplaceOffersTemp", false)
local SetCartPricingFetchingModule = require(PurchasePrompt.Actions.SetCartPricingFetching)
local SetCartPricingResponseModule = require(PurchasePrompt.Actions.SetCartPricingResponse)
local SetCartPricingFetchFailedModule = require(PurchasePrompt.Actions.SetCartPricingFetchFailed)
local List = { NetworkModule }

local function resolveCollectibleItemId(State) --[[ Line: 36 | Recovered 2 calls inlined by the compiler ]]
	local ProductInfo = State.productInfo
	
	if ProductInfo == nil or type(ProductInfo.collectibleItemId) ~= "string" or ProductInfo.collectibleItemId == "" then
		local PromptRequest = State.promptRequest
		local CollectibleItemId = PromptRequest and PromptRequest.collectibleItemId
		
		return if type(CollectibleItemId) == "string" and CollectibleItemId ~= "" then CollectibleItemId else nil
	else
		return ProductInfo.collectibleItemId
	end
end

return function(p1, p2)
	-- upvalues: ThunkModule (copy), List (copy), NetworkModule (copy), FFlagEnableFetchCartPricingDuringInExperience (copy), GetCartPricingRequestedItemsForCartPricingModule (copy), PromiseModule (copy), GetProductTypeFromRequestTypeModule (copy), HttpService (copy), SetCartPricingFetchingModule (copy), PostCartPricingModule (copy), DisableInExpMarketplaceOffersTemp (copy), SetCartPricingFetchFailedModule (copy), SetCartPricingResponseModule (copy), LogUnifiedPurchaseTelemetryCounterModule (copy), UnifiedPurchaseTelemetryModule (copy), resolveCollectibleItemId (copy)
	return ThunkModule.new(script.Name, List, function(p3, p4)
		-- upvalues: NetworkModule (upval), FFlagEnableFetchCartPricingDuringInExperience (upval), GetCartPricingRequestedItemsForCartPricingModule (upval), p2 (copy), PromiseModule (upval), GetProductTypeFromRequestTypeModule (upval), HttpService (upval), SetCartPricingFetchingModule (upval), PostCartPricingModule (upval), p1 (copy), DisableInExpMarketplaceOffersTemp (upval), SetCartPricingFetchFailedModule (upval), SetCartPricingResponseModule (upval), LogUnifiedPurchaseTelemetryCounterModule (upval), UnifiedPurchaseTelemetryModule (upval), resolveCollectibleItemId (upval)
		local v1 = p4[NetworkModule]
		local State = p3:getState()
		
		if not FFlagEnableFetchCartPricingDuringInExperience then
			local PurchaseOptions = State.purchaseOptions
			
			if PurchaseOptions == nil or not PurchaseOptions.shouldFetchCartPricing then
				return nil
			end
		end
		local v2 = nil
		if FFlagEnableFetchCartPricingDuringInExperience then
			v2 = p2
			
			if not v2 then
				v2 = resolveCollectibleItemId(State)
			end
		else
			v2 = resolveCollectibleItemId(State)
		end
		local CartPricingRequestedItemsForCartPricingModule = GetCartPricingRequestedItemsForCartPricingModule(v2, State.productPayload, State.productInfo)
		
		if CartPricingRequestedItemsForCartPricingModule ~= nil and #CartPricingRequestedItemsForCartPricingModule ~= 0 then
			local PurchaseAnalyticsMetadata = State.purchaseAnalyticsMetadata
			local Surface = PurchaseAnalyticsMetadata and PurchaseAnalyticsMetadata.surface
			local ProductTypeFromRequestTypeModule = GetProductTypeFromRequestTypeModule(State.promptRequest.requestType)
			local Guid = HttpService:GenerateGUID(false)
			p3:dispatch(SetCartPricingFetchingModule(Guid))
			
			local function isCurrentRequest(): boolean --[[ Line: 92 | Recovered 1 call inlined by the compiler ]]
				-- upvalues: p3 (copy), Guid (copy)
				local CartPricing = p3:getState().cartPricing
				
				return CartPricing ~= nil and CartPricing.requestId == Guid
			end
			
			return PostCartPricingModule(v1, CartPricingRequestedItemsForCartPricingModule, p1, Surface, ProductTypeFromRequestTypeModule):andThen(function(Result)
				-- upvalues: DisableInExpMarketplaceOffersTemp (upval), p2 (upval), p3 (copy), SetCartPricingFetchFailedModule (upval), Guid (copy), SetCartPricingResponseModule (upval)
				if DisableInExpMarketplaceOffersTemp and p2 then
					p3:dispatch(SetCartPricingFetchFailedModule())
					
					return nil
				end
				local CartPricing = p3:getState().cartPricing
				
				if CartPricing == nil or CartPricing.requestId ~= Guid then
					return nil
				elseif Result == nil then
					p3:dispatch(SetCartPricingFetchFailedModule())
					
					return nil
				else
					p3:dispatch(SetCartPricingResponseModule(Result))
					
					return Result
				end
			end):catch(function()
				-- upvalues: LogUnifiedPurchaseTelemetryCounterModule (upval), UnifiedPurchaseTelemetryModule (upval), Surface (copy), ProductTypeFromRequestTypeModule (copy), p3 (copy), Guid (copy), SetCartPricingFetchFailedModule (upval), isCurrentRequest (copy)
				LogUnifiedPurchaseTelemetryCounterModule(UnifiedPurchaseTelemetryModule.UnifiedCartPricingHandlerErrorCounter, Surface, ProductTypeFromRequestTypeModule)
				
				if isCurrentRequest() then
					p3:dispatch(SetCartPricingFetchFailedModule())
				end
			end)
		elseif FFlagEnableFetchCartPricingDuringInExperience then
			return PromiseModule.resolve(nil)
		else
			return nil
		end
	end)
end