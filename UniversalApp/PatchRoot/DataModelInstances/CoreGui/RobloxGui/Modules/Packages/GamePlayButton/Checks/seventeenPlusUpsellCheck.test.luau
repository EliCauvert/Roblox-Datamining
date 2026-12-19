local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local SignalsModule = require(Parent.Signals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
Jest.mock(script.Parent.parentalControlsCheck, function()
	-- upvalues: PromiseModule (copy)
	return {
		runParentalControls = function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve("parentalControls")
		end,
		runApproval = function()
			-- upvalues: PromiseModule (upval)
			return PromiseModule.resolve("approval")
		end
	}
end)
local SeventeenPlusUpsellCheckModule = require(script.Parent.seventeenPlusUpsellCheck)
local GamePlayButtonTelemetryModule = require(script.Parent.Parent.Generated.GamePlayButtonTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	universeId = "1",
	state = "Playable",
	eventContext = "PlayButton",
	source = "button"
}

local function _(Text)
	return {
		pageName = "Charts",
		playabilityStatus = "ContextualPlayability" .. Text
	}
end

local function press(Text, p1)
	-- upvalues: Callback (copy), Jest (copy), Parent (copy), PromiseModule (copy), SeventeenPlusUpsellCheckModule (copy), config (copy)
	local CallbackResult = Callback()
	Jest.spyOn(require(Parent.Games.Generated.DataStores.PlayabilityDataStore).get(), "refetch").mockImplementation(function()
		-- upvalues: p1 (copy), PromiseModule (upval)
		return if p1 == nil then PromiseModule.reject("offline") else PromiseModule.resolve({ playabilityStatus = "ContextualPlayability" .. p1 })
	end)
	
	return SeventeenPlusUpsellCheckModule.run(config, {
		pageName = "Charts",
		playabilityStatus = "ContextualPlayability" .. Text
	}, nil):expect(), CallbackResult
end

local function surfaces(p1)
	local List = {}
	
	for _, call in p1.calls do
		if call.method == "showDialog" then
			table.insert(List, (call.arguments[1].routeParameters or call.arguments[2]).surface)
		end
	end
	return List
end

local function upsellNames(p2)
	-- upvalues: GamePlayButtonTelemetryModule (copy)
	local List = {}
	
	for _, value in p2.recorded.telemetry do
		if value.config.eventName == GamePlayButtonTelemetryModule.eventNames.unlockPlayIntent then
			table.insert(List, value.data.customFields.upsellName)
		end
	end
	return List
end

DescribeFunction("seventeenPlusUpsellCheck", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), SeventeenPlusUpsellCheckModule (copy), config (copy), press (copy), surfaces (copy), upsellNames (copy), SignalsModule (copy)
	ItFunction("SHOULD apply to the four gated statuses on a button or hold press, not after the voice upsell", function()
		-- upvalues: ExpectFunction (upval), SeventeenPlusUpsellCheckModule (upval), config (upval)
		for _, value in {
			"UnverifiedSeventeenPlusUser",
			"AgeCheckRequired",
			"AgeRecommendationParentalControls",
			"RequireParentApproval"
		} do
			ExpectFunction(SeventeenPlusUpsellCheckModule.applies(config, {
				pageName = "Charts",
				playabilityStatus = "ContextualPlayability" .. value
			})).toBe(true)
		end
		ExpectFunction(SeventeenPlusUpsellCheckModule.applies(config, {
			playabilityStatus = "ContextualPlayabilityPlayable",
			pageName = "Charts"
		})).toBe(false)
		ExpectFunction(SeventeenPlusUpsellCheckModule.applies({ source = "action" }, {
			playabilityStatus = "ContextualPlayabilityAgeCheckRequired",
			pageName = "Charts"
		})).toBe(false)
		ExpectFunction(SeventeenPlusUpsellCheckModule.applies(config, {
			playabilityStatus = "ContextualPlayabilityAgeCheckRequired",
			pageName = "Charts",
			isAfterVoiceUpsell = true
		})).toBe(false)
	end)
	ItFunction("SHOULD open the AMP wizard, send AgeCheckRequired and stop for an unverified or age check status", function()
		-- upvalues: press (upval), ExpectFunction (upval), surfaces (upval), upsellNames (upval)
		local AgeCheckRequired, AgeCheckRequired2 = press("AgeCheckRequired", "UnverifiedSeventeenPlusUser")
		ExpectFunction(AgeCheckRequired).toBe("stop")
		ExpectFunction((surfaces(AgeCheckRequired2))).toEqual({ "AmpWizard" })
		ExpectFunction((upsellNames(AgeCheckRequired2))).toEqual({ "AgeCheckRequired" })
	end)
	ItFunction("SHOULD hand parental controls and parent approval to their upsells", function()
		-- upvalues: press (upval), ExpectFunction (upval), surfaces (upval)
		local _, AgeCheckRequired2 = press("AgeCheckRequired", "AgeRecommendationParentalControls")
		ExpectFunction((press("AgeCheckRequired", "AgeRecommendationParentalControls"))).toBe("parentalControls")
		ExpectFunction((press("AgeCheckRequired", "RequireParentApproval"))).toBe("approval")
		ExpectFunction((surfaces(AgeCheckRequired2))).toEqual({})
	end)
	ItFunction("SHOULD send GameLaunch and continue for any other fresh status or a failed refetch", function()
		-- upvalues: press (upval), ExpectFunction (upval), upsellNames (upval)
		local AgeCheckRequired, AgeCheckRequired2 = press("AgeCheckRequired", "Playable")
		ExpectFunction(AgeCheckRequired).toBe("continue")
		ExpectFunction((upsellNames(AgeCheckRequired2))).toEqual({ "GameLaunch" })
		local AgeCheckRequired1, AgeCheckRequired2_1 = press("AgeCheckRequired", nil)
		ExpectFunction(AgeCheckRequired1).toBe("continue")
		ExpectFunction((upsellNames(AgeCheckRequired2_1))).toEqual({ "GameLaunch" })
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
			press("AgeCheckRequired", "Playable")
		end))).toBeLessThanOrEqual(3)
	end)
end)