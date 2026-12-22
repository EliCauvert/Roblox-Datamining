local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local PlayIntentTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local Flag = true
Jest.mock(Parent.SduiBuilder.getSduiCapabilities, function()
	-- upvalues: Flag (ref)
	return function()
		-- upvalues: Flag (upval)
		return {
			isEnabled = function()
				-- upvalues: Flag (upval)
				return Flag
			end
		}
	end
end)
local FnResult = Jest.fn(function(...)
	-- upvalues: Jest (copy), Parent (copy)
	return Jest.requireActual(Parent.SduiBuilder.executeAction)(...)
end)
Jest.mock(Parent.SduiBuilder.executeAction, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiLaunchExperienceActionModule = require(DiscoverySdui.Generated.Actions.SduiLaunchExperienceAction)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function launches(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.hostInterface == "launch" then
			table.insert(List, call.arguments)
		end
	end
	return List
end

local function run(ActionParams)
	-- upvalues: Jest (copy), SduiLaunchExperienceActionModule (copy)
	SduiLaunchExperienceActionModule.handler({
		actionType = "LaunchExperience",
		actionParams = ActionParams
	}, {}, {
		appPage = "Charts",
		dependencies = {
			logger = { reportError = Jest.fn(), reportCounter = Jest.fn() }
		}
	})
end

DescribeFunction("LaunchExperience", function()
	-- upvalues: ItFunction (copy), Callback (copy), run (copy), launches (copy), ExpectFunction (copy), PlayIntentTelemetryModule (copy), Flag (ref), Parent (copy), FnResult (copy)
	ItFunction("SHOULD launch the place once with one gamePlayIntent", function()
		-- upvalues: Callback (upval), run (upval), launches (upval), ExpectFunction (upval), PlayIntentTelemetryModule (upval)
		local CallbackResult = Callback()
		run({
			placeId = "20",
			universeId = "1",
			launchSource = "Banner"
		})
		local LaunchesResult = launches(CallbackResult)
		ExpectFunction(#LaunchesResult).toBe(1)
		ExpectFunction(LaunchesResult[1][1]).toBe(20)
		ExpectFunction(LaunchesResult[1][2].source).toBe("Banner")
		local Count = 0
		
		for _, value in CallbackResult.recorded.telemetry do
			if value.config.eventName == PlayIntentTelemetryModule.eventNames.gamePlayIntent then
				Count += 1
			end
		end
		ExpectFunction(Count).toBe(1)
	end)
	ItFunction("SHOULD pass experienceJoinData to the launch whole, keys beyond the proto's included", function()
		-- upvalues: Callback (upval), run (upval), launches (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local ExperienceJoinData = { launchData = "a", eventId = "e", bound = 3 }
		run({
			placeId = "20",
			universeId = "1",
			experienceJoinData = ExperienceJoinData
		})
		local LaunchesResult = launches(CallbackResult)
		ExpectFunction(#LaunchesResult).toBe(1)
		ExpectFunction(LaunchesResult[1][2].joinData).toEqual(ExperienceJoinData)
	end)
	ItFunction("SHOULD open game details instead when the stored playability says not playable", function()
		-- upvalues: Callback (upval), Flag (upval), Parent (upval), FnResult (upval), run (upval), ExpectFunction (upval), launches (upval)
		local CallbackResult = Callback()
		Flag = true
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = false })
		FnResult.mockClear()
		FnResult.mockImplementationOnce(function() end)
		run({
			placeId = "20",
			universeId = "1",
			checkPlayabilityBeforeLaunch = true
		})
		ExpectFunction(#launches(CallbackResult)).toBe(0)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult.mock.calls[1][1].actionType).toBe("OpenGameDetails")
	end)
	ItFunction("SHOULD launch without the playability check while the flag is off", function()
		-- upvalues: Callback (upval), Flag (upval), Parent (upval), run (upval), ExpectFunction (upval), launches (upval)
		local CallbackResult = Callback()
		Flag = false
		require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get().update("1", { isPlayable = false })
		run({
			placeId = "20",
			universeId = "1",
			checkPlayabilityBeforeLaunch = true
		})
		ExpectFunction(#launches(CallbackResult)).toBe(1)
	end)
end)