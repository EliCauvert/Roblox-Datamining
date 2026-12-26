-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local AnalyticsModule = require(Parent.Services.Analytics)
local GetPurchaseAnalyticsOptionsModule = require(Parent.Selectors.GetPurchaseAnalyticsOptions)
local List = { AnalyticsModule }

return function(p1, p2, p3)
	-- upvalues: ThunkModule (copy), List (copy), AnalyticsModule (copy), GetPurchaseAnalyticsOptionsModule (copy)
	return ThunkModule.new(script.Name, List, function(p4, p5)
		-- upvalues: AnalyticsModule (upval), p2 (copy), p1 (copy), GetPurchaseAnalyticsOptionsModule (upval), p3 (copy)
		p5[AnalyticsModule].reportPurchaseSuccessUnifiedEvent(p2, p1, GetPurchaseAnalyticsOptionsModule(p4:getState(), p1, p2, p3))
	end)
end