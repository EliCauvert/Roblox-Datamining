local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GameDetailReferralTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.GameDetailReferralTelemetry)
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

local SduiOpenGameDetailsActionModule = require(DiscoverySdui.Generated.Actions.SduiOpenGameDetailsAction)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), Flags (copy), FnResult (ref), Jest (copy)
	v1 = Callback({ flags = Flags })
	v1.respond(function()
		return { ok = true, status = 200, body = "", headers = {} }
	end)
	FnResult = Jest.fn()
end)
local Frozen = table.freeze({
	collectionId = 123,
	collectionPosition = 2,
	totalNumberOfItems = 4,
	itemsPerRow = 2,
	startRowNumber = 3
})

local function run(ActionParams, AnalyticsData)
	-- upvalues: Jest (copy), FnResult (ref), Frozen (copy), SduiOpenGameDetailsActionModule (copy)
	SduiOpenGameDetailsActionModule.handler({
		actionType = "OpenGameDetails",
		actionParams = ActionParams
	}, {
		analyticsData = AnalyticsData,
		getCollectionData = function()
			-- upvalues: Frozen (upval)
			return Frozen
		end
	}, {
		appPage = "Home",
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = FnResult }
		}
	})
end

local function transportRequests()
	-- upvalues: v1 (ref)
	local Arguments = {}
	
	for _, call in v1.calls do
		if call.hostInterface == "transport" then
			table.insert(Arguments, call.arguments[1])
		end
	end
	return Arguments
end

DescribeFunction("OpenGameDetails", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), v1 (ref), GameDetailReferralTelemetryModule (copy), transportRequests (copy), FnResult (ref)
	ItFunction("SHOULD send gameDetailReferral from the analytics context and the collection data", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), GameDetailReferralTelemetryModule (upval)
		run(nil, {
			placeId = 1818,
			universeId = 900,
			itemPosition = 3,
			adFlag = false,
			heroUnitId = "hero"
		})
		ExpectFunction(v1.recorded.telemetry[1].config.eventName).toBe(GameDetailReferralTelemetryModule.eventNames.gameDetailReferral)
		local Data = v1.recorded.telemetry[1].data
		ExpectFunction(Data.eventContext).toBe("home")
		ExpectFunction(Data.customFields).toEqual(ExpectFunction.objectContaining({
			pg = "home",
			pid = 1818,
			ad = "no",
			universeId = "900",
			navigationUniverseId = "900",
			pos = 3,
			tis = 4,
			sortPos = 2,
			gameSetTypeId = "123",
			topicDataPosition = 3,
			isSdui = "true",
			positionInRow = 1,
			rowNumber = 2,
			rowOnPage = 4,
			heroUnitId = "hero",
			seeAllFlag = 0,
			nativeAdData = "",
			collectionId = "123",
			itemPosition = "3"
		}))
	end)
	ItFunction("SHOULD send the from-game-detail referral when inheritReferralSession is set", function()
		-- upvalues: run (upval), v1 (upval), ExpectFunction (upval)
		run({ inheritReferralSession = true }, {
			placeId = 1818,
			universeId = 900,
			itemPosition = 3,
			hostUniverseId = "42"
		})
		ExpectFunction(v1.recorded.telemetry[1].data.customFields).toEqual(ExpectFunction.objectContaining({ src = "recommended", refId = "42", pos = 3, tis = 4 }))
	end)
	ItFunction("SHOULD POST the sponsored click for a sponsored tile", function()
		-- upvalues: run (upval), transportRequests (upval), ExpectFunction (upval)
		run(nil, {
			placeId = 1818,
			universeId = 900,
			itemPosition = 3,
			adFlag = true,
			nativeAdData = "ad-1"
		})
		local TransportRequestsResult = transportRequests()
		ExpectFunction(#TransportRequestsResult).toBe(1)
		ExpectFunction(TransportRequestsResult[1].url).toBe("https://ads.roblox.com/v1/sponsored-games/click")
		ExpectFunction(TransportRequestsResult[1].body).toBe("\"ad-1\"")
	end)
	ItFunction("SHOULD open ExperienceDetail with lua-apps' route parameters and count the action", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), FnResult (upval)
		run({
			placeIdOverride = 77,
			experienceJoinData = { source = "tile" }
		}, {
			placeId = 1818,
			universeId = 900,
			itemPosition = 3,
			navigationUniverseId = 901,
			tileType = "Sponsored"
		})
		ExpectFunction(v1.recorded.navigations).toEqual({
			{
				method = "navigate",
				route = "ExperienceDetail",
				routeParameters = {
					universeId = "901",
					index = 3,
					placeIdOverride = 77,
					experienceJoinData = { source = "tile", tileType = "Sponsored" }
				}
			}
		})
		ExpectFunction(FnResult).toHaveBeenCalledTimes(2)
		ExpectFunction(FnResult.mock.calls[1][1]).toBe("OpenGameDetailsAction")
		ExpectFunction(FnResult.mock.calls[2][1]).toBe("OpenGameDetailsActionFinish")
	end)
end)