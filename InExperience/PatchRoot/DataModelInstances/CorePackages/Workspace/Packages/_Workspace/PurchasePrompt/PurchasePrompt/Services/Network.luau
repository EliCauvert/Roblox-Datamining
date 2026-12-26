-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 15.3ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local InsertService = game:GetService("InsertService")
local Players = game:GetService("Players")
local CreatorStoreService = game:GetService("CreatorStoreService")
local UrlBuilder = require(Parent.PurchasePromptDeps).UrlBuilder.UrlBuilder
local PromiseModule = require(PurchasePrompt.Promise)
local _ = require(PurchasePrompt.types)
local DebugLogModule = require(PurchasePrompt.Utils.debugLog)
local SerializeTableModule = require(PurchasePrompt.Utils.serializeTable)
local IsGenericChallengeResponseModule = require(PurchasePrompt.Utils.isGenericChallengeResponse)
local IsGetPassOwnershipApiEnabledModule = require(PurchasePrompt.Utils.isGetPassOwnershipApiEnabled)
local EnablePlayerOwnsBundleApiEngineFeature = game:GetEngineFeature("EnablePlayerOwnsBundleApi")
local EnableDevSubscriptionPurchaseWithRobuxEngineFeature = game:GetEngineFeature("EnableDevSubscriptionPurchaseWithRobux")
local GetFFlagEnablePromptPurchaseRequestedV2Module = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2)
local GetFFlagEnablePromptPurchaseRequestedV2Take2Module = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2Take2)
local GetFFlagEnableCreatorStorePurchasingCutoverModule = require(PurchasePrompt.Flags.GetFFlagEnableCreatorStorePurchasingCutover)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsellModule = require(PurchasePrompt.Flags.FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsell)
local FFlagEnableRequestLocationTypeForSduiPurchaseModule = require(PurchasePrompt.Flags.FFlagEnableRequestLocationTypeForSduiPurchase)
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagUseGetGamePassOwnershipApi = SharedFlagsModule.FFlagUseGetGamePassOwnershipApi
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = SharedFlagsModule.FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = SharedFlagsModule.EngineFeatureEnablePurchasePayload
local FFlagEnableMarketplacePurchaseDeepLinkAttribution = SharedFlagsModule.FFlagEnableMarketplacePurchaseDeepLinkAttribution
local FFlagRefreshPriceOnRetryAfterUpsellModule = require(PurchasePrompt.Flags.FFlagRefreshPriceOnRetryAfterUpsell)
local FFlagPurchasePromptFetchCartPricingForLooks = SharedFlagsModule.FFlagPurchasePromptFetchCartPricingForLooks
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlagsModule.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagPurchasePromptHandleEngineGcsChallengesModule = require(PurchasePrompt.Flags.FFlagPurchasePromptHandleEngineGcsChallenges)
local WithEngineGcsChallengeHandlingModule = if FFlagPurchasePromptHandleEngineGcsChallengesModule then require(PurchasePrompt.Utils.withEngineGcsChallengeHandling) else nil
local Replaced = string.gsub(string.gsub(game:GetService("ContentProvider").BaseUrl:lower(), "/m.", "/www."), "http:", "https:")
local _ = string.gsub(Replaced, "https://www", "https://api")
local Replaced1 = string.gsub(Replaced, "https://www", "https://apis")
local Replaced2 = string.gsub(Replaced, "https://www", "https://games")
local Replaced3 = string.gsub(Replaced, "https://www", "https://abtesting")
local Replaced4 = string.gsub(Replaced, "https://www.", "https://catalog.")
local Replaced5 = string.gsub(Replaced, "https://www.", "https://economy.")
local Replaced6 = string.gsub(Replaced, "https://www", "https://users")

