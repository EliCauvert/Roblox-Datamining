local Parent = script:FindFirstAncestor("SduiCollections").Parent
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local SendGameImpressionsForSduiModule = require(Parent.DiscoverySdui.Analytics.sendGameImpressionsForSdui)
local Frozen = table.freeze({})

return function(p1, p2, Entry, p3, p4, p5, p6, p7)
	-- upvalues: FindAnalyticsFieldModule (copy), Frozen (copy), SendGameImpressionsForSduiModule (copy)
	local Entry1 = Entry[1]
	
	if Entry1 ~= nil and FindAnalyticsFieldModule("universeId", Entry1.analyticsData or Frozen) ~= nil then
		SendGameImpressionsForSduiModule(p1, p2, Entry, p3, p4, p5, p6, nil, 1, p7)
		
		return
	end
end