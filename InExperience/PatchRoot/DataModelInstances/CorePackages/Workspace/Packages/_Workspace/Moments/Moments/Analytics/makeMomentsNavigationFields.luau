-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local ConstantsModule = require(Moments.Constants)
local _ = require(Moments.Enums.NavigationDestinationType)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	local Data = {
		client_event_timestamp_ms = p1.clientEventTimestampMs,
		feedItemId = p1.feedItemId,
		viewId = p1.viewId,
		durationSeconds = tostring(p1.durationSeconds),
		destinationType = p1.destinationType
	}
	
	if p1.includeRecommendationDetail then
		Data.impressionType = tostring(1)
		Data.sourceSurface = ConstantsModule.SOURCE_SURFACE
		Data.itemPosition = tostring(p1.itemPosition)
		Data.tracingId = p1.tracingId or ""
	end
	return Data
end