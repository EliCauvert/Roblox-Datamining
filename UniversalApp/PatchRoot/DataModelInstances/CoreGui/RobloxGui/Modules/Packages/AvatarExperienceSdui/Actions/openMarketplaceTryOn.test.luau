local AvatarExperienceSdui = script:FindFirstAncestor("AvatarExperienceSdui")
local Parent = AvatarExperienceSdui.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local AppPageModule = require(Parent.Sessionization.AppPage)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiOpenMarketplaceTryOnActionModule = require(AvatarExperienceSdui.Generated.Actions.SduiOpenMarketplaceTryOnAction)
local AvatarMarketplaceTelemetryModule = require(AvatarExperienceSdui.Generated.AvatarMarketplaceTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil
local FnResult = nil

local function run(ActionParams, Campaign, AnalyticsData)
	-- upvalues: AppPageModule (copy), FnResult (ref), TelemetrySinkCheckModule (copy), SduiOpenMarketplaceTryOnActionModule (copy)
	local config = {
		appPage = Campaign or AppPageModule.Home,
		dependencies = { logger = { reportError = FnResult } }
	}
	local config1 = {
		actionType = "OpenMarketplaceTryOn",
		actionParams = ActionParams
	}
	local config2 = { analyticsData = AnalyticsData }
	TelemetrySinkCheckModule.markInput()
	SduiOpenMarketplaceTryOnActionModule.handler(config1, config2, config)
end

local function sent(MarketplaceOrganicFELog)
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, value in v1.recorded.telemetry do
		if value.config.eventName == MarketplaceOrganicFELog then
			table.insert(List, value.data)
		end
	end
	return List
end

local function dialogCalls()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(List, call)
		end
	end
	return List
end

local ActionParams = {
	itemId = "7",
	itemType = "Asset",
	itemSubTypeName = "Hat",
	itemPrice = 25
}
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)
DescribeFunction("OpenMarketplaceTryOn", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), sent (copy), AvatarMarketplaceTelemetryModule (copy), dialogCalls (copy), ActionParams (copy), AppPageModule (copy)
	ItFunction("SHOULD report a missing actionParams and send nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval), dialogCalls (upval)
		run(nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenMarketplaceTryOn",
			message = "Missing actionParams"
		}, "Home")
		ExpectFunction(#sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)).toBe(0)
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing itemId and an invalid itemType and open nothing", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run({ itemType = "Asset" })
		run({ itemId = "7", itemType = "Gear" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenMarketplaceTryOn",
			message = "Missing itemId: nil",
			propName = "itemId"
		}, "Home")
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenMarketplaceTryOn",
			message = "Invalid itemType: Gear",
			propName = "itemType"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing itemSubTypeName for an Asset or Bundle but not for a Look", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run({ itemId = "7", itemType = "Bundle", itemPrice = 1 })
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#dialogCalls()).toBe(0)
		run({ itemId = "7", itemType = "Look", itemPrice = 1 })
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(#dialogCalls()).toBe(1)
	end)
	ItFunction("SHOULD report a missing itemPrice and still send and open", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval), dialogCalls (upval)
		run({ itemId = "7", itemType = "Look" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenMarketplaceTryOn",
			message = "Missing itemPrice: nil",
			propName = "itemPrice"
		}, "Home")
		ExpectFunction(#sent(AvatarMarketplaceTelemetryModule.eventNames.unifiedEventLog)).toBe(1)
		ExpectFunction(#dialogCalls()).toBe(1)
	end)
	ItFunction("SHOULD send the organic click and the unified selection from Home with organic price", function()
		-- upvalues: run (upval), ActionParams (upval), AppPageModule (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval), ExpectFunction (upval)
		run(ActionParams, AppPageModule.Home)
		local SentResult = sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)
		ExpectFunction(#SentResult).toBe(1)
		ExpectFunction(SentResult[1].eventContext).toBe("HomeTryOnScreen")
		ExpectFunction(SentResult[1].customFields).toEqual({
			actionType = 9,
			group = "HomePageAvatarWidgetClick",
			surface = 0,
			item_id = "7",
			item_type = "Asset",
			event_sender_api = 2
		})
		local SentResult1 = sent(AvatarMarketplaceTelemetryModule.eventNames.unifiedEventLog)
		ExpectFunction(#SentResult1).toBe(1)
		ExpectFunction(SentResult1[1].customFields).toEqual({
			action = "ITEM_SELECTED",
			surface = "DISCOVERY_HOMEPAGE",
			itemId = "7",
			itemType = "ASSET",
			organicItemPrice = 25
		})
	end)
	ItFunction("SHOULD send the widget attribution as strings when the widget data is complete", function()
		-- upvalues: run (upval), ActionParams (upval), AppPageModule (upval), ExpectFunction (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval)
		run(ActionParams, AppPageModule.SearchPage, {
			widgetId = "w1",
			widgetType = "Avatars",
			widgetItemIds = 123,
			requestId = "r1"
		})
		ExpectFunction(sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)[1].eventContext).toBe("TryOnScreen")
		ExpectFunction(sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)[1].customFields.surface).toBe(7)
		ExpectFunction(sent(AvatarMarketplaceTelemetryModule.eventNames.unifiedEventLog)[1].customFields).toEqual({
			action = "ITEM_SELECTED",
			surface = "DISCOVERY_SEARCH_RESULTS",
			itemId = "7",
			itemType = "ASSET",
			widgetId = "w1",
			widgetType = "Avatars",
			widgetItemIds = "123",
			requestId = "r1",
			uiTreatmentType = "ITEM_GROUP",
			widgetItemPrice = 25
		})
	end)
	ItFunction("SHOULD send only the unified event, with the Campaign category, from Campaign", function()
		-- upvalues: run (upval), ActionParams (upval), AppPageModule (upval), ExpectFunction (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval)
		run(ActionParams, AppPageModule.Campaign)
		ExpectFunction(#sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)).toBe(0)
		local CustomFields = sent(AvatarMarketplaceTelemetryModule.eventNames.unifiedEventLog)[1].customFields
		ExpectFunction(CustomFields.surface).toBe("DISCOVERY_HOMEPAGE")
		ExpectFunction(CustomFields.category).toBe("CAMPAIGN")
	end)
	ItFunction("SHOULD report an unsupported page, send nothing and still open the try-on screen placeholder", function()
		-- upvalues: run (upval), ActionParams (upval), ExpectFunction (upval), FnResult (upval), sent (upval), AvatarMarketplaceTelemetryModule (upval), dialogCalls (upval)
		run(ActionParams, "Charts")
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenMarketplaceTryOn",
			message = "Unsupported appPage for OpenMarketplaceTryOn action: Charts"
		}, "Charts")
		ExpectFunction(#sent(AvatarMarketplaceTelemetryModule.eventNames.marketplaceOrganicFELog)).toBe(0)
		ExpectFunction(#sent(AvatarMarketplaceTelemetryModule.eventNames.unifiedEventLog)).toBe(0)
		local DialogCallsResult = dialogCalls()
		ExpectFunction(#DialogCallsResult).toBe(1)
		ExpectFunction(DialogCallsResult[1].arguments[1].routeParameters).toEqual({ surface = "AvatarExperienceWrapper" })
	end)
end)