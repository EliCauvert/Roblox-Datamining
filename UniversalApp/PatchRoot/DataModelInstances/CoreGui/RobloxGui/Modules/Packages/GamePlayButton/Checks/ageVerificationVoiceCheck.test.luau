local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local PromiseModule = require(Parent.Promise)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local v1 = require(Parent.Dev.EngineSignalsDev.createFakeEngineSignals)()
Jest.mock(Parent.EngineSignals.engineMembers, function()
	-- upvalues: v1 (copy)
	return v1.module
end)
local AgeVerificationVoiceCheckModule = require(script.Parent.ageVerificationVoiceCheck)
local Callback = FakeRuntimeHostsModule(AfterEach)
local config = {
	universeId = "1",
	state = "Playable",
	eventContext = "PlayButton",
	source = "button"
}

local function _(ShowVoiceOptInOverlay, ElegibleToSeeVoiceUpsell)
	return {
		isUniverseEnabledForVoice = ElegibleToSeeVoiceUpsell,
		elegibleToSeeVoiceUpsell = ElegibleToSeeVoiceUpsell,
		showVoiceOptInOverlay = ShowVoiceOptInOverlay
	}
end

local function install(p1, ShowVoiceUpsellV2, FStringVoiceUpsellLayer)
	-- upvalues: DefaultHostFlagsModule (copy), Callback (copy), Parent (copy)
	local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
	DefaultHostFlagsModuleResult.FStringVoiceUpsellLayer = FStringVoiceUpsellLayer
	local CallbackResult = Callback({
		policies = { ShowVoiceUpsellV2 = ShowVoiceUpsellV2 },
		flags = DefaultHostFlagsModuleResult
	})
	
	if p1 ~= nil then
		require(Parent.Games.Generated.DataStores.AgeVerificationOverlayDataStore).get().update("1", p1)
	end
	return CallbackResult
end

local _ = function(p1)
	-- upvalues: PromiseModule (copy)
	return function(Callback: (any) -> ())
		-- upvalues: PromiseModule (upval), p1 (copy)
		Callback(function() end)
		
		return PromiseModule.resolve(p1)
	end
end

local function opened(VoiceLayer)
	local List = {}
	
	for _, call in VoiceLayer.calls do
		if call.method == "showDialog" then
			table.insert(List, call.arguments[1].routeParameters.surface)
		end
	end
	return List
end

