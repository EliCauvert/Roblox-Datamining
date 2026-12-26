-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local MomentsCommonModule = require(MomentsCreation.Parent.MomentsCommon)
local HostAnalyticsListenerModule = require(MomentsCreation.Analytics.hostAnalyticsListener)
local FireAnalyticsEventFunction = MomentsCommonModule.Analytics.fireAnalyticsEvent

return function(p1, p2)
	-- upvalues: FireAnalyticsEventFunction (copy), HostAnalyticsListenerModule (copy)
	FireAnalyticsEventFunction(p1, p2)
	local GetResult: (any, any) -> () = HostAnalyticsListenerModule.get()
	
	if GetResult ~= nil then
		GetResult(p1, p2)
	end
end