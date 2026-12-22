local Parent = script:FindFirstAncestor("AppSdui").Parent
local CreateTestDisplayStoreModule = require(Parent.Dev.AdaptivityDev.createTestDisplayStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local InstallAppSduiModule = require(script.Parent.installAppSdui)
local ItemImpressionsTelemetryModule = require(Parent.ServerConfiguredEvents.Generated.ItemImpressionsTelemetry)
local GetSduiAppFunctionsFunction = require(Parent.SduiBuilder.SduiEnvironment).getSduiAppFunctions
ItFunction("SHOULD send itemImpressions with the app's SDUI dependencies", function()
	-- upvalues: Parent (copy), Callback (copy), CreateTestDisplayStoreModule (copy), InstallAppSduiModule (copy), GetSduiAppFunctionsFunction (copy), ItemImpressionsTelemetryModule (copy), ExpectFunction (copy)
	local ReportServerConfiguredImpressionsModule: (any, any, any, any, any) -> () = require(Parent.ServerConfiguredEvents.reportServerConfiguredImpressions)
	local CallbackResult = Callback({
		createDisplayStore = function()
			-- upvalues: CreateTestDisplayStoreModule (upval)
			return CreateTestDisplayStoreModule()
		end
	})
	InstallAppSduiModule()
	ReportServerConfiguredImpressionsModule({
		appPage = "Home",
		dependencies = GetSduiAppFunctionsFunction().getDependencies("Home")
	}, { 1 }, {
		{
			id = "1",
			itemPosition = 1,
			itemComponentType = "GameTile"
		}
	}, {
		collectionId = 7,
		contentType = "Game",
		itemsPerRow = 1,
		collectionPosition = 1,
		totalNumberOfItems = 1,
		collectionComponentType = "CollectionCarousel"
	}, 1)
	local ItemImpressionsHasDatas = {}
	
	for _, value in CallbackResult.recorded.telemetry do
		if value.config.eventName == ItemImpressionsTelemetryModule.eventNames.itemImpressions then
			table.insert(ItemImpressionsHasDatas, (assert(value.data, "itemImpressions has data")))
		end
	end
	ExpectFunction(#ItemImpressionsHasDatas).toBe(1)
	local ItemImpressionsHasData = ItemImpressionsHasDatas[1]
	ExpectFunction(ItemImpressionsHasData.eventContext).toBe("Home")
	ExpectFunction(assert(ItemImpressionsHasData.customFields, "itemImpressions has customFields").itemIds).toBe("1")
end)