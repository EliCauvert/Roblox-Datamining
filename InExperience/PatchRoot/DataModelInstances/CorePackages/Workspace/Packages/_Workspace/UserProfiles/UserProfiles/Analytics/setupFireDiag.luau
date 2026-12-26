-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script.Parent.Parent
local SocialLuaAnalyticsModule = require(Parent.Parent.SocialLuaAnalytics)
local FireDiagCounterFunction = SocialLuaAnalyticsModule.Analytics.FireEvent.fireDiagCounter
local FireDiagFunction = SocialLuaAnalyticsModule.Analytics.FireEvent.fireDiag
local FFlagUserProfilesLogErrorCodesModule = require(Parent.Flags.FFlagUserProfilesLogErrorCodes)
local DiagCountersListModule = require(script.Parent.DiagCountersList)
local _ = require(script.Parent.EventNames)

return function(p1)
	-- upvalues: FFlagUserProfilesLogErrorCodesModule (copy), FireDiagFunction (copy), DiagCountersListModule (copy), FireDiagCounterFunction (copy)
	if FFlagUserProfilesLogErrorCodesModule then
		local FireDiagResult = FireDiagFunction({
			diagImpl = p1.analytics.Diag,
			eventList = DiagCountersListModule
		})
		
		return function(p2, p3)
			-- upvalues: DiagCountersListModule (upval), FireDiagResult (copy)
			if DiagCountersListModule[p2] then
				return FireDiagResult(p2, p3)
			else
				return p2
			end
		end
	else
		local FireDiagCounterResult = FireDiagCounterFunction({
			diagImpl = p1.analytics.Diag,
			eventList = DiagCountersListModule
		})
		
		return function(p2)
			-- upvalues: DiagCountersListModule (upval), FireDiagCounterResult (copy)
			if DiagCountersListModule[p2] then
				return FireDiagCounterResult(p2)
			else
				return p2
			end
		end
	end
end