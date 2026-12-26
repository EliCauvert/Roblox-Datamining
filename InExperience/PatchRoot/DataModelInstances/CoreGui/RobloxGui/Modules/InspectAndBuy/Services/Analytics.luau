-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local CryoModule = require(CorePackages.Packages.Cryo)
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local Default = require(CorePackages.Workspace.Packages.LoggingProtocol).default
local EventStreamReporter = require(CorePackages.Workspace.Packages.TelemetryService).EventStreamReporter
local UnifiedEventLogEnums = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogEnums
local UnifiedLoggingSurface = require(CorePackages.Workspace.Packages.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local UnifiedEventLogConstants = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventLogConstants
local ItemTypeEnum = require(CorePackages.Workspace.Packages.AvatarExperienceModel).Enums.ItemTypeEnum
local TimedOptionByDays = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Constants.TIMED_OPTION_BY_DAYS
local AXUnifiedEventFilter = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).AXUnifiedEventFilter
local UnifiedEventCounterAggregator = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).UnifiedEventCounterAggregator
local FFlagAXUnifiedEventCounters = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads
local FFlagAXUnifiedEventJourneySession = require(CorePackages.Workspace.Packages.AvatarExperienceFlags).FFlagAXUnifiedEventJourneySession
local JourneySession = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Lib.JourneySession
local GetMarketplaceUnifiedItemTypeFunction = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedItemType
local GetMarketplaceUnifiedAssetTypeFunction = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedAssetType
local GetMarketplaceUnifiedBundleTypeFunction = require(CorePackages.Workspace.Packages.AvatarExperienceAnalytics).Utils.getMarketplaceUnifiedBundleType
local Module = {}
Module.__index = Module

function Module.__tostring(): string
	return "Service(Analytics)"
end

