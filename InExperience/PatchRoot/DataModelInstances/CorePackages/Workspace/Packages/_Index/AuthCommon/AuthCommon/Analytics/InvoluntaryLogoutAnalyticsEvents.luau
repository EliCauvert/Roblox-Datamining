-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local NewResult = require(AuthCommon.dependencies).Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))
local EventStreamConstants = require(Parent.AuthAnalytics).EventStreamConstants

return {
	sendImmediatelyPageLoadEvent = function(Origin, p1)
		-- upvalues: EventStreamConstants (copy), NewResult (copy)
		NewResult:sendEventImmediately(EventStreamConstants.Context.InvoluntaryLogout, EventStreamConstants.AuthEventName.AuthPageLoad, {
			origin = Origin,
			state = p1 or "",
			[EventStreamConstants.EventTimingKeys.OsClock] = tostring(os.clock()),
			[EventStreamConstants.EventTimingKeys.OsTime] = tostring(os.time())
		})
	end
}