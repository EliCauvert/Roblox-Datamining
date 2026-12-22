local SearchResults = script:FindFirstAncestor("SearchResults")
local Parent = SearchResults.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local TelemetrySinkCheckModule = require(Parent.Dev.HostDev.telemetrySinkCheck)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)
local PlayerTileClickTelemetryHandlerModule = require(SearchResults.Telemetry.playerTileClickTelemetryHandler)
local Callback = FakeRuntimeHostsModule(AfterEach)
local v1 = nil

local function run(ActionParams, AnalyticsData, p1)
	-- upvalues: TelemetrySinkCheckModule (copy), PlayerTileClickTelemetryHandlerModule (copy)
	local config = { appPage = "SearchPage" }
	local config1 = { actionType = "OpenProfile", actionParams = ActionParams }
	local config2 = {
		analyticsData = AnalyticsData,
		getCollectionData = if p1 then function()
			-- upvalues: p1 (copy)
			return p1
		end else nil
	}
	TelemetrySinkCheckModule.markInput()
	PlayerTileClickTelemetryHandlerModule(config1, config2, config)
end

BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy)
	v1 = Callback()
end)
DescribeFunction("PlayerTileClick", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), v1 (ref), SearchResultsTelemetryModule (copy)
	ItFunction("SHOULD send the click with the tile, session, collection and row fields", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), SearchResultsTelemetryModule (upval)
		run(nil, {
			profileType = "User",
			playerId = "77",
			tilePos = 5,
			userSearchSessionId = 1234,
			collectionId = 9,
			collectionPosition = 2
		}, { itemsPerRow = 2, startRowNumber = 3 })
		ExpectFunction(#v1.recorded.telemetry).toBe(1)
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(SearchResultsTelemetryModule.playerTileClickConfig().eventName)
		ExpectFunction(TelemetryEntry.data.eventContext).toBe("playerSearch")
		local CustomFields = TelemetryEntry.data.customFields
		ExpectFunction(CustomFields.playerId).toBe("77")
		ExpectFunction(CustomFields.tilePos).toBe(5)
		ExpectFunction(CustomFields.contentType).toBe("User")
		ExpectFunction(CustomFields.actionType).toBe("OpenProfile")
		ExpectFunction(CustomFields.pageContext).toBe("SearchPage")
		ExpectFunction(CustomFields.userSearchSessionId).toBe("1234")
		ExpectFunction(CustomFields.sortId).toBe("9")
		ExpectFunction(CustomFields.sortPosition).toBe(2)
		ExpectFunction(CustomFields.positionInRow).toBe(1)
		ExpectFunction(CustomFields.rowInSort).toBe(3)
		ExpectFunction(CustomFields.feedRowNumber).toBe(5)
		ExpectFunction((type(CustomFields.interactionUuid))).toBe("string")
	end)
	ItFunction("SHOULD read itemPosition when there is no tilePos and the action's own row fields first", function()
		-- upvalues: run (upval), v1 (upval), ExpectFunction (upval)
		run(nil, {
			playerId = "77",
			itemPosition = 4,
			feedRowNumber = 11,
			positionInRow = 2,
			rowInSort = 6,
			eventContext = "custom",
			pageContext = "OtherPage",
			contentType = "Friend"
		})
		local TelemetryEntry = v1.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.data.eventContext).toBe("custom")
		ExpectFunction(TelemetryEntry.data.customFields.tilePos).toBe(4)
		ExpectFunction(TelemetryEntry.data.customFields.feedRowNumber).toBe(11)
		ExpectFunction(TelemetryEntry.data.customFields.positionInRow).toBe(2)
		ExpectFunction(TelemetryEntry.data.customFields.rowInSort).toBe(6)
		ExpectFunction(TelemetryEntry.data.customFields.pageContext).toBe("OtherPage")
		ExpectFunction(TelemetryEntry.data.customFields.contentType).toBe("Friend")
	end)
	ItFunction("SHOULD send nothing without a player id or for another profile type", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval)
		run(nil, { tilePos = 1 })
		run(nil, { profileType = "Bot", playerId = "77" })
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
end)