local function request(Options, Callback1, Callback)
	-- upvalues: DebugLogModule (copy), SerializeTableModule (copy), HttpService (copy)
	DebugLogModule(function(): string
		-- upvalues: Options (copy), SerializeTableModule (upval)
		return "Request " .. Options.Url .. "\n" .. SerializeTableModule(Options)
	end)
	
	return HttpService:RequestInternal(Options):Start(function(p1, p2)
		-- upvalues: DebugLogModule (upval), Options (copy), SerializeTableModule (upval), HttpService (upval), Callback1 (copy), Callback (copy)
		DebugLogModule(function(): string
			-- upvalues: Options (upval), SerializeTableModule (upval), p2 (copy)
			return "Response " .. Options.Url .. "\n" .. SerializeTableModule(p2)
		end)
		
		if not p1 then
			Callback((tostring(p2.StatusMessage)))
			
			return
		end
		local Success, Result = pcall(HttpService.JSONDecode, HttpService, p2.Body)
		
		if Success then
			Callback1(Result)
		else
			Callback("Could not parse JSON.")
		end
	end)
end

local function getABTestGroup(SubjectTargetId, ExperimentName)
	-- upvalues: PromiseModule (copy), request (copy), Replaced3 (copy), HttpService (copy)
	local Input = {
		{
			SubjectType = 1,
			ExperimentName = ExperimentName,
			SubjectTargetId = SubjectTargetId
		}
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Replaced3 (upval), HttpService (upval), Input (copy)
		return request({
			Method = "POST",
			Url = Replaced3 .. "v1/get-enrollments",
			Body = HttpService:JSONEncode(Input),
			Headers = {
				["Content-Type"] = "application/json",
				Accept = "application/json"
			}
		}, p1, p2)
	end)
end

local function getProductInfo(AssetId, InfoType)
	-- upvalues: MarketplaceService (copy)
	return MarketplaceService:GetProductInfoAsync(AssetId, InfoType)
end

local function getSubscriptionProductInfo(SubscriptionId)
	-- upvalues: MarketplaceService (copy)
	return MarketplaceService:GetSubscriptionProductInfoAsync(SubscriptionId)
end

local function getPlayerOwns(Player, GamePassId, InfoType)
	-- upvalues: MarketplaceService (copy), EnablePlayerOwnsBundleApiEngineFeature (copy), FFlagUseGetGamePassOwnershipApi (copy), IsGetPassOwnershipApiEnabledModule (copy)
	if InfoType == Enum.InfoType.Asset then
		return MarketplaceService:PlayerOwnsAssetAsync(Player, GamePassId)
	end
	if EnablePlayerOwnsBundleApiEngineFeature and InfoType == Enum.InfoType.Bundle then
		return MarketplaceService:PlayerOwnsBundleAsync(Player, GamePassId)
	end
	if InfoType == Enum.InfoType.GamePass then
		if FFlagUseGetGamePassOwnershipApi then
			local Success, Result = pcall(function()
				-- upvalues: MarketplaceService (upval), Player (copy), GamePassId (copy)
				return MarketplaceService:GetPassOwnershipAsync(Player, GamePassId)
			end)
			
			if Success then
				return typeof(Result) == "table" and Result.Owned == true
			end
			if IsGetPassOwnershipApiEnabledModule() then
				error(Result, 0)
			end
		end
		return MarketplaceService:UserOwnsGamePassAsync(Player.UserId, GamePassId)
	elseif InfoType == Enum.InfoType.Subscription then
		return MarketplaceService:IsPlayerSubscribed(Player, GamePassId)
	else
		return false
	end
end

