local ServerConfiguredEvents = script:FindFirstAncestor("ServerConfiguredEvents")
local Parent = ServerConfiguredEvents.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CustomAnalyticsEventAnalyticsModule = require(ServerConfiguredEvents.CustomAnalyticsEventAnalytics)
local SduiCustomImpressionsAnalyticsModule = require(ServerConfiguredEvents.SduiCustomImpressionsAnalytics)
local SendItemImpressionsModule = require(ServerConfiguredEvents.SendItemImpressions)
local Callback = FakeRuntimeHostsModule(AfterEach)

local function _(p1)
	return p1.recorded.telemetry[1].data.customFields
end

DescribeFunction("template-named events", function()
	-- upvalues: ItFunction (copy), Callback (copy), CustomAnalyticsEventAnalyticsModule (copy), ExpectFunction (copy), SduiCustomImpressionsAnalyticsModule (copy), SendItemImpressionsModule (copy)
	ItFunction("SHOULD send booleans of a custom analytics event as strings", function()
		-- upvalues: Callback (upval), CustomAnalyticsEventAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		CustomAnalyticsEventAnalyticsModule.logCustomAnalyticsEvent("MyEvent", "Games", { isActive = true, isHidden = false, name = "a", count = 2 })
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields).toEqual({
			isActive = "true",
			isHidden = "false",
			name = "a",
			count = 2
		})
	end)
	ItFunction("SHOULD send booleans of a custom impressions event as strings", function()
		-- upvalues: Callback (upval), SduiCustomImpressionsAnalyticsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		SduiCustomImpressionsAnalyticsModule.logCustomImpressions("MyImpressions", "Games", { isActive = true, isHidden = false, name = "a" })
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields).toEqual({ isActive = "true", isHidden = "false", name = "a" })
	end)
	ItFunction("SHOULD leave the collection analytics data alone WHEN a custom impressions event converts its booleans", function()
		-- upvalues: Callback (upval), SendItemImpressionsModule (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local config = {
			collectionId = 7,
			contentType = "Game",
			itemsPerRow = 1,
			collectionPosition = 1,
			totalNumberOfItems = 1,
			collectionComponentType = "Carousel",
			isPersonalized = true
		}
		SendItemImpressionsModule.sendFromServerDrivenUi({ 1 }, {
			{ id = "a", itemPosition = 1, itemComponentType = "Tile" }
		}, config, "Games", 7, "Game", 1, 1, nil, "MyImpressions")
		ExpectFunction(CallbackResult.recorded.telemetry[1].data.customFields.isPersonalized).toBe("true")
		ExpectFunction(config.isPersonalized).toBe(true)
	end)
end)