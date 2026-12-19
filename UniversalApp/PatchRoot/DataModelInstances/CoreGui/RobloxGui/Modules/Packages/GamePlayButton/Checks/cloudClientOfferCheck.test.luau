local GamePlayButton = script:FindFirstAncestor("GamePlayButton")
local Parent = GamePlayButton.Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Config = nil
JestGlobalsModule.jest.mock(GamePlayButton.cloudClientOffer, function()
	-- upvalues: Config (ref)
	return {
		request = function(_, Callback1: (any) -> (), Callback: (any) -> ())
			-- upvalues: Config (upval)
			if Config.held then
				Callback(Config.held)
			else
				Callback1(Config)
			end
			return function() end
		end
	}
end)
local CloudClientOfferCheckModule = require(script.Parent.cloudClientOfferCheck)
local GamePlayButtonTelemetryModule = require(script.Parent.Parent.Generated.GamePlayButtonTelemetry)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	universeId = "1",
	state = "Playable",
	eventContext = "PlayButton",
	source = "button"
}

local function _()
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy)
	return Callback({ flags = DefaultHostFlagsModule() })
end

DescribeFunction("cloudClientOfferCheck", function()
	-- upvalues: ItFunction (copy), DefaultHostFlagsModule (copy), Callback (copy), ExpectFunction (copy), CloudClientOfferCheckModule (copy), config (copy), Config (ref), GamePlayButtonTelemetryModule (copy)
	ItFunction("SHOULD skip after an upsell was shown or without a launch place", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), ExpectFunction (upval), CloudClientOfferCheckModule (upval), config (upval)
		local _ = Callback({ flags = DefaultHostFlagsModule() })
		ExpectFunction(CloudClientOfferCheckModule.applies(config, { launchPlaceId = "10" })).toBe(true)
		ExpectFunction(CloudClientOfferCheckModule.applies(config, { launchPlaceId = "10", hasShownUpsell = true })).toBe(false)
		ExpectFunction(CloudClientOfferCheckModule.applies(config, {})).toBe(false)
	end)
	ItFunction("SHOULD continue on Local and on Stream with the reservation", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), Config (upval), ExpectFunction (upval), CloudClientOfferCheckModule (upval), config (upval)
		local _ = Callback({ flags = DefaultHostFlagsModule() })
		Config = { kind = "Local" }
		ExpectFunction(CloudClientOfferCheckModule.run(config, { launchPlaceId = "10" }, nil):expect()).toBe("continue")
		Config = {
			kind = "Stream",
			offer = { reservationToken = "token", kind = "Offer" }
		}
		local config1 = { launchPlaceId = "10" }
		ExpectFunction(CloudClientOfferCheckModule.run(config, config1, nil):expect()).toBe("continue")
		ExpectFunction(config1.cloudClientReservation).toEqual({ reservationToken = "token", offerKind = "Offer" })
	end)
	ItFunction("SHOULD open the placeholder, send unlockPlayIntent and stop on a held offer", function()
		-- upvalues: DefaultHostFlagsModule (upval), Callback (upval), Config (upval), ExpectFunction (upval), CloudClientOfferCheckModule (upval), config (upval), GamePlayButtonTelemetryModule (upval)
		local CallbackResult = Callback({ flags = DefaultHostFlagsModule() })
		Config = { held = { kind = "Held" } }
		ExpectFunction(CloudClientOfferCheckModule.run(config, { launchPlaceId = "10" }, nil):expect()).toBe("stop")
		local List = {}
		
		for _, call in CallbackResult.calls do
			if call.method == "showDialog" then
				table.insert(List, call.arguments[1].routeParameters.surface)
			end
		end
		ExpectFunction(List).toEqual({ "CloudClientOffer" })
		local TelemetryEntry = CallbackResult.recorded.telemetry[1]
		ExpectFunction(TelemetryEntry.config.eventName).toBe(GamePlayButtonTelemetryModule.eventNames.unlockPlayIntent)
		ExpectFunction(TelemetryEntry.data.customFields.upsellName).toBe("Held")
	end)
end)