-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.9ms ]]

local Parent = script:FindFirstAncestor("OpenPurchasePrompt"):FindFirstAncestor("ServerDrivenUi").Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local SduiActionType = SduiCoreSystemModule.SduiActionType
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local CloseCentralOverlayFunction = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local PurchasePromptLiteModule = require(Parent.PurchasePromptLite)
local ProductPurchaseSurface = PurchasePromptLiteModule.Enums.ProductPurchaseSurface
local ProductKind = PurchasePromptLiteModule.Enums.ProductKind
local SduiReportGamePlayIntentFunction = require(Parent.SduiSharedContent).sduiReportGamePlayIntent
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagEnableSearchGameItemOwnershipUpdate = SharedFlagsModule.FFlagEnableSearchGameItemOwnershipUpdate
local FFlagAppIaHomeCampaignSubTab = SharedFlagsModule.FFlagAppIaHomeCampaignSubTab
local FFlagEnableCampaignGameItemPurchaseLocation = SharedFlagsModule.FFlagEnableCampaignGameItemPurchaseLocation
local FFlagEnableEdpPreviewPurchaseSurface = SharedFlagsModule.FFlagEnableEdpPreviewPurchaseSurface
local FFlagEnableExperienceStorePurchaseSurface = SharedFlagsModule.FFlagEnableExperienceStorePurchaseSurface
local FFlagEnableGameItemDetailsSdui = SharedFlagsModule.FFlagEnableGameItemDetailsSdui
local ExperienceService = game:GetService("ExperienceService")
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local EnableJoinAfterBuyFromEDP = game:DefineFastFlag("EnableJoinAfterBuyFromEDP", false)

local function mapPriceDiscountDetails(PriceDiscountDetails)
	if PriceDiscountDetails == nil or #PriceDiscountDetails == 0 then
		return nil
	end
	local List = {}
	
	for _, PriceDiscountDetail in PriceDiscountDetails do
		table.insert(List, {
			Type = PriceDiscountDetail.type,
			AmountInRobux = PriceDiscountDetail.amountInRobux,
			Percent = PriceDiscountDetail.percent
		})
	end
	return List
end

local function buildFetchProductInfo(p1, p2)
	-- upvalues: PromiseModule (copy), mapPriceDiscountDetails (copy)
	return if p1 == nil then nil else function()
		-- upvalues: PromiseModule (upval), p1 (copy), p2 (copy), mapPriceDiscountDetails (upval)
		return PromiseModule.resolve({
			ProductId = p1.productId,
			TargetId = p1.targetId,
			Name = p1.productName,
			Description = p1.description,
			PriceInRobux = p1.priceInRobux,
			IsForSale = p1.isForSale == nil or p1.isForSale,
			ProductType = p1.productType or p2,
			ImageUrl = p1.imageUrl,
			DisplayPrice = p1.displayPrice,
			IconImageAssetId = p1.iconImageAssetId,
			BasePriceInRobux = p1.basePriceInRobux,
			PriceDiscountDetails = mapPriceDiscountDetails(p1.priceDiscountDetails)
		})
	end
end

