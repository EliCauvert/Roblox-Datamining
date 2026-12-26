-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local AuthAnalytics = script:FindFirstAncestor("AuthAnalytics")
local Parent = AuthAnalytics.Parent
local TelemetryConfigsModule = require(AuthAnalytics.RobloxTelemetry.TelemetryConfigs)
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local FFlagUseSignalsForAuthenticationStatus = require(Parent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if FFlagUseSignalsForAuthenticationStatus then require(Parent.AuthenticationStatus).GetAuthenticationStatusStore else nil
local Set = {
	[LoginStatus.UNKNOWN] = true,
	[LoginStatus.LOGGED_OUT] = true,
	[LoginStatus.LOGGED_IN] = true
}

local function normalizeAuthenticationStatusForTelemetry(Status) --[[ Line: 24 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Set (copy)
	return if Status == nil then "NIL" elseif Set[Status] then Status else "UNRECOGNIZED"
end

return function(p1, p2, Callback)
	-- upvalues: FFlagUseSignalsForAuthenticationStatus (copy), GetAuthenticationStatusStore (copy), LoginStatus (copy), TelemetryConfigsModule (copy), Set (copy), normalizeAuthenticationStatusForTelemetry (copy)
	return function(p3)
		-- upvalues: FFlagUseSignalsForAuthenticationStatus (upval), GetAuthenticationStatusStore (upval), LoginStatus (upval), Callback (copy), p1 (copy), p2 (copy), TelemetryConfigsModule (upval), Set (upval), normalizeAuthenticationStatusForTelemetry (upval)
		local Status = if FFlagUseSignalsForAuthenticationStatus then GetAuthenticationStatusStore(false).getStatus(false) else p3:getState().AuthenticationStatus.status
		
		if Status ~= LoginStatus.LOGGED_IN then
			Callback(p1):andThen(function(_)
				-- upvalues: p2 (upval), TelemetryConfigsModule (upval), Status (copy), Set (upval), normalizeAuthenticationStatusForTelemetry (upval)
				p2:logRobloxTelemetryCounter(TelemetryConfigsModule.ValidCookieForNoCachedUserTelemetryConfig, 1, {
					authenticationStatus = normalizeAuthenticationStatusForTelemetry(Status)
				})
			end):catch(function(_) end)
		end
	end
end