local function performPurchase(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, TimedOptionsDays, PurchasePayload, PurchaseOptions)
	-- upvalues: FFlagEnableMarketplacePurchaseDeepLinkAttribution (copy), FFlagPurchasePromptHandleEngineGcsChallengesModule (copy), GetFFlagEnablePromptPurchaseRequestedV2Module (copy), GetFFlagEnablePromptPurchaseRequestedV2Take2Module (copy), FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (copy), MarketplaceService (copy), EngineFeatureEnablePurchasePayload (copy), IsGenericChallengeResponseModule (copy)
	local PurchaseOptions1 = if FFlagEnableMarketplacePurchaseDeepLinkAttribution or FFlagPurchasePromptHandleEngineGcsChallengesModule then PurchaseOptions else nil
	local Success, Result = pcall(function()
		-- upvalues: GetFFlagEnablePromptPurchaseRequestedV2Module (upval), GetFFlagEnablePromptPurchaseRequestedV2Take2Module (upval), FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (upval), MarketplaceService (upval), InfoType (copy), ProductId (copy), ExpectedPrice (copy), RequestId (copy), IsRobloxPurchase (copy), CollectibleItemId (copy), CollectibleProductId (copy), IdempotencyKey (copy), PurchaseAuthToken (copy), TimedOptionsDays (copy), EngineFeatureEnablePurchasePayload (upval), PurchasePayload (copy), PurchaseOptions (copy), PurchaseOptions1 (copy)
		if not GetFFlagEnablePromptPurchaseRequestedV2Module() and not GetFFlagEnablePromptPurchaseRequestedV2Take2Module() then
			return MarketplaceService:PerformPurchase(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey)
		elseif FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
			return MarketplaceService:PerformPurchase(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, TimedOptionsDays, if EngineFeatureEnablePurchasePayload then PurchasePayload else nil, PurchaseOptions)
		elseif EngineFeatureEnablePurchasePayload then
			return MarketplaceService:PerformPurchase(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, nil, PurchasePayload, PurchaseOptions1)
		else
			return MarketplaceService:PerformPurchase(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, nil, nil, PurchaseOptions1)
		end
	end)
	
	if Success then
		return Result
	elseif IsGenericChallengeResponseModule(Result) then
		return Result
	else
		error((tostring(Result)))
	end
end

local function performPurchaseV2(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, CollectibleItemInstanceId, PurchaseOptions)
	-- upvalues: MarketplaceService (copy), IsGenericChallengeResponseModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: CollectibleItemId (copy), CollectibleProductId (copy), IdempotencyKey (copy), PurchaseAuthToken (copy), CollectibleItemInstanceId (copy), PurchaseOptions (copy), MarketplaceService (upval), InfoType (copy), ProductId (copy), ExpectedPrice (copy), RequestId (copy), IsRobloxPurchase (copy)
		return MarketplaceService:PerformPurchaseV2(InfoType, ProductId, ExpectedPrice, RequestId, IsRobloxPurchase, {
			CollectibleItemId = CollectibleItemId,
			CollectibleProductId = CollectibleProductId,
			IdempotencyKey = IdempotencyKey,
			PurchaseAuthToken = PurchaseAuthToken,
			CollectibleItemInstanceId = CollectibleItemInstanceId,
			PurchaseOptions = PurchaseOptions
		})
	end)
	
	if Success then
		return Result
	elseif IsGenericChallengeResponseModule(Result) then
		return Result
	else
		error((tostring(Result)))
	end
end

local function performPurchaseWithGcs(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12)
	-- upvalues: WithEngineGcsChallengeHandlingModule (copy), performPurchase (copy)
	return WithEngineGcsChallengeHandlingModule(p12, function(p13)
		-- upvalues: performPurchase (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy), p7 (copy), p8 (copy), p9 (copy), p10 (copy), p11 (copy)
		return performPurchase(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p13)
	end)
end

local function performPurchaseV2WithGcs(p1, p2, p3, p4, p5, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, CollectibleItemInstanceId, p6)
	-- upvalues: WithEngineGcsChallengeHandlingModule (copy), performPurchaseV2 (copy)
	return WithEngineGcsChallengeHandlingModule(p6, function(PurchaseOptions)
		-- upvalues: performPurchaseV2 (upval), p1 (copy), p2 (copy), p3 (copy), p4 (copy), p5 (copy), CollectibleItemId (copy), CollectibleProductId (copy), IdempotencyKey (copy), PurchaseAuthToken (copy), CollectibleItemInstanceId (copy)
		return performPurchaseV2(p1, p2, p3, p4, p5, CollectibleItemId, CollectibleProductId, IdempotencyKey, PurchaseAuthToken, CollectibleItemInstanceId, PurchaseOptions)
	end)
end

local function performCreatorStorePurchase(ProductTargetId, AssetType)
	-- upvalues: CreatorStoreService (copy), IsGenericChallengeResponseModule (copy)
	local Success, Result = pcall(function()
		-- upvalues: CreatorStoreService (upval), ProductTargetId (copy), AssetType (copy)
		return CreatorStoreService:PerformCreatorStorePurchase(ProductTargetId, AssetType)
	end)
	
	if Success then
		return Result
	elseif IsGenericChallengeResponseModule(Result) then
		return Result
	else
		error((tostring(Result)))
	end