local function isExperienceStoreSurface(GameItemDetailsPage): boolean --[[ Line: 85 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: ProductPurchaseSurface (copy)
	return GameItemDetailsPage == ProductPurchaseSurface.EDP or GameItemDetailsPage == ProductPurchaseSurface.ExperienceStore
end

local function buildOnPurchaseSuccess(GameItemDetailsPage, Kind, Id, RootPlaceId)
	-- upvalues: ProductKind (copy), ProductPurchaseSurface (copy), FFlagEnableSearchGameItemOwnershipUpdate (copy), FFlagAppIaHomeCampaignSubTab (copy), FFlagEnableEdpPreviewPurchaseSurface (copy), FFlagEnableGameItemDetailsSdui (copy), DataHydrationModule (copy), Players (copy), isExperienceStoreSurface (copy)
	return if Id then if Kind == ProductKind.Gamepass and (isExperienceStoreSurface(GameItemDetailsPage) or GameItemDetailsPage == ProductPurchaseSurface.HomePageGameItemShop or FFlagEnableSearchGameItemOwnershipUpdate and GameItemDetailsPage == ProductPurchaseSurface.SearchPageGameItemShop or FFlagAppIaHomeCampaignSubTab and GameItemDetailsPage == ProductPurchaseSurface.CampaignPageGameItemShop or FFlagEnableEdpPreviewPurchaseSurface and GameItemDetailsPage == ProductPurchaseSurface.EDPPreview or FFlagEnableGameItemDetailsSdui and GameItemDetailsPage == ProductPurchaseSurface.GameItemDetailsPage) then function()
		-- upvalues: DataHydrationModule (upval), Id (copy)
		DataHydrationModule.Game.getGamePassStore(false).updateGamePassInfo(Id, { isOwned = true })
	end elseif Kind == ProductKind.DeveloperSubscription and (isExperienceStoreSurface(GameItemDetailsPage) or FFlagEnableGameItemDetailsSdui and GameItemDetailsPage == ProductPurchaseSurface.GameItemDetailsPage) then function()
		-- upvalues: DataHydrationModule (upval), Id (copy)
		DataHydrationModule.Game.getGameSubscriptionStore(false).updateGameSubscriptionInfo(Id, { isSubscribed = true })
	end elseif Kind == ProductKind.Product and RootPlaceId and (isExperienceStoreSurface(GameItemDetailsPage) or GameItemDetailsPage == ProductPurchaseSurface.HomePageGameItemShop or FFlagEnableSearchGameItemOwnershipUpdate and GameItemDetailsPage == ProductPurchaseSurface.SearchPageGameItemShop or FFlagAppIaHomeCampaignSubTab and GameItemDetailsPage == ProductPurchaseSurface.CampaignPageGameItemShop or FFlagEnableEdpPreviewPurchaseSurface and GameItemDetailsPage == ProductPurchaseSurface.EDPPreview or FFlagEnableGameItemDetailsSdui and GameItemDetailsPage == ProductPurchaseSurface.GameItemDetailsPage) then function()
		-- upvalues: Players (upval), DataHydrationModule (upval), RootPlaceId (copy)
		local LocalPlayer = Players.LocalPlayer
		local UserId = LocalPlayer and LocalPlayer.UserId
		
		if UserId ~= nil then
			DataHydrationModule.Game.getGameDeveloperProductStore(false).fetchStatuses(tostring(UserId), (tostring(RootPlaceId)))
		end
	end else nil else nil
end

local function buildOnPurchaseComplete(p1, PlaceId, p2)
	-- upvalues: EnableJoinAfterBuyFromEDP (copy), ProductPurchaseSurface (copy), ExperienceService (copy), CloseCentralOverlayFunction (copy), isExperienceStoreSurface (copy)
	return if EnableJoinAfterBuyFromEDP and (isExperienceStoreSurface(p1) and PlaceId) then function()
		-- upvalues: ExperienceService (upval), PlaceId (copy), p2 (copy), CloseCentralOverlayFunction (upval)
		ExperienceService:LaunchExperience({ placeId = tonumber(PlaceId) })
		p2(CloseCentralOverlayFunction())
	end else nil
end

local function buildOnLaunchAfterPurchase(SduiContext, AnalyticsContext, PlaceId)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), SduiCoreSystemModule (copy), SduiReportGamePlayIntentFunction (copy)
	return function()
		-- upvalues: SduiContext (copy), PlaceId (copy), SduiErrorType (upval), SduiActionType (upval), SduiCoreSystemModule (upval), AnalyticsContext (copy), SduiReportGamePlayIntentFunction (upval)
		local Logger = SduiContext.dependencies.logger
		
		if PlaceId == nil then
			Logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing rootPlaceId for launch-after-purchase play attribution",
				name = SduiActionType.OpenPurchasePrompt
			}, SduiContext.appPage)
			
			return
		end
		local UniverseId = SduiCoreSystemModule.findAnalyticsFieldInAncestors("universeId", AnalyticsContext)
		
		if UniverseId == nil or tostring(UniverseId) == "" then
			Logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing universeId for launch-after-purchase play attribution",
				name = SduiActionType.OpenPurchasePrompt
			}, SduiContext.appPage)
		else
			SduiReportGamePlayIntentFunction({
				actionType = "PlayAfterPurchase",
				sduiContext = SduiContext,
				analyticsContext = AnalyticsContext,
				universeId = tostring(UniverseId),
				placeId = PlaceId,
				rootPlaceId = PlaceId
			})
		end
	end
