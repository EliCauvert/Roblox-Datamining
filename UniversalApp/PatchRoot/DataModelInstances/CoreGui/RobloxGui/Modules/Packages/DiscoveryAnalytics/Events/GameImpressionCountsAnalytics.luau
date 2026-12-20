local GetCounterPlatformNameModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.TelemetryFields.getCounterPlatformName)
local SendGameImpsFunction = require(script.Parent.Parent.Generated.GameImpressionCountsTelemetry).sendGameImps

return table.freeze({
	reportGameImpressionCounts = function(p1, p2, p3)
		-- upvalues: GetCounterPlatformNameModule (copy), SendGameImpsFunction (copy)
		SendGameImpsFunction((if game:GetService("UserInputService").VREnabled then "VR" else GetCounterPlatformNameModule()) .. "-GameImps-" .. (if p1 == "Home" or p1 == "Games" then if p3 == 1 then "GamesList" elseif p1 == "Home" then "Home" else "Games" elseif p1 == "recommended" then "GameDetail" elseif p1 == "SearchPage" then "SearchPage" elseif p1 == "Campaign" then if p3 == 1 then "GamesList" else "Campaign" else "Other"), p2)
	end
})