end

local function getAssetInfo(AssetId)
	-- upvalues: CreatorStoreService (copy)
	return CreatorStoreService:GetAssetInfoAsync(AssetId)
end

local function getCreatorStoreProductInfo(ProductTargetId, AssetType)
	-- upvalues: CreatorStoreService (copy)
	return CreatorStoreService:GetCreatorStoreProductInfoAsync(ProductTargetId, AssetType)
end

local function loadAssetForEquip(AssetId)
	-- upvalues: InsertService (copy)
	return InsertService:LoadAsset(AssetId)
end

local function getAccountInfo()
	-- upvalues: PromiseModule (copy), request (copy), Replaced6 (copy)
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Replaced6 (upval)
		request({
			Method = "GET",
			Url = Replaced6 .. "v1/users/authenticated/app-launch-info"
		}, p1, p2)
	end)
end

local function getBalanceInfo()
	-- upvalues: PromiseModule (copy), request (copy), Replaced5 (copy)
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Replaced5 (upval)
		request({ Method = "GET", Url = Replaced5 .. "v1/user/currency" }, p1, p2)
	end)
end

local function getBundleDetails(p1)
	-- upvalues: Replaced4 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = Replaced4 .. "v1/bundles/" .. tostring(p1) .. "/details"
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function getProductPurchasableDetails(p1)
	-- upvalues: Replaced5 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = Replaced5 .. "v1/products/" .. tostring(p1) .. "?showPurchasable=true"
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function getCatalogItemDetails(p1, p2)
	-- upvalues: Replaced4 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = string.format("%sv1/catalog/items/%d/details?itemType=%s", Replaced4, p1, p2)
	}
	
	return PromiseModule.new(function(p3, p4)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p3 (copy), p4 (copy)
			request(Data, p3, p4)
		end)
	end)
end

local function getResellers(p1, p2)
	-- upvalues: Replaced1 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = string.format("%smarketplace-sales/v1/item/%s/resellers?cursor=&limit=%d", Replaced1, p1, p2 or 10)
	}
	
	return PromiseModule.new(function(p3, p4)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p3 (copy), p4 (copy)
			request(Data, p3, p4)
		end)
	end)
end

local function postCartPricing(Input)
	-- upvalues: Replaced1 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = Replaced1 .. "marketplace-sales/v1/cart-pricing",
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(Callback, Callback1)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), Callback (copy), Callback1 (copy)
			request(Data, function(p1)
				-- upvalues: Callback (upval)
				Callback(p1)
			end, function(p1)
				-- upvalues: Callback1 (upval)
				Callback1(p1)
			end)
		end)
	end)
end

local function postInGameItemCartPricing(Input)
	-- upvalues: Replaced1 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = Replaced1 .. "checkout/v1/cart-pricing",
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Data (copy)
		request(Data, p1, p2)
	end)
end

local function getSubscriptionPurchaseInfo(SubscriptionId)
	-- upvalues: MarketplaceService (copy)
	return MarketplaceService:GetSubscriptionPurchaseInfoAsync(SubscriptionId)
end

local function performSubscriptionPurchase(SubscriptionId, PaymentProvider)
	-- upvalues: MarketplaceService (copy)
	return MarketplaceService:PerformSubscriptionPurchaseV2(SubscriptionId, PaymentProvider)
end

local function getPurchaseWarning(p1, p2, p3)
	-- upvalues: UrlBuilder (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = UrlBuilder.economy.purchaseWarning.getPurchaseWarning(p1, p2, not p3)
	}
	
	return PromiseModule.new(function(p4, p5)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p4 (copy), p5 (copy)
			request(Data, p4, p5)
		end)
	end)
end