DescribeFunction("ageVerificationVoiceCheck", function()
	-- upvalues: ItFunction (copy), v1 (copy), ExpectFunction (copy), AgeVerificationVoiceCheckModule (copy), config (copy), install (copy), PromiseModule (copy), opened (copy), DefaultHostFlagsModule (copy), Callback (copy)
	ItFunction("SHOULD apply to a button or hold press only when voice chat is supported", function()
		-- upvalues: v1 (upval), ExpectFunction (upval), AgeVerificationVoiceCheckModule (upval), config (upval)
		v1.engineFeatures.VoiceChatSupported = true
		ExpectFunction(AgeVerificationVoiceCheckModule.applies(config, {})).toBe(true)
		ExpectFunction(AgeVerificationVoiceCheckModule.applies({ source = "hold" }, {})).toBe(true)
		ExpectFunction(AgeVerificationVoiceCheckModule.applies({ source = "action" }, {})).toBe(false)
		v1.engineFeatures.VoiceChatSupported = false
		ExpectFunction(AgeVerificationVoiceCheckModule.applies(config, {})).toBe(false)
	end)
	ItFunction("SHOULD log the voice upsell exposure for an eligible universe, unless the layer flag is empty", function()
		-- upvalues: install (upval), ExpectFunction (upval), AgeVerificationVoiceCheckModule (upval), config (upval), PromiseModule (upval)
		local config1 = {
			isUniverseEnabledForVoice = true,
			elegibleToSeeVoiceUpsell = true,
			showVoiceOptInOverlay = false
		}
		local VoiceLayer = install(config1, true, "Voice.Layer")
		local v2 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v2 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v2)
		end)).toBe("continue")
		ExpectFunction(#VoiceLayer.recorded.exposures).toBe(1)
		ExpectFunction(VoiceLayer.recorded.exposures[1].layer).toBe("Voice.Layer")
		local InstallResult = install(config1, true, "")
		local v3 = nil
		AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v3 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v3)
		end)
		ExpectFunction(#InstallResult.recorded.exposures).toBe(0)
	end)
	ItFunction("policy default: ShowVoiceUpsellV2 (unset is off)", function()
		-- upvalues: install (upval), ExpectFunction (upval), AgeVerificationVoiceCheckModule (upval), config (upval), PromiseModule (upval), opened (upval)
		local VoiceLayer = install({
			isUniverseEnabledForVoice = nil,
			elegibleToSeeVoiceUpsell = nil,
			showVoiceOptInOverlay = true
		}, nil, "Voice.Layer")
		local v2 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v2 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v2)
		end)).toBe("continue")
		ExpectFunction((opened(VoiceLayer))).toEqual({})
	end)
	ItFunction("SHOULD read ShowVoiceUpsellV2 at the press", function()
		-- upvalues: install (upval), ExpectFunction (upval), AgeVerificationVoiceCheckModule (upval), config (upval), PromiseModule (upval), opened (upval)
		local VoiceLayer = install({
			isUniverseEnabledForVoice = nil,
			elegibleToSeeVoiceUpsell = nil,
			showVoiceOptInOverlay = true
		}, false, "Voice.Layer")
		local v2 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v2 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v2)
		end)).toBe("continue")
		ExpectFunction((opened(VoiceLayer))).toEqual({})
		VoiceLayer.set.policies({ ShowVoiceUpsellV2 = true })
		local t = {}
		local v3 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, t, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v3 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v3)
		end)).toBe("continue")
		ExpectFunction(t.hasShownUpsell).toBe(nil)
	end)
	ItFunction("SHOULD continue without opening the modal when the overlay is not shown or the policy is off", function()
		-- upvalues: install (upval), ExpectFunction (upval), AgeVerificationVoiceCheckModule (upval), config (upval), PromiseModule (upval), opened (upval), DefaultHostFlagsModule (upval), Callback (upval)
		local VoiceLayer = install({
			isUniverseEnabledForVoice = nil,
			elegibleToSeeVoiceUpsell = nil,
			showVoiceOptInOverlay = false
		}, true, "Voice.Layer")
		local v2 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v2 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v2)
		end)).toBe("continue")
		ExpectFunction((opened(VoiceLayer))).toEqual({})
		local VoiceLayer1 = install({
			isUniverseEnabledForVoice = nil,
			elegibleToSeeVoiceUpsell = nil,
			showVoiceOptInOverlay = true
		}, false, "Voice.Layer")
		local v3 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v3 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v3)
		end)).toBe("continue")
		ExpectFunction((opened(VoiceLayer1))).toEqual({})
		local DefaultHostFlagsModuleResult = DefaultHostFlagsModule()
		DefaultHostFlagsModuleResult.FStringVoiceUpsellLayer = "Voice.Layer"
		local CallbackResult = Callback({
			policies = { ShowVoiceUpsellV2 = true },
			flags = DefaultHostFlagsModuleResult
		})
		local v4 = nil
		ExpectFunction(AgeVerificationVoiceCheckModule.run(config, {}, function(Callback: (any) -> ())
			-- upvalues: PromiseModule (upval), v4 (copy)
			Callback(function() end)
			
			return PromiseModule.resolve(v4)
		end)).toBe("continue")
		ExpectFunction((opened(CallbackResult))).toEqual({})
	end)
	ItFunction("SHOULD continue without the upsell flags (the later checks still run) and open no stand-in modal until the voice modal is ported", function()
		-- upvalues: install (upval), AgeVerificationVoiceCheckModule (upval), config (upval), PromiseModule (upval), ExpectFunction (upval), opened (upval)
		local VoiceLayer = install({
			isUniverseEnabledForVoice = nil,
			elegibleToSeeVoiceUpsell = nil,
			showVoiceOptInOverlay = true
		}, true, "Voice.Layer")
		local Count = 0
		local t = {}
		ExpectFunction((AgeVerificationVoiceCheckModule.run(config, t, function(...)
			-- upvalues: Count (ref), PromiseModule (upval)
			Count += 1
			local v2 = nil
			
			return (function(Callback: (any) -> ())
				-- upvalues: PromiseModule (upval), v2 (copy)
				Callback(function() end)
				
				return PromiseModule.resolve(v2)
			end)(...)
		end))).toBe("continue")
		ExpectFunction(Count).toBe(0)
		ExpectFunction(t.hasShownUpsell).toBe(nil)
		ExpectFunction(t.isAfterVoiceUpsell).toBe(nil)
		ExpectFunction((opened(VoiceLayer))).toEqual({})
	end)
end)