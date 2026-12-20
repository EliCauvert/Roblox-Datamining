local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local PlayIntentTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local LaunchPrivatePlaytestModule = require(script.Parent.launchPrivatePlaytest)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
local config = {
	universeId = "1",
	placeId = "10",
	state = "Playtest",
	eventContext = "PlayButton",
	source = "button"
}

local function press(p1, p2)
	-- upvalues: Callback (copy), Parent (copy), Jest (copy), PromiseModule (copy), LaunchPrivatePlaytestModule (copy), config (copy)
	local CallbackResult = Callback()
	local GetResult = require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get()
	GetResult.update("1", p1)
	Jest.spyOn(GetResult, "refetch").mockImplementation(function()
		-- upvalues: p2 (copy), PromiseModule (upval)
		return if p2 == nil then PromiseModule.reject("offline") else PromiseModule.resolve(p2)
	end)
	LaunchPrivatePlaytestModule(config, "Charts")
	
	return CallbackResult
end

local function opened(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.method == "showDialog" then
			table.insert(List, call.arguments[1].routeParameters.surface)
		end
	end
	return List
end

local function sent(p2, InvalidPlayIntent)
	local List = {}
	
	for _, value in p2.recorded.telemetry do
		if value.config.eventName == InvalidPlayIntent then
			table.insert(List, value.data.customFields)
		end
	end
	return List
end

DescribeFunction("launchPrivatePlaytest", function()
	-- upvalues: ItFunction (copy), press (copy), ExpectFunction (copy), opened (copy), sent (copy), PlayIntentTelemetryModule (copy), SignalsModule (copy)
	ItFunction("SHOULD open the playtest launch for a playable playtest from the refetched record", function()
		-- upvalues: press (upval), ExpectFunction (upval), opened (upval)
		ExpectFunction((opened((press({ isPlayable = false }, {
			isPlayable = false,
			privatePlaytestInfo = { isPlayable = true }
		}))))).toEqual({ "PlaytestLaunch" })
	end)
	ItFunction("SHOULD open the upsell and send unlockPlayIntent for an unlockable playtest", function()
		-- upvalues: press (upval), ExpectFunction (upval), opened (upval), sent (upval)
		local PressResult = press({}, {
			privatePlaytestInfo = {
				isPlayable = false,
				playabilityStatus = "ContextualPlayabilityTrustedFriendRequired"
			}
		})
		ExpectFunction((opened(PressResult))).toEqual({ "TrustedFriendsUpsell" })
		local UnlockPlayIntent = sent(PressResult, "unlockPlayIntent")
		ExpectFunction(#UnlockPlayIntent).toBe(1)
		ExpectFunction(UnlockPlayIntent[1].upsellName).toBe("TrustedFriendRequired")
		ExpectFunction(UnlockPlayIntent[1].playabilityStatus).toBe("ContextualPlayabilityTrustedFriendRequired")
	end)
	ItFunction("SHOULD send invalidPlayIntent without a playtest, falling back to the cached record on a failed refetch", function()
		-- upvalues: press (upval), ExpectFunction (upval), opened (upval), sent (upval), PlayIntentTelemetryModule (upval)
		local PressResult = press({ isPlayable = false }, nil)
		ExpectFunction((opened(PressResult))).toEqual({})
		ExpectFunction(#sent(PressResult, PlayIntentTelemetryModule.eventNames.invalidPlayIntent)).toBe(1)
	end)
	
	local function subscriptionsMadeBy(p3): number
		-- upvalues: SignalsModule (upval)
		local Count = 0
		local CreateEffectFunction = SignalsModule.createEffect
		local CreateComputedFunction = SignalsModule.createComputed
		
		function SignalsModule.createEffect(...)
			-- upvalues: Count (ref), CreateEffectFunction (copy)
			Count += 1
			
			return CreateEffectFunction(...)
		end
		
		function SignalsModule.createComputed(...)
			-- upvalues: Count (ref), CreateComputedFunction (copy)
			Count += 1
			
			return CreateComputedFunction(...)
		end
		
		local Success, Result = pcall(p3)
		SignalsModule.createEffect = CreateEffectFunction
		SignalsModule.createComputed = CreateComputedFunction
		
		if not Success then
			error(Result, 0)
		end
		return Count
	end
	
	ItFunction("SHOULD make no more subscriptions per press than lua-apps' per-button hook (3)", function()
		-- upvalues: ExpectFunction (upval), subscriptionsMadeBy (copy), press (upval)
		ExpectFunction((subscriptionsMadeBy(function()
			-- upvalues: press (upval)
			press({ isPlayable = false }, { privatePlaytestInfo = { isPlayable = true } })
		end))).toBeLessThanOrEqual(3)
	end)
end)