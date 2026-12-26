-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Default = require(script:FindFirstAncestor("AuthAnalytics").Parent.LoggingProtocol).default
local TelemetryConfigsModule = require(script.Parent.TelemetryConfigs)
local LuaAppCredentialSheetEventStream = game:DefineFastFlag("LuaAppCredentialSheetEventStream", false)
local Map = {
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetShownConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetShownEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetPasswordSelectedConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetPasswordSelectedEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetPasskeySelectedConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetPasskeySelectedEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetErrorConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetErrorEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetDismissedConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetDismissedEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetLoginSuccessConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetLoginSuccessEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetLoginFailureConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetLoginFailureEventConfig,
	[TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetUnavailableConfig.eventName] = TelemetryConfigsModule.IosAuthServiceLoginCredentialSheetUnavailableEventConfig
}

return {
	report = function(p1, p2)
		-- upvalues: Default (copy), LuaAppCredentialSheetEventStream (copy), Map (copy)
		Default:logRobloxTelemetryCounter(p1, 1, p2)
		
		if not LuaAppCredentialSheetEventStream then return end
		local Entry = Map[p1.eventName]
		
		if Entry ~= nil then
			Default:logRobloxTelemetryEvent(Entry, nil, p2)
		end
	end
}