local function postPurchaseWarningAcknowledge(Acknowledgement)
	-- upvalues: UrlBuilder (copy), HttpService (copy), PromiseModule (copy)
	local Data = {
		Method = "POST",
		Url = UrlBuilder.economy.purchaseWarning.ackPurchaseWarning(),
		Body = HttpService:JSONEncode({ acknowledgement = Acknowledgement }),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(_, _)
		-- upvalues: HttpService (upval), Data (copy)
		spawn(function()
			-- upvalues: HttpService (upval), Data (upval)
			return HttpService:RequestInternal(Data):Start(function(_, _) end)
		end)
	end)
end

local function checkUserPurchaseSettings()
	-- upvalues: UrlBuilder (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = UrlBuilder.economy.paymentsGateway.checkUserPurchaseSettings(),
		Body = HttpService:JSONEncode("{}"),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p1 (copy), p2 (copy)
			request(Data, p1, p2)
		end)
	end)
end

local function getVngShopUrl()
	-- upvalues: UrlBuilder (copy), PromiseModule (copy), request (copy)
	local Config = {
		Method = "GET",
		Url = UrlBuilder.economy.vngPayments.getVngShopUrl()
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Config (copy)
		spawn(function()
			-- upvalues: request (upval), Config (upval), p1 (copy), p2 (copy)
			request(Config, p1, p2)
		end)
	end)
end

local function performDevProductEdpPurchase(p1, Input)
	-- upvalues: FFlagEnableRequestLocationTypeForSduiPurchaseModule (copy), Replaced1 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local SdeveloperName = nil
	if FFlagEnableRequestLocationTypeForSduiPurchaseModule then
		local RequestLocationType = Input.requestLocationType
		SdeveloperName = if RequestLocationType == nil or RequestLocationType == "" then ("%sdeveloper-products/v1/developer-products/%i/purchase"):format(Replaced1, p1) else ("%sdeveloper-products/v1/developer-products/%i/purchase?requestLocationType=%s"):format(Replaced1, p1, RequestLocationType)
	else
		SdeveloperName = ("%sdeveloper-products/v1/developer-products/%i/purchase?requestLocationType=ExperienceDetailPage"):format(Replaced1, p1)
	end
	local Data = {
		Method = "POST",
		Url = SdeveloperName,
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function getExperienceProductInfo(p1)
	-- upvalues: Replaced2 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = ("%sv1/games/games-product-info?universeIds=%s"):format(Replaced2, p1)
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function getUniversePrivateServerSettings(p1)
	-- upvalues: Replaced1 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = ("%sprivate-servers-api/universe-private-server-settings?universeId=%d"):format(Replaced1, p1)
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function performExperiencePurchase(p1, Input)
	-- upvalues: Replaced5 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = ("%sv1/purchases/products/%s"):format(Replaced5, p1),
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function performVIPServerPurchase(p1, Input)
	-- upvalues: Replaced2 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = ("%sv1/games/vip-servers/%d"):format(Replaced2, p1),
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		request(Data, p2, p3)
	end)
end

local function patchVIPServer(PermissionsName, Input)
	-- upvalues: Replaced2 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "PATCH",
		Url = ("%sv1/vip-servers/%s"):format(Replaced2, PermissionsName),
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Data (copy)
		request(Data, p1, p2)
	end)
end

local function updateVIPServer(p1, p2)
	-- upvalues: patchVIPServer (copy)
	return patchVIPServer(`{p1}`, p2)
end

local function updateVIPServerPermissions(p1, p2)
	-- upvalues: patchVIPServer (copy)
	return patchVIPServer(`{p1}/permissions`, p2)
end

local function searchUsers(Input)
	-- upvalues: Replaced6 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = ("%sv1/users/search?keyword=%s&limit=10"):format(Replaced6, HttpService:UrlEncode(Input))
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Data (copy)
		request(Data, p1, p2)
	end)
end

