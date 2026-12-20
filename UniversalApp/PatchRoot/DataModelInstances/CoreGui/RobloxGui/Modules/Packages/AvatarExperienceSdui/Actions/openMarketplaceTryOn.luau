local AvatarExperienceSdui = script:FindFirstAncestor("AvatarExperienceSdui")
local Parent = AvatarExperienceSdui.Parent
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType
local AvatarMarketplaceTelemetryModule = require(AvatarExperienceSdui.Generated.AvatarMarketplaceTelemetry)
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local config = { Asset = "ASSET", Bundle = "BUNDLE", Look = "LOOK" }

local function getPageLogging(AppPage)
	return if AppPage == "Home" then {
		organicContext = "HomeTryOnScreen",
		organicGroup = "HomePageAvatarWidgetClick",
		organicSurface = 0,
		unifiedSurface = "DISCOVERY_HOMEPAGE",
		category = nil,
		sendsOrganic = true
	} elseif AppPage == "SearchPage" then {
		organicContext = "TryOnScreen",
		organicGroup = "AvatarItemWidgetClick",
		organicSurface = 7,
		unifiedSurface = "DISCOVERY_SEARCH_RESULTS",
		category = nil,
		sendsOrganic = true
	} elseif AppPage == "Campaign" then {
		organicContext = "TryOnScreen",
		organicGroup = "AvatarItemWidgetClick",
		organicSurface = 6,
		unifiedSurface = "DISCOVERY_HOMEPAGE",
		category = "CAMPAIGN",
		sendsOrganic = false
	} else nil
end

local function _(p1, Message, PropName)
	-- upvalues: SduiErrorType (copy), SduiActionTypeModule (copy)
	p1.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
		name = SduiActionTypeModule.OpenMarketplaceTryOn,
		message = Message,
		propName = PropName
	}, p1.appPage)
end

local function sendSelection(ItemId, Item_type, Number, p1, p2)
	-- upvalues: AvatarMarketplaceTelemetryModule (copy), FindAnalyticsFieldInAncestorsModule (copy), config (copy)
	if p1.sendsOrganic then
		AvatarMarketplaceTelemetryModule.sendMarketplaceOrganicFELog(p1.organicContext, {
			actionType = 9,
			event_sender_api = 2,
			group = p1.organicGroup,
			surface = p1.organicSurface,
			item_id = ItemId,
			item_type = Item_type
		})
	end
	local WidgetId = FindAnalyticsFieldInAncestorsModule("widgetId", p2)
	local WidgetType = FindAnalyticsFieldInAncestorsModule("widgetType", p2)
	local WidgetItemIds = FindAnalyticsFieldInAncestorsModule("widgetItemIds", p2)
	local RequestId = FindAnalyticsFieldInAncestorsModule("requestId", p2)
	local HasRequestId: boolean = WidgetId ~= nil and (WidgetType ~= nil and (WidgetItemIds ~= nil and RequestId ~= nil))
	AvatarMarketplaceTelemetryModule.sendUnifiedEventLog({
		action = "ITEM_SELECTED",
		surface = p1.unifiedSurface,
		itemId = ItemId,
		itemType = config[Item_type],
		widgetId = if HasRequestId then tostring(WidgetId) else nil,
		widgetType = if HasRequestId then tostring(WidgetType) else nil,
		widgetItemIds = if HasRequestId then tostring(WidgetItemIds) else nil,
		requestId = if HasRequestId then tostring(RequestId) else nil,
		uiTreatmentType = if HasRequestId then "ITEM_GROUP" else nil,
		widgetItemPrice = if HasRequestId then Number else nil,
		organicItemPrice = if HasRequestId then nil else Number,
		category = p1.category
	})
end

return {
	handle = function(p1, p2, p3, _, _)
		-- upvalues: config (copy), SduiErrorType (copy), SduiActionTypeModule (copy), getPageLogging (copy), sendSelection (copy), RuntimeHostModule (copy)
		local ItemId = p1.itemId
		local Text = tostring(p1.itemType)
		
		if config[Text] == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = "itemType",
				name = SduiActionTypeModule.OpenMarketplaceTryOn,
				message = `Invalid itemType: {Text}`
			}, p3.appPage)
			
			return
		end
		local ItemSubTypeName = p1.itemSubTypeName
		
		if (Text == "Asset" or Text == "Bundle") and ItemSubTypeName == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing itemSubTypeName: nil",
				propName = "itemSubTypeName",
				name = SduiActionTypeModule.OpenMarketplaceTryOn
			}, p3.appPage)
			
			return
		end
		local Number: number? = tonumber(p1.itemPrice)
		
		if Number == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				message = "Missing itemPrice: nil",
				propName = "itemPrice",
				name = SduiActionTypeModule.OpenMarketplaceTryOn
			}, p3.appPage)
		end
		local PageLogging = getPageLogging(p3.appPage)
		
		if PageLogging == nil then
			p3.dependencies.logger.reportError(SduiErrorType.InvalidActionParams, {
				propName = nil,
				name = SduiActionTypeModule.OpenMarketplaceTryOn,
				message = `Unsupported appPage for OpenMarketplaceTryOn action: {p3.appPage}`
			}, p3.appPage)
		else
			sendSelection(ItemId, Text, Number, PageLogging, p2)
		end
		RuntimeHostModule.getRuntimeHost().showDialog({
			route = "PortPlaceholder",
			routeParameters = { surface = "AvatarExperienceWrapper" }
		})
	end
}