end

local function buildOnFlowComplete(p1)
	-- upvalues: CloseCentralOverlayFunction (copy)
	return function()
		-- upvalues: p1 (copy), CloseCentralOverlayFunction (upval)
		p1(CloseCentralOverlayFunction())
	end
end

local function normalizeProductPayload(ProductPayload, Kind)
	-- upvalues: ProductKind (copy)
	if (Kind == ProductKind.Gamepass or Kind == ProductKind.Product) and typeof(ProductPayload.id) == "string" then
		local Number: number? = tonumber(ProductPayload.id)
		
		if Number ~= nil then
			ProductPayload.id = Number
		end
	end
	if Kind == ProductKind.DeveloperSubscription then
		local ExpectedPrice = ProductPayload.expectedPrice
		
		if typeof(ExpectedPrice) == "string" then
			ExpectedPrice = tonumber(ExpectedPrice) or 0
			ProductPayload.expectedPrice = ExpectedPrice
		end
		if ProductPayload.isSubscriptionInRobux == nil then
			ProductPayload.isSubscriptionInRobux = typeof(ExpectedPrice) == "number" and ExpectedPrice > 0
		end
	end
end

local Map = {
	[ProductPurchaseSurface.HomePageGameItemShop] = "homePageGameItemShop",
	[ProductPurchaseSurface.SearchPageGameItemShop] = if FFlagEnableSearchGameItemOwnershipUpdate then "searchPageGameItemShop" else nil,
	[ProductPurchaseSurface.EDPPreview] = if FFlagEnableEdpPreviewPurchaseSurface then "experienceDetailPagePreview" else nil,
	[ProductPurchaseSurface.ExperienceStore] = if FFlagEnableExperienceStorePurchaseSurface then "experienceDetailPageStore" else nil,
	[ProductPurchaseSurface.CampaignPageGameItemShop] = if FFlagEnableCampaignGameItemPurchaseLocation then "campaignPageGameItemShop" else nil,
	[ProductPurchaseSurface.GameItemDetailsPage] = if FFlagEnableGameItemDetailsSdui then "gameItemDetailsPage" else nil
}

local function buildPurchasePayload(LocationType)
	-- upvalues: HttpService (copy)
	return HttpService:JSONEncode({
		surface = {
			scopeType = "lua",
			location = { locationType = LocationType }
		}
	})
end