function Module.new(InspecteeUid, Ctx, Version)
	-- upvalues: Module (copy), EventStreamReporter (copy), Default (copy), Players (copy), UnifiedEventLogEnums (copy), FFlagAXUnifiedEventStrictPayloads (copy), GetMarketplaceUnifiedItemTypeFunction (copy), TimedOptionByDays (copy), ItemTypeEnum (copy), GetMarketplaceUnifiedAssetTypeFunction (copy), GetMarketplaceUnifiedBundleTypeFunction (copy), UserInputService (copy), HttpService (copy), RunService (copy), RbxAnalyticsService (copy)
	local T = {}
	setmetatable(T, Module)
	T.eventStream = EventStreamReporter.new(Default)
	T.pid = tostring(game.PlaceId)
	T.uid = tostring(Players.LocalPlayer.UserId)
	T.feature = "inspectAndBuy"
	T.inspecteeUid = InspecteeUid
	T.ctx = Ctx
	T.version = Version
	
	function T.reportOpenInspectMenu()
		-- upvalues: T (copy)
		T:report("inspectUser", {})
	end
	
	function T.reportTryOnButtonClicked(ItemType, ItemID)
		-- upvalues: T (copy)
		T:report("tryItem", { itemType = ItemType, itemID = ItemID })
	end
	
	function T.reportFavoriteItem(ItemType, ItemID, Favorite, Success, FailureReason, FavoriteCount)
		-- upvalues: T (copy)
		T:report("favoriteItem", {
			itemType = ItemType,
			itemID = ItemID,
			favorite = Favorite,
			success = Success,
			failureReason = FailureReason,
			favoriteCount = FavoriteCount
		})
	end
	
	function T.reportPurchaseAttempt(ItemType, ItemID)
		-- upvalues: T (copy)
		T:report("purchaseAttemptItem", { itemType = ItemType, itemID = ItemID })
	end
	
	function T.reportPurchaseAttemptUnifiedEvent(ItemType, ItemID, p1)
		-- upvalues: T (copy), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetMarketplaceUnifiedItemTypeFunction (upval), TimedOptionByDays (upval), ItemTypeEnum (upval), GetMarketplaceUnifiedAssetTypeFunction (upval), GetMarketplaceUnifiedBundleTypeFunction (upval)
		T:reportUnifiedEvent({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
			itemId = if FFlagAXUnifiedEventStrictPayloads and ItemID ~= nil then tostring(ItemID) else ItemID,
			itemType = if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedItemTypeFunction(ItemType) else ItemType,
			organicTimedOption = if p1.timedOptionDays == nil then nil else TimedOptionByDays[p1.timedOptionDays],
			assetType = if ItemType == ItemTypeEnum.Asset then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedAssetTypeFunction(p1.itemSubType) else p1.itemSubType else nil,
			bundleType = if ItemType == ItemTypeEnum.Bundle then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedBundleTypeFunction(p1.itemSubType) else p1.itemSubType else nil,
			organicItemPrice = p1.price or 0
		})
		T:report("purchaseAttemptItem", { itemType = ItemType, itemID = ItemID })
	end
	
	function T.reportPurchaseSuccessUnifiedEvent(ItemType, ItemID, p1)
		-- upvalues: T (copy), UnifiedEventLogEnums (upval), FFlagAXUnifiedEventStrictPayloads (upval), GetMarketplaceUnifiedItemTypeFunction (upval), TimedOptionByDays (upval), ItemTypeEnum (upval), GetMarketplaceUnifiedAssetTypeFunction (upval), GetMarketplaceUnifiedBundleTypeFunction (upval)
		T:reportUnifiedEvent({
			action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS,
			itemId = if FFlagAXUnifiedEventStrictPayloads and ItemID ~= nil then tostring(ItemID) else ItemID,
			itemType = if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedItemTypeFunction(ItemType) else ItemType,
			organicTimedOption = if p1.timedOptionDays == nil then nil else TimedOptionByDays[p1.timedOptionDays],
			assetType = if ItemType == ItemTypeEnum.Asset then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedAssetTypeFunction(p1.itemSubType) else p1.itemSubType else nil,
			bundleType = if ItemType == ItemTypeEnum.Bundle then if FFlagAXUnifiedEventStrictPayloads then GetMarketplaceUnifiedBundleTypeFunction(p1.itemSubType) else p1.itemSubType else nil,
			organicItemPrice = p1.price or 0
		})
		T:report("purchaseSuccessItem", { itemType = ItemType, itemID = ItemID })
	end
	
	function T.reportPurchaseSuccess(ItemType, ItemID)
		-- upvalues: T (copy)
		T:report("purchaseSuccessItem", { itemType = ItemType, itemID = ItemID })
	end
	
	function T.reportItemDetailPageOpened(ItemType, ItemID)
		-- upvalues: T (copy)
		T:report("itemDetailView", { itemType = ItemType, itemID = ItemID })
	end
	
	local function getPlatformString(): string
		-- upvalues: UserInputService (upval), HttpService (upval)
		local Platform = UserInputService:GetPlatform()
		local Amazon = "Unknown"
		
		if Platform == Enum.Platform.Windows then
			Amazon = "Windows"
			
			return Amazon
		end
		if Platform == Enum.Platform.OSX then
			Amazon = "OSX"
			
			return Amazon
		end
		if Platform == Enum.Platform.IOS then
			Amazon = "IOS"
			
			return Amazon
		end
		if Platform == Enum.Platform.Android then
			local UserAgent: string = HttpService:GetUserAgent()
			Amazon = if string.find(UserAgent, "AmazonAppStore") then "Amazon" else "Android"
			
			if string.find(UserAgent, "OculusQuest3Store") then
				Amazon = "Quest"
				
				return Amazon
			end
		else
			if Platform == Enum.Platform.XBoxOne or Platform == Enum.Platform.XBox360 then
				Amazon = "XBox"
				
				return Amazon
			end
			if Platform == Enum.Platform.UWP then
				Amazon = "UWP"
				
				return Amazon
			end
			if Platform == Enum.Platform.PS4 or Platform == Enum.Platform.PS3 or Platform == Enum.Platform.PS5 then
				Amazon = "PlayStation"
			end
		end
		return Amazon
	end
	
	T.platformStr = getPlatformString()
	
	function T.sendCounter(Text)
		-- upvalues: RunService (upval), T (copy), RbxAnalyticsService (upval)
		if not RunService:IsStudio() then
			RbxAnalyticsService:ReportCounter("inspectAndBuy" .. "_" .. T.platformStr .. "_" .. Text)
		end
	end
	
	return T
end

function Module:report(p1, p2)
	-- upvalues: CryoModule (copy)
	self.eventStream:sendTelemetryEvent(self.ctx, p1, (CryoModule.Dictionary.join({
		feature = "inspectAndBuy",
		event_sender_api = 2,
		pid = self.pid,
		uid = self.uid,
		inspecteeUid = self.inspecteeUid,
		inspectAndBuyVersion = self.version
	}, p2)))
end

function Module:reportUnifiedEvent(p1)
	-- upvalues: UnifiedLoggingSurface (copy), CryoModule (copy), FFlagAXUnifiedEventJourneySession (copy), JourneySession (copy), FFlagAXUnifiedEventCounters (copy), UnifiedEventCounterAggregator (copy), AXUnifiedEventFilter (copy), UnifiedEventLogConstants (copy)
	local JoinResult = CryoModule.Dictionary.join({
		surface = UnifiedLoggingSurface.IN_EXPERIENCE_INSPECT_BUY
	}, p1, if FFlagAXUnifiedEventJourneySession then { journeySessionId = JourneySession.get() } else {})
	
	if FFlagAXUnifiedEventCounters then
		UnifiedEventCounterAggregator.record(JoinResult, AXUnifiedEventFilter.filter(JoinResult, { skipReporting = true }))
	end
	self.eventStream:sendTelemetryEvent(self.ctx, UnifiedEventLogConstants.EVENT_NAME, JoinResult)
end

return Module