local function performLookPurchase(p1, Input)
	-- upvalues: Replaced1 (copy), HttpService (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = ("%slook-api/v2/looks/%s/purchase"):format(Replaced1, p1),
		Body = HttpService:JSONEncode(Input),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function performLookPurchaseBulkPurchase(LookId, p1, LineItems)
	-- upvalues: Replaced1 (copy), HttpService (copy), Players (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "POST",
		Url = ("%scloud/v2/avatar-marketplace-orders?idempotencyKey.key=%s"):format(Replaced1, p1),
		Body = HttpService:JSONEncode({
			purchasingUser = `users/{Players.LocalPlayer.UserId}`,
			context = {
				productSurface = "MARKETPLACE_UA",
				lookId = LookId,
				lookContext = { lookIds = { LookId } }
			},
			fulfillmentGroups = { { strategy = "BEST_EFFORT", lineItems = LineItems } }
		}),
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		}
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

local function performDeveloperSubscriptionRobuxPurchase(SubscriptionId, PriceInRobux)
	-- upvalues: EnableDevSubscriptionPurchaseWithRobuxEngineFeature (copy), MarketplaceService (copy)
	if not EnableDevSubscriptionPurchaseWithRobuxEngineFeature then
		error("Developer subscription Robux purchase requires engine feature to be enabled")
		
		return
	end
	local Success, Result = pcall(function()
		-- upvalues: MarketplaceService (upval), SubscriptionId (copy), PriceInRobux (copy)
		MarketplaceService:PerformSubscriptionPurchaseWithRobuxAsync(SubscriptionId, PriceInRobux)
	end)
	
	if not Success then
		error(Result)
	end
end

local function getUnifiedPurchaseFlowUserEligibility()
	-- upvalues: Replaced1 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = ("%sroblox-subscriptions/v1/metadata"):format(Replaced1)
	}
	
	return PromiseModule.new(function(p1, p2)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p1 (copy), p2 (copy)
			request(Data, p1, p2)
		end)
	end)
end

local function GetLookDetailsV2ProductInfo(p1)
	-- upvalues: Replaced1 (copy), PromiseModule (copy), request (copy)
	local Data = {
		Method = "GET",
		Url = string.format("%slook-api/v2/looks/%s", Replaced1, p1)
	}
	
	return PromiseModule.new(function(p2, p3)
		-- upvalues: request (upval), Data (copy)
		spawn(function()
			-- upvalues: request (upval), Data (upval), p2 (copy), p3 (copy)
			request(Data, p2, p3)
		end)
	end)
end

