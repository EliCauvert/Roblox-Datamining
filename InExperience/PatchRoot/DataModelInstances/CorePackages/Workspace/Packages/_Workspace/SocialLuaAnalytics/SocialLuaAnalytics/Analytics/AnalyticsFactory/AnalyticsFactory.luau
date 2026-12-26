-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialLuaAnalytics = script:FindFirstAncestor("SocialLuaAnalytics")
local CryoModule = require(SocialLuaAnalytics.Parent.Cryo)
local CreateFireEventModule = require(SocialLuaAnalytics.Analytics.FireEvent.createFireEvent)
local _ = require(script.Parent.Parent.Types)

return function(p1)
	-- upvalues: CryoModule (copy), CreateFireEventModule (copy)
	local InfoForAllEvents = p1.infoForAllEvents or {}
	
	local function GetInfoForAllEvents()
		-- upvalues: InfoForAllEvents (ref)
		return InfoForAllEvents
	end
	
	return {
		fireAnalyticsEvent = CreateFireEventModule({
			EventStream = p1.eventLists.EventStream,
			Diag = p1.eventLists.Diag,
			Telemetry = p1.eventLists.Telemetry
		})({
			analytics = {
				EventStream = p1.analyticsImpl.EventStream,
				Diag = p1.analyticsImpl.Diag,
				Telemetry = p1.analyticsImpl.Telemetry
			},
			getInfoForAllEvents = GetInfoForAllEvents,
			loggerImpl = p1.loggerImpl
		}),
		updateInfoForAllEvents = function(p2)
			-- upvalues: InfoForAllEvents (ref), CryoModule (upval)
			InfoForAllEvents = CryoModule.Dictionary.join(InfoForAllEvents, p2)
			
			return InfoForAllEvents
		end,
		getInfoForAllEvents = GetInfoForAllEvents
	}
end