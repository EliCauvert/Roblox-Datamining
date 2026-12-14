local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local FFlagMomentsAvatarTelemetryParity = require(Parent.SharedFlags).FFlagMomentsAvatarTelemetryParity
local HostAnalyticsListenerModule = require(MomentsCreation.Analytics.hostAnalyticsListener)
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent

return function(p1, p2, p3)
	-- upvalues: FFlagMomentsAvatarTelemetryParity (copy), FireAnalyticsEventFunction (copy), HostAnalyticsListenerModule (copy)
	if FFlagMomentsAvatarTelemetryParity and p3 ~= nil then
		FireAnalyticsEventFunction(p1, p2, p3)
	else
		FireAnalyticsEventFunction(p1, p2)
	end
	local GetResult: (any, any) -> () = HostAnalyticsListenerModule.get()
	
	if GetResult ~= nil then
		GetResult(p1, p2)
	end
end