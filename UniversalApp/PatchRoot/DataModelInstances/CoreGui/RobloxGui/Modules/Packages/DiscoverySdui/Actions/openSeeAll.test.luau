local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GamesPageInteractionTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GamesPageInteractionTelemetry)
local GetPlatformTargetModule = require(Parent.TelemetryFields.getPlatformTarget)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local Flags = require(Parent.Dev.HostDev.defaultHostFlags)()
Flags.FFlagSduiActionsUpdateFiresOwnTelemetry = true

local function _()
	-- upvalues: Callback (copy), Flags (copy)
	return Callback({ flags = Flags })
end

local SduiOpenSeeAllActionModule = require(DiscoverySdui.Generated.Actions.SduiOpenSeeAllAction)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), Flags (copy), FnResult (ref), Jest (copy)
	v1 = Callback({ flags = Flags })
	FnResult = Jest.fn()
end)

local function run(AppPage, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy), SduiOpenSeeAllActionModule (copy)
	SduiOpenSeeAllActionModule.handler({ actionType = "OpenSeeAll", actionParams = ActionParams }, {}, {
		appPage = AppPage,
		dependencies = {
			logger = { reportError = FnResult, reportCounter = Jest.fn() }
		}
	})
end

DescribeFunction("OpenSeeAll", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), v1 (ref), GamesPageInteractionTelemetryModule (copy), GetPlatformTargetModule (copy)
	ItFunction("SHOULD report InvalidActionParams and open nothing without actionParams", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run("Home", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", { name = "OpenSeeAll", message = "Missing actionParams" }, "Home")
		ExpectFunction(v1.recorded.navigations).toEqual({})
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD report InvalidActionParams and open nothing without a collectionId", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run("Home", { collectionPosition = "2" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenSeeAll",
			message = "Missing collectionId: nil",
			propName = "collectionId"
		}, "Home")
		ExpectFunction(v1.recorded.navigations).toEqual({})
		ExpectFunction(#v1.recorded.telemetry).toBe(0)
	end)
	ItFunction("SHOULD send gamesPageInteraction and open GamesList as a home sort with its sort index on Home", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), GamesPageInteractionTelemetryModule (upval), GetPlatformTargetModule (upval)
		run("Home", {
			collectionId = 4321,
			collectionPosition = "2",
			gameSetTargetId = 88
		})
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(GamesPageInteractionTelemetryModule.eventNames.gamesPageInteraction)
		ExpectFunction(v1.recorded.telemetry[1].data).toEqual({
			eventContext = "SeeAll",
			standardizedFields = {
				Enum.TelemetryStandardizedField.AddSessionInfo,
				Enum.TelemetryStandardizedField.AddOsInfo
			},
			customFields = {
				aType = "touch",
				aValue = "4321",
				gameSetTargetId = 88,
				pos = 2
			},
			legacyOverrideTargetForEventIngest = GetPlatformTargetModule()
		})
		ExpectFunction(v1.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "GamesList",
				routeParameters = {
					sortId = "4321",
					sortKind = "home",
					collectionId = "4321",
					sortPageId = "4321",
					sortName = "4321",
					pageContext = "Home",
					sortIndex = 2
				}
			}
		})
	end)
	ItFunction("SHOULD leave sortIndex unset and open a charts sort off Home", function()
		-- upvalues: run (upval), v1 (upval), ExpectFunction (upval)
		run("Games", { collectionId = "abc", collectionPosition = 1 })
		local RouteParameters = v1.recorded.navigations[1].routeParameters
		ExpectFunction(RouteParameters.sortKind).toBe("charts")
		ExpectFunction(RouteParameters.sortIndex).toBeNil()
		ExpectFunction(RouteParameters.pageContext).toBe("Games")
	end)
end)