return function(p1, AnalyticsContext, SduiContext)
	-- upvalues: SduiErrorType (copy), SduiActionType (copy), normalizeProductPayload (copy), Map (copy), buildPurchasePayload (copy), PurchasePromptLiteModule (copy), TimeToInteractiveTracker (copy), SetCentralOverlayFunction (copy), CentralOverlayType (copy), buildOnPurchaseSuccess (copy), PromiseModule (copy), mapPriceDiscountDetails (copy), CloseCentralOverlayFunction (copy), EnableJoinAfterBuyFromEDP (copy), ProductPurchaseSurface (copy), ExperienceService (copy), SduiCoreSystemModule (copy), SduiReportGamePlayIntentFunction (copy), isExperienceStoreSurface (copy)
	local Logger = SduiContext.dependencies.logger
	local AppPage = SduiContext.appPage
	local DispatchFunction: (any) -> () = SduiContext.dependencies.dispatch
	local ActionParams = p1 and p1.actionParams
	
	if ActionParams == nil then
		Logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing action params",
			name = SduiActionType.OpenPurchasePrompt
		}, AppPage)
		
		return
	end
	local ProductPayload = ActionParams.productPayload
	local DisplayInfo = ActionParams.displayInfo
	local PurchaseOptions = ActionParams.purchaseOptions
	local PurchaseAnalyticsMetadata = ActionParams.purchaseAnalyticsMetadata
	local RootPlaceId = ActionParams.rootPlaceId
	
	if ProductPayload == nil then
		Logger.reportError(SduiErrorType.InvalidActionParams, {
			message = "Missing productPayload",
			name = SduiActionType.OpenPurchasePrompt
		}, AppPage)
		
		return
	end
	local Kind = ProductPayload.kind
	local Id = ProductPayload.id or ProductPayload.subscriptionId
	normalizeProductPayload(ProductPayload, Kind)
	local Surface = PurchaseAnalyticsMetadata and PurchaseAnalyticsMetadata.surface
	
	if Surface ~= nil then
		local Entry = Map[Surface]
		
		if Entry ~= nil then
			ProductPayload.purchasePayload = buildPurchasePayload(Entry)
		end
	end
	if PurchaseOptions and PurchaseOptions.enablePreloadedPurchaseUi ~= nil then
		PurchaseOptions.enablePreloadedPurchaseUI = PurchaseOptions.enablePreloadedPurchaseUi
		PurchaseOptions.enablePreloadedPurchaseUi = nil
	end
	local TTIEventName = PurchasePromptLiteModule.getTTIEventName(Surface or "Unknown")
	TimeToInteractiveTracker.trackStart(TTIEventName)
	TimeToInteractiveTracker.updateMetadata(TTIEventName, { category = "unified_purchase_modal", page = Surface })
	DispatchFunction(SetCentralOverlayFunction(CentralOverlayType.UnifiedProductPurchaseModal, {
		productPayload = ProductPayload,
		purchaseCallbacks = {
			onPurchaseSuccess = buildOnPurchaseSuccess(Surface, Kind, Id, RootPlaceId),
			fetchProductInfo = if DisplayInfo == nil then nil else function()
				-- upvalues: PromiseModule (upval), DisplayInfo (copy), Kind (copy), mapPriceDiscountDetails (upval)
				return PromiseModule.resolve({
					ProductId = DisplayInfo.productId,
					TargetId = DisplayInfo.targetId,
					Name = DisplayInfo.productName,
					Description = DisplayInfo.description,
					PriceInRobux = DisplayInfo.priceInRobux,
					IsForSale = DisplayInfo.isForSale == nil or DisplayInfo.isForSale,
					ProductType = DisplayInfo.productType or Kind,
					ImageUrl = DisplayInfo.imageUrl,
					DisplayPrice = DisplayInfo.displayPrice,
					IconImageAssetId = DisplayInfo.iconImageAssetId,
					BasePriceInRobux = DisplayInfo.basePriceInRobux,
					PriceDiscountDetails = mapPriceDiscountDetails(DisplayInfo.priceDiscountDetails)
				})
			end,
			onFlowComplete = function()
				-- upvalues: DispatchFunction (copy), CloseCentralOverlayFunction (upval)
				DispatchFunction(CloseCentralOverlayFunction())
			end,
			onPurchaseComplete = if EnableJoinAfterBuyFromEDP and (isExperienceStoreSurface(Surface) and RootPlaceId) then function()
				-- upvalues: ExperienceService (upval), RootPlaceId (copy), DispatchFunction (copy), CloseCentralOverlayFunction (upval)
				ExperienceService:LaunchExperience({ placeId = tonumber(RootPlaceId) })
				DispatchFunction(CloseCentralOverlayFunction())
			end else nil,
			onLaunchAfterPurchase = function()
				-- upvalues: SduiContext (copy), RootPlaceId (copy), SduiErrorType (upval), SduiActionType (upval), SduiCoreSystemModule (upval), AnalyticsContext (copy), SduiReportGamePlayIntentFunction (upval)
				local Logger = SduiContext.dependencies.logger
				
				if RootPlaceId == nil then
					Logger.reportError(SduiErrorType.InvalidActionParams, {
						message = "Missing rootPlaceId for launch-after-purchase play attribution",
						name = SduiActionType.OpenPurchasePrompt
					}, SduiContext.appPage)
					
					return
				end
				local UniverseId = SduiCoreSystemModule.findAnalyticsFieldInAncestors("universeId", AnalyticsContext)
				
				if UniverseId == nil or tostring(UniverseId) == "" then
					Logger.reportError(SduiErrorType.InvalidActionParams, {
						message = "Missing universeId for launch-after-purchase play attribution",
						name = SduiActionType.OpenPurchasePrompt
					}, SduiContext.appPage)
				else
					SduiReportGamePlayIntentFunction({
						actionType = "PlayAfterPurchase",
						sduiContext = SduiContext,
						analyticsContext = AnalyticsContext,
						universeId = tostring(UniverseId),
						placeId = RootPlaceId,
						rootPlaceId = RootPlaceId
					})
				end
			end
		},
		purchaseAnalyticsMetadata = PurchaseAnalyticsMetadata,
		purchaseOptions = PurchaseOptions
	}))
end