return {
	new = function()
		-- upvalues: PromiseModule (copy), getABTestGroup (copy), getProductInfo (copy), getPlayerOwns (copy), FFlagPurchasePromptHandleEngineGcsChallengesModule (copy), performPurchaseWithGcs (copy), performPurchase (copy), performPurchaseV2WithGcs (copy), performPurchaseV2 (copy), GetFFlagEnableCreatorStorePurchasingCutoverModule (copy), performCreatorStorePurchase (copy), loadAssetForEquip (copy), getAccountInfo (copy), getAssetInfo (copy), getBalanceInfo (copy), getBundleDetails (copy), getProductPurchasableDetails (copy), FFlagRefreshPriceOnRetryAfterUpsellModule (copy), getCatalogItemDetails (copy), getResellers (copy), getCreatorStoreProductInfo (copy), getSubscriptionPurchaseInfo (copy), performSubscriptionPurchase (copy), getPurchaseWarning (copy), postPurchaseWarningAcknowledge (copy), checkUserPurchaseSettings (copy), getVngShopUrl (copy), performDevProductEdpPurchase (copy), getExperienceProductInfo (copy), performExperiencePurchase (copy), getUniversePrivateServerSettings (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy), performVIPServerPurchase (copy), updateVIPServer (copy), updateVIPServerPermissions (copy), searchUsers (copy), performLookPurchase (copy), getUnifiedPurchaseFlowUserEligibility (copy), FFlagPurchasePromptFetchCartPricingForLooks (copy), performLookPurchaseBulkPurchase (copy), FFlagEnableUnifiedPurchaseFlowForDevSubs (copy), performDeveloperSubscriptionRobuxPurchase (copy), getSubscriptionProductInfo (copy), FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsellModule (copy), GetLookDetailsV2ProductInfo (copy), postCartPricing (copy), postInGameItemCartPricing (copy)
		local Data = {
			getABTestGroup = PromiseModule.promisify(getABTestGroup),
			getProductInfo = PromiseModule.promisify(getProductInfo),
			getPlayerOwns = PromiseModule.promisify(getPlayerOwns),
			performPurchase = if FFlagPurchasePromptHandleEngineGcsChallengesModule then performPurchaseWithGcs else PromiseModule.promisify(performPurchase),
			performPurchaseV2 = if FFlagPurchasePromptHandleEngineGcsChallengesModule then performPurchaseV2WithGcs else PromiseModule.promisify(performPurchaseV2),
			performCreatorStorePurchase = if GetFFlagEnableCreatorStorePurchasingCutoverModule() then PromiseModule.promisify(performCreatorStorePurchase) else nil,
			loadAssetForEquip = PromiseModule.promisify(loadAssetForEquip),
			getAccountInfo = PromiseModule.promisify(getAccountInfo),
			getAssetInfo = if GetFFlagEnableCreatorStorePurchasingCutoverModule() then PromiseModule.promisify(getAssetInfo) else nil,
			getBalanceInfo = PromiseModule.promisify(getBalanceInfo),
			getBundleDetails = getBundleDetails,
			getProductPurchasableDetails = getProductPurchasableDetails,
			getCatalogItemDetails = if FFlagRefreshPriceOnRetryAfterUpsellModule then getCatalogItemDetails else nil,
			getResellers = if FFlagRefreshPriceOnRetryAfterUpsellModule then getResellers else nil,
			getCreatorStoreProductInfo = if GetFFlagEnableCreatorStorePurchasingCutoverModule() then PromiseModule.promisify(getCreatorStoreProductInfo) else nil,
			getSubscriptionPurchaseInfo = PromiseModule.promisify(getSubscriptionPurchaseInfo),
			performSubscriptionPurchase = PromiseModule.promisify(performSubscriptionPurchase),
			getPurchaseWarning = PromiseModule.promisify(getPurchaseWarning),
			postPurchaseWarningAcknowledge = PromiseModule.promisify(postPurchaseWarningAcknowledge),
			checkUserPurchaseSettings = PromiseModule.promisify(checkUserPurchaseSettings),
			getVngShopUrl = PromiseModule.promisify(getVngShopUrl),
			performDevProductEdpPurchase = PromiseModule.promisify(performDevProductEdpPurchase),
			getExperienceProductInfo = PromiseModule.promisify(getExperienceProductInfo),
			performExperiencePurchase = PromiseModule.promisify(performExperiencePurchase),
			getUniversePrivateServerSettings = PromiseModule.promisify(getUniversePrivateServerSettings),
			performVIPServerPurchase = if FFlagLuaAppsEnablePromptVIPServerPurchase then performVIPServerPurchase else nil,
			updateVIPServer = if FFlagLuaAppsEnablePromptVIPServerPurchase then updateVIPServer else nil,
			updateVIPServerPermissions = if FFlagLuaAppsEnablePromptVIPServerPurchase then updateVIPServerPermissions else nil,
			searchUsers = if FFlagLuaAppsEnablePromptVIPServerPurchase then searchUsers else nil,
			performLookPurchase = PromiseModule.promisify(performLookPurchase),
			getUnifiedPurchaseFlowUserEligibility = PromiseModule.promisify(getUnifiedPurchaseFlowUserEligibility),
			performLookPurchaseBulkPurchase = if FFlagPurchasePromptFetchCartPricingForLooks then PromiseModule.promisify(performLookPurchaseBulkPurchase) else nil,
			performDeveloperSubscriptionRobuxPurchase = if FFlagEnableUnifiedPurchaseFlowForDevSubs then PromiseModule.promisify(performDeveloperSubscriptionRobuxPurchase) else nil,
			getSubscriptionProductInfo = if FFlagEnableUnifiedPurchaseFlowForDevSubs then PromiseModule.promisify(getSubscriptionProductInfo) else nil,
			GetLookDetailsV2ProductInfo = if FFlagUnifiedPurchaseSupportRefetchingLooksAfterUpsellModule then PromiseModule.promisify(GetLookDetailsV2ProductInfo) else nil,
			postCartPricing = postCartPricing,
			postInGameItemCartPricing = postInGameItemCartPricing
		}
		setmetatable(Data, {
			__tostring = function(): string
				return "Service(Network)"
			end
		})
		
		return Data
	end
}