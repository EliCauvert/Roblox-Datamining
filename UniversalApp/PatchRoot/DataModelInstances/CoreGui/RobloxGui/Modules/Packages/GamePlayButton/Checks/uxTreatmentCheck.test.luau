local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local UxTreatmentCheckModule = require(script.Parent.uxTreatmentCheck)
local GamePlayButtonTelemetryModule = require(script.Parent.Parent.Generated.GamePlayButtonTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	universeId = "1",
	state = "Playable",
	eventContext = "PlayButton",
	source = "button"
}

local function _(PlayableUxTreatment)
	return {
		playabilityStatus = "Playable",
		pageName = "Charts",
		playability = {
			isPlayable = true,
			playabilityStatus = "Playable",
			playableUxTreatment = PlayableUxTreatment
		}
	}
end

local PlayableUxTreatment = {
	treatment = "ReconfirmLaunchModal",
	data = {
		titleText = "t",
		bodyText = "b",
		primaryActionText = "p",
		secondaryActionText = "s"
	}
}

local _ = function(p1)
	-- upvalues: PromiseModule (copy)
	return function(Callback: (any) -> ())
		-- upvalues: PromiseModule (upval), p1 (copy)
		Callback(function() end)
		
		return PromiseModule.resolve(p1)
	end
end

local function upsellNames(p1)
	-- upvalues: GamePlayButtonTelemetryModule (copy)
	local List = {}
	
	for _, value in p1.recorded.telemetry do
		if value.config.eventName == GamePlayButtonTelemetryModule.eventNames.unlockPlayIntent then
			table.insert(List, value.data.customFields.upsellName)
		end
	end
	return List
end

DescribeFunction("uxTreatmentCheck", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), UxTreatmentCheckModule (copy), config (copy), PlayableUxTreatment (copy), Callback (copy), PromiseModule (copy), upsellNames (copy)
	ItFunction("SHOULD apply only to a Playable button press with a treatment", function()
		-- upvalues: ExpectFunction (upval), UxTreatmentCheckModule (upval), config (upval), PlayableUxTreatment (upval)
		ExpectFunction(UxTreatmentCheckModule.applies(config, {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = PlayableUxTreatment
			}
		})).toBe(true)
		ExpectFunction(UxTreatmentCheckModule.applies(config, {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = nil
			}
		})).toBe(false)
		ExpectFunction(UxTreatmentCheckModule.applies({ source = "action" }, {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = PlayableUxTreatment
			}
		})).toBe(false)
		ExpectFunction(UxTreatmentCheckModule.applies(config, {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = PlayableUxTreatment
			},
			isAfterVoiceUpsell = true
		})).toBe(false)
	end)
	ItFunction("SHOULD continue with hasShownUpsell on the dialog's action, and stop on any other close", function()
		-- upvalues: Callback (upval), PlayableUxTreatment (upval), ExpectFunction (upval), UxTreatmentCheckModule (upval), config (upval), PromiseModule (upval), upsellNames (upval)
		local CallbackResult = Callback()
		local config1 = {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = PlayableUxTreatment
			}
		}
		local v1 = "action"
		ExpectFunction(UxTreatmentCheckModule.run(config, config1, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v1 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v1)
		end):expect()).toBe("continue")
		ExpectFunction(config1.hasShownUpsell).toBe(true)
		local config2 = {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = PlayableUxTreatment
			}
		}
		local v2 = nil
		ExpectFunction(UxTreatmentCheckModule.run(config, config2, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v2 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v2)
		end):expect()).toBe("stop")
		ExpectFunction(config2.hasShownUpsell).toBe(nil)
		ExpectFunction((upsellNames(CallbackResult))).toEqual({ "ReconfirmLaunchModal", "ReconfirmLaunchModal" })
	end)
	ItFunction("SHOULD report an unsupported treatment and continue", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), UxTreatmentCheckModule (upval), config (upval), PromiseModule (upval), upsellNames (upval)
		local CallbackResult = Callback()
		local v1 = nil
		ExpectFunction(UxTreatmentCheckModule.run(config, {
			playabilityStatus = "Playable",
			pageName = "Charts",
			playability = {
				isPlayable = true,
				playabilityStatus = "Playable",
				playableUxTreatment = { treatment = "Other" }
			}
		}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v1 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v1)
		end)).toBe("continue")
		ExpectFunction((upsellNames(CallbackResult))).toEqual({ "GameLaunch" })
		local Arguments = {}
		
		for _, call in CallbackResult.calls do
			if call.method == "reportError" then
				table.insert(Arguments, call.arguments[2])
			end
		end
		ExpectFunction(Arguments).toEqual({
			{ source = "PlayableUxTreatmentUnsupported", muted = true }
		})
		ExpectFunction(#CallbackResult.takeReportedErrors()).toBe(1